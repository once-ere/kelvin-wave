"""Offline tests. All writes are confined to temporary test directories.

The shell tests extract only the inspection functions, replacing operating
system queries with fixed responses. They never invoke an installer.
The publication tests use simulated GitHub replies and make no network calls.
"""
import base64
import csv
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch
import zipfile

import publish
import report


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]


class Inspection(unittest.TestCase):
    def probe(self, expected, *, guest=False, scenario="new"):
        source = (HERE / "install.sh").read_text(encoding="utf-8")
        checks = source[source.index("fail()"):source.index("# Save installer bytes")]
        # The macOS absolute paths are deliberately fixed in the installer.
        # Here only, substitute probes and simulate an interactive terminal.
        checks = checks.replace("/usr/sbin/sysctl", "model_probe")
        checks = checks.replace("/usr/sbin/pkgutil", "receipt_probe")
        checks = checks.replace('-t 0 && -t 1', '"$scenario" != offline')
        checks = checks.replace('"/Users/$login" && -d "$HOME" && ! -L "$HOME"', '"/Users/test"')
        script = checks + """
scenario=$1
HOME=/Users/test
project=$HOME/kelvin-wave
records=$HOME/Kelvin-Verification
action=--install
uname() { echo "Darwin arm64"; }
model_probe() { if [[ "$scenario" == host ]]; then echo Mac17,2; else echo VirtualMac2,1; fi; }
id() {
    case "$1" in
      -u) if [[ "$scenario" == root ]]; then echo 0; else echo 501; fi ;;
      -un) echo test ;;
      -Gn) if [[ "$scenario" == ordinary ]]; then echo staff; else echo staff admin; fi ;;
    esac
}
stamp() { echo date; }
sw_vers() { echo macOS; }
xcode-select() { [[ "$scenario" == selected ]]; }
receipt_probe() { [[ "$scenario" == receipt ]]; }
exists() {
    [[ "$scenario" == cargo && "$1" == "$HOME/.cargo" ]] ||
    [[ "$scenario" == python && "$1" == /Library/Frameworks/Python.framework ]] ||
    [[ "$scenario" == homebrew && "$1" == /opt/homebrew ]] ||
    [[ "$scenario" == prior && "$1" == "$project" ]]
}
command() {
    if [[ "$scenario" == compiler && "$2" == clang ]]; then echo /custom/clang; return; fi
    if [[ "$scenario" == ffmpeg && "$2" == ffmpeg ]]; then echo /opt/ffmpeg; return; fi
    if [[ "$2" == git || "$2" == clang ]]; then echo /usr/bin/"$2"; return; fi
    return 1
}
guest_only
initial=$(inspect_start)
echo "$initial"
"""
        bash = os.environ.get("KELVIN_TEST_BASH", "/bin/bash")
        p = subprocess.run([bash, "-eu", "-s", "--", scenario], input=script,
                           capture_output=True, text=True, encoding="utf-8")
        self.assertEqual(p.returncode, 0 if guest else 1, (p.stdout, p.stderr))
        self.assertIn(expected, p.stdout + p.stderr)

    def test_unprovisioned_guest_with_apple_launchers(self):
        self.probe("No selected developer directory", guest=True)

    def test_rejections(self):
        for name, expected in {
            "host": "not an Apple virtual Mac", "root": "without sudo",
            "ordinary": "local administrator", "offline": "Terminal window",
            "selected": "developer directory is selected", "receipt": "installation receipt",
            "cargo": "Already present", "python": "Prior development",
            "homebrew": "Already present", "prior": "Already present",
            "compiler": "non-system clang", "ffmpeg": "preinstalled tool ffmpeg",
        }.items():
            with self.subTest(scenario=name):
                self.probe(expected, scenario=name)


class Recovery(unittest.TestCase):
    def test_recovery_without_installing_or_requesting_credentials(self):
        # Test the production decision logic with a temporary home, no real
        # guest state and no network or package installers. Do not use the
        # contents of the real install_tools or run_course functions here.
        source = (HERE / "install.sh").read_text(encoding="utf-8")
        dispatcher = source[source.index("\nmain() {"):].replace(
            "/usr/sbin/pkgutil --pkgs", "echo test-receipt")
        stub = source[:source.index("fingerprint()")] + """
HOME=$PWD
guest_only() { :; }
fingerprint() { echo "mock-digest"; }
inspect_start() {
    if [[ -e "$records" ]]; then fail "existing record"; fi
    echo "first-inspection"
}
install_tools() { echo "mock installer"; }
wolfram_ready() { echo "mock kernel"; }
run_course() {
    if [[ "$action" == --install ]]; then
        echo "deliberate failure"
        return 7
    fi
    echo "test" > "$attempt/RESULTS.md"
    echo "test" > "$attempt/evidence.zip"
}
""" + dispatcher
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            home = root / "Kelvin-Verification"
            (root / "sim.sh").write_text(stub, encoding="utf-8", newline="\n")

            def run(mode, code=0, answer=""):
                p = subprocess.run([os.environ.get("KELVIN_TEST_BASH", "/bin/bash"), "sim.sh", mode],
                                   cwd=temp, input=(answer + "\n").encode(), capture_output=True)
                self.assertEqual(p.returncode, code, (p.stdout, p.stderr))
            run("--resume", 1)
            run("--check")
            self.assertFalse(home.exists())
            run("--install", 1, "NO")
            self.assertFalse(home.exists())
            run("--install", 7, "NEW")
            original = (home / "initial.txt").read_bytes()
            self.assertFalse((home / "completed").exists())
            run("--install", 1, "NEW")
            mark = home / "installer.sha256"
            mark.write_text("changed\n")
            run("--resume", 1)
            mark.write_text("mock-digest\n")
            run("--resume")
            self.assertEqual((home / "initial.txt").read_bytes(), original)
            self.assertEqual(len(list(home.glob("attempt.*"))), 2)
            self.assertTrue((home / "completed").is_file())
            run("--resume", 1)


class Publication(unittest.TestCase):
    def setUp(self):
        work = tempfile.TemporaryDirectory()
        self.addCleanup(work.cleanup)
        self.root = Path(work.name)
        self.dest = self.root / "attempt.example"
        self.dest.mkdir()
        (self.root / "completed").write_text(self.dest.name)
        self.summary = b"# Kelvin wave notebook verification\n\n**New guest reported by operator, test only.**\n"
        self.make_archive()

    def make_archive(self, initial=b"History confirmed by guest user\n"):
        (self.dest / "RESULTS.md").write_bytes(self.summary)
        archive = self.dest / "evidence.zip"
        with zipfile.ZipFile(archive, "w") as z:
            z.writestr("initial.txt", initial)
            z.writestr("RESULTS.md", self.summary)
            z.writestr("private.txt", "private fixture")
        (self.dest / "archive.sha256").write_text(report.sha(archive) + "  evidence.zip\n")

    def test_only_reviewed_markdown_sent_to_main_and_read_back(self):
        path, content = publish.checked_summary(self.root)
        self.assertNotIn(b"private fixture", content)
        encoded = base64.b64encode(content).decode()
        # Simulate both calls. No GitHub CLI is launched by this test.
        with patch.object(publish, "github", side_effect=[
                {"commit": {"sha": "a"*40}}, {"content": encoded}]) as api, patch("builtins.print"):
            publish.publish(path, content)
        create, verify = api.call_args_list
        self.assertEqual(create.args[:2], ("--method", "PUT"))
        self.assertTrue(create.args[2].endswith("/contents/" + path))
        body = json.loads(create.kwargs["data"])
        self.assertEqual(body["branch"], "main")
        self.assertEqual(body["content"], encoded)
        self.assertNotIn("sha", body)
        self.assertEqual(verify.args, (create.args[2] + "?ref=main",))

    def test_reject_changed_receipt_and_mismatched_remote(self):
        path, content = publish.checked_summary(self.root)
        with patch.object(publish, "github", side_effect=[
                {"commit": {"sha": "a"*40}}, {"content": ""}]), self.assertRaises(ValueError):
            publish.publish(path, content)
        (self.dest / "RESULTS.md").write_text("modified")
        with self.assertRaises(ValueError):
            publish.checked_summary(self.root)

    def test_reject_archive_damage_rehearsal_and_private_text(self):
        (self.dest / "evidence.zip").write_bytes(b"broken")
        with self.assertRaises(ValueError):
            publish.checked_summary(self.root)
        self.make_archive(b"GitHub reinstallation\n")
        with self.assertRaises(ValueError):
            publish.checked_summary(self.root)
        self.summary += b"token=example"
        self.make_archive()
        with self.assertRaises(ValueError):
            publish.checked_summary(self.root)


RAW = Path(os.environ.get("KELVIN_TEST_RAW", ROOT / "support/target/native-browser"))


@unittest.skipUnless((RAW / "rust-attempts.json").is_file(), "requires completed Apple silicon captures")
class SavedEvidence(unittest.TestCase):
    def test_all_18(self):
        revision = report.load(RAW / "01-shallow-water-rust.json")["machine"]["revision"]
        with tempfile.TemporaryDirectory() as temp:
            _, cases, items, _, _ = report.collect(ROOT, RAW, Path(temp), revision)
            self.assertEqual((len(cases), len(items)), (18, 126))
            self.assertEqual(len(list(Path(temp).glob("*.jpg"))), 6)

    def test_reject_damaged_saved_notebook(self):
        with tempfile.TemporaryDirectory() as temp:
            source = ROOT / "01-shallow-water/rust/lesson.ipynb"
            saved = Path(temp) / "test.ipynb"
            for case in ("wrong kernel", "altered result", "removed cell"):
                with self.subTest(case=case), self.assertRaises(ValueError):
                    book = report.load(RAW / "01-shallow-water-rust-saved.ipynb")
                    if case == "wrong kernel":
                        book["metadata"]["kernelspec"]["name"] = "python3"
                    elif case == "altered result":
                        code = next(c for c in book["cells"] if c["cell_type"] == "code")
                        code["outputs"][0]["data"]["text/plain"] = "wrong"
                    else:
                        book["cells"].pop()
                    saved.write_text(json.dumps(book))
                    report.book(source, saved, "test")

    def test_media_failures(self):
        project = "01-shallow-water/rust"
        with (ROOT / "ports/verification/first-install-66c79bf/decoded.csv").open() as data:
            reference = {(project, r["file"], int(r["picture"])): r["rgb24_sha256"]
                         for r in csv.DictReader(data) if r["project"] == project and r["runner"] == "macos-15"}
        for case in ("missing", "bad pixels", "corrupt frame", "short playback", "no notifications"):
            info = report.load(RAW / "01-shallow-water-rust.json")
            movie = next(m for m in info["media"] if "encoded" in m)
            still = next(m for m in info["media"] if "size" in m)
            if case == "missing":
                info["media"].remove(still)
            elif case == "bad pixels":
                still["pixelsEqual"] = False
            elif case == "corrupt frame":
                movie["rgb"][40] = "0" * 64
            elif case == "short playback":
                movie["end"] = 7
            else:
                movie["times"] = []
            with self.subTest(case=case), self.assertRaises(ValueError):
                report.verify_media(project, info, reference, ROOT / project)


if __name__ == "__main__":
    unittest.main(verbosity=2)
