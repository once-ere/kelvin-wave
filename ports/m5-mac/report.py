"""Check the guest's browser evidence and archive only explicitly named outputs.

Run by install.sh after all three editions return successfully. The detailed
archive stays in the guest. RESULTS.md contains the small reviewable summary.
"""
import csv
import hashlib
import json
import re
import subprocess
import sys
import zipfile
from datetime import datetime, timezone
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]
ENGINE = "f656982a9eed262f5d99a7dba1753f3f19171f87"
LINUX_ENGINE = "c5eb83d9e27a7b3c7fc98823a87686e001121b2c"
SUBJECTS = ("01-shallow-water", "02-baroclinic-ocean", "03-rotating-channel",
            "04-equatorial-topology", "05-warming-climate", "06-fjords-lakes")
EDITIONS = ("rust", "c3", "wolframscript")
MEDIA = ("figures/geometry.png", "figures/balance.png", "graphs/comparison.png",
         "figures/field.png", "videos/wave.webm", "graphs/profiles.png",
         "videos/profiles.webm")


def require(condition, detail):
    # Unlike assert, these checks cannot be disabled with Python's -O option.
    if not condition:
        raise ValueError(f"Verification failed for {detail}")


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load(path):
    return json.loads(path.read_text(encoding="utf-8"))


def cell_text(value):
    return "".join(value)


def table(path, header, rows):
    with path.open("x", newline="", encoding="utf-8") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(header.split())
        writer.writerows(rows)


def book(source, saved, tag):
    """Check the actual saved file, independently of the browser's summary."""
    original, actual = load(source), load(saved)
    require(actual["metadata"]["kernelspec"]["name"] == "posim", tag + " kernel")
    count = 0
    results = []
    for ref, cell in zip(original["cells"], actual["cells"], strict=True):
        require(ref["cell_type"] == cell["cell_type"] and ref.get("id") == cell.get("id")
                and cell_text(ref["source"]) == cell_text(cell["source"]), tag + " cell source")
        if ref["cell_type"] != "code":
            continue
        count += 1
        require(cell["execution_count"] == count, tag + " execution order")
        for i, (a, b) in enumerate(zip(ref["outputs"], cell["outputs"], strict=True), 1):
            require(a["output_type"] == b["output_type"] == "execute_result", tag + " output type")
            answer = cell_text(b["data"]["text/plain"])
            require(answer == cell_text(a["data"]["text/plain"]), tag + " answer")
            results.append((count, i, answer))
    return count, results


def verify_media(project, info, reference, folder):
    """Check file identity, live playback and every independent FFmpeg decode."""
    items = {x["name"]: x for x in info["media"]}
    require(len(items) == len(info["media"]) == len(MEDIA), project + " visual count")
    measurements, frames = [], []
    for name in MEDIA:
        tag = project + "/" + name
        item = items[Path(name).name]
        require(sha(folder / name) == item["sha256"], tag + " file")
        movie = name.endswith(".webm")
        require(len(item["rgb"]) == (96 if movie else 1), tag + " frame count")
        for i, digest in enumerate(item["rgb"], 1):
            require(digest == reference[project, name, i], f"{tag} picture {i} vs platform reference")
            frames.append((project, name, i, digest))
        if movie:
            times = item["times"]
            allowed = {round(i * 1000 / 12) for i in range(96)}
            require(item["width"] == 1000 and item["height"] == 560 and item["encoded"] == 96
                    and item["end"] == item["duration"] == 8, tag + " movie")
            require(times == sorted(set(times)) and set(times) <= allowed and len(times) >= 90
                    and times[0] <= 100 and times[-1] > 7800, tag + " browser times")
            start, end = item["captureOnReplay"]
            require(3.4 <= start <= end < 8, tag + " replay")
            extra = (item["end"], len(times), item["dropped"])
        else:
            require(item["pixelsEqual"] is True and item["size"] == [1000, 560], tag + " pixels")
            extra = ("", "", "")
        measurements.append((project, name, item["sha256"], len(item["rgb"]), *extra))
    return measurements, frames


def sheet(raw, lesson, destination, system="Apple silicon"):
    """Arrange the seven actual browser views in each of three columns."""
    page = Image.new("RGB", (1620, 2330), "#f3f7fa")
    draw = ImageDraw.Draw(page)
    title = ImageFont.load_default(size=28)
    label = ImageFont.load_default(size=20)
    draw.text((22, 12), lesson + "   /   JupyterLab on " + system, font=title, fill="#133b50")
    for col, edition in enumerate(EDITIONS):
        x = 20 + 530 * col
        draw.text((x, 54), ("Rust", "C3", "WolframScript")[col], font=title, fill="#15435b")
        for pos, file in enumerate(MEDIA):
            y, name = 99 + 316 * pos, Path(file).name
            desc = name + ("   replay" if name.endswith(".webm") else "")
            draw.text((x, y), desc, font=label, fill="#245164")
            with Image.open(raw / f"{lesson}-{edition}-{name}.png") as image:
                require(image.width >= 820 and image.height >= 454, lesson + " " + name)
                image.thumbnail((506, 285), Image.Resampling.LANCZOS)
                page.paste(image, (x, y + 25))
    page.save(destination, quality=91, subsampling=0)


def collect(root, raw, dest, revision, *, rebuild=None, distributed=False, linux=False):
    """Read this run only. Never walk the private Jupyter configuration tree."""
    platform = "Linux x86_64" if linux else "Darwin arm64"
    runner = "ubuntu-26.04" if linux else "macos-15"
    engine = LINUX_ENGINE if linux else ENGINE
    with (root / "ports/verification/first-install-66c79bf/decoded.csv").open(encoding="utf-8") as f:
        reference = {(r["project"], r["file"], int(r["picture"])): r["rgb24_sha256"]
                     for r in csv.DictReader(f) if r["runner"] == runner}
    require(len(reference) == 3546, runner + " reference")
    if rebuild is not None:
        from publications import check
        reference.update(check(root, rebuild))
    sessions, media, frames, replies, attempts, copies = [], [], [], [], [], []
    machine = None
    for edition in EDITIONS:
        history = raw / (edition + "-attempts.json")
        copies.append(history)
        entries = load(history)
        require({e["project"] for e in entries} == {s + "/" + edition for s in SUBJECTS}, edition)
        for lesson in SUBJECTS:
            project = lesson + "/" + edition
            tag = lesson + "-" + edition
            events = [e for e in entries if e["project"] == project]
            require(1 <= len(events) <= 3 and events[-1]["result"] == "passed"
                    and all(e["result"] in ("initial idle timeout", "incomplete playback")
                            for e in events[:-1]), project + " attempts")
            for number, e in enumerate(events, 1):
                require(e["attempt"] == number, project + " attempt order")
                attempts.append((project, number, e["start"], e["end"], e["result"]))
            report = raw / (tag + ".json")
            info = load(report)
            machine = info["machine"] if distributed else machine or info["machine"]
            require(info["project"] == project and info["machine"] == machine
                    and machine["platform"] == platform and machine["revision"] == revision
                    and machine["engine"] == engine, project + " configuration")
            folder = root / project
            if rebuild is not None and edition != "rust":
                folder /= "build"
                require(info.get("buildRegister") == sha(folder / "verification/SHA256SUMS"),
                        project + " rebuilt files")
            else:
                require("buildRegister" not in info, project + " unexpected rebuild")
            source = folder / "lesson.ipynb"
            saved = raw / (tag + "-saved.ipynb")
            exercise = raw / (tag + "-practice.ipynb")
            copies.extend((report, saved, exercise))
            count, answers = book(source, saved, tag)
            require(book(source, exercise, tag) == (count, answers), project + " practice")
            require(info["original"] == sha(source) and info["saved"] == sha(saved)
                    and info["kernel"] == "posim" and info["priorReplies"] == 0
                    and info["codeCells"] == count and info["replies"] == len(answers)
                    and info["last"] == answers[-1][2] and info["shutdown"] == "clean", project)
            require(info["reopened"] == dict(kernel="posim", shutdown="clean", saved=sha(saved),
                    replies=len(answers), visibleLast=info["last"]), project + " reopening")
            require(info["practice"] == dict(shiftEnter=count, restartAndRunAll=count),
                    project + " keyboard and restart")
            with (folder / "verification/comparisons.csv").open(encoding="utf-8") as f:
                numeric = len(list(csv.DictReader(f)))
            require(info["guide"]["reader"] == "../rust/target/release/" + lesson[3:], tag)
            for check, kind in [(info["guide"]["initial"], "saved"), (info["check"], "saved"),
                                (info["guide"]["fresh"], "freshly executed")]:
                require(f"{len(answers)} posim outputs match the {kind} notebook" in check
                        and f"{numeric} numerical comparisons and project file checks" in check, tag)
            require("96 frames, 16767 sites per frame" in info["model"]
                    and "minima across 96 frames" in info["model"], tag + " physical model")
            measurements, rgb = verify_media(project, info, reference, folder)
            media.extend(measurements)
            frames.extend(rgb)
            replies.extend((project, *r) for r in answers)
            sessions.append((project, count, len(answers), numeric, info["last"], info["saved"]))
    require((len(sessions), sum(s[1] for s in sessions), len(replies), sum(s[3] for s in sessions),
             len(media), len(frames)) == (18, 60, 366, 177, 126, 3546), "course totals")
    for lesson in SUBJECTS:
        sheet(raw, lesson, dest / (lesson[:2] + ".jpg"), "Ubuntu 26.04" if linux else "Apple silicon")
    table(dest / "sessions.csv", "project cells replies comparisons last saved_sha256", sessions)
    table(dest / "media.csv", "project file sha256 pictures seconds notifications dropped", media)
    table(dest / "decoded.csv", "project file picture rgb24_sha256", frames)
    table(dest / "replies.csv", "project cell reply value", replies)
    table(dest / "attempts.csv", "project attempt start_utc end_utc outcome", attempts)
    return machine, sessions, media, attempts, copies


def main(attempt):
    records = attempt.parent
    revision = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT, text=True).strip()
    require(re.fullmatch("[a-f0-9]{40}", revision) and
            (records / "revision").read_text().strip() == revision, "source revision")
    initial = (records / "initial.txt").read_text()
    if initial.endswith("GitHub reinstallation\n"):
        kind = "GitHub reinstallation on a previously provisioned Mac"
    else:
        require(initial.endswith("History confirmed by guest user\n") and
                "No Apple command line tools receipt" in initial, "initial guest record")
        kind = "New guest reported by operator, initial software checks passed"
    raw = ROOT / "support/target/native-browser"
    mode = (records / "mode").read_text().strip()
    require(mode in ("source", "published", "rehearsal") and
            (mode == "rehearsal") == initial.endswith("GitHub reinstallation\n"), "mode")
    rebuild = None if mode == "published" else attempt
    build_text = "Used existing C3 and WolframScript publications."
    picture_text = "All 3,456 decoded movie frames matched the Apple silicon reference at revision 66c79bf."
    if rebuild:
        builds = (attempt / "builds.txt").read_text().splitlines()
        wolfram = "WolframScript local build" if mode == "source" else "WolframScript Windows transfer"
        require([line[21:] for line in builds] == [s + " " + action for s in SUBJECTS
                for action in ("C3 build", wolfram, "both completed")], "publisher history")
        build_text = ("CMake compiled and linked six C3 projects on Apple silicon. " +
                      ("WolframScript rebuilt six projects locally on Apple silicon." if mode == "source"
                       else "Six WolframScript projects were rebuilt on licensed Windows and transferred to this Mac."))
        picture_text = ("All 3,456 video frames were decoded. The Rust pictures matched the earlier Mac reference. "
                        "The C3 and WolframScript pictures matched the independently decoded builds. "
                        "Each was also compared with the corresponding published picture.")
    machine, cases, media, attempts, copies = collect(ROOT, raw, attempt, revision, rebuild=rebuild)
    require(machine["calculator"] == sha(ROOT / ".upstream/target/release/posim"), "calculator")
    for lesson in SUBJECTS:
        executable = sha(ROOT / lesson / "rust/target/release" / lesson[3:])
        for edition in EDITIONS:
            require(load(raw / f"{lesson}-{edition}.json")["executable"] == executable, lesson)
    now = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC")
    movies = [r for r in media if r[4]]
    versions = []
    for key in ("os", "lab", "browser", "playwright", "python", "rust", "node"):
        value = machine[key]
        require(re.fullmatch(r"[- .\w()+]+", value) and len(value) < 100, key)
        versions.append(f"| {key} | {value} |")
    lines = ["# Kelvin wave notebook verification", "", f"**{kind}.** Completed {now}.", "",
             f"Tested [revision {revision}](https://github.com/once-ere/kelvin-wave/tree/{revision}).",
             f"Apple silicon, rustSolveIt revision {ENGINE}.", "",
             "The posim kernel executed the six lessons in all three published editions in JupyterLab.",
             "The Rust calculator and lesson programs were built locally. " + build_text, "",
             f"All 18 passed in {len(attempts)} attempts. The 60 code cells produced 366 replies including 177 numerical comparisons.",
             "Both shutdowns, reopening, individual cell execution and kernel restart passed for each notebook.", "",
             "All 90 still images matched the displayed pixels. All 36 videos reached eight seconds.",
             f"Chromium reported {sum(r[6] for r in movies)} dropped frames and {min(r[5] for r in movies)} to {max(r[5] for r in movies)} distinct frame notifications per movie.",
             picture_text, "",
             "| Component | Version |", "|---|---|", *versions, "",
             "| Subject and edition | Cells | Replies | Comparisons | Final answer |",
             "|---|---:|---:|---:|---:|"]
    for row in cases:
        lines.append("| " + " | ".join(map(str, row[:5])) + " |")
    summary = attempt / "RESULTS.md"
    summary.write_text("\n".join(lines) + "\n", encoding="utf-8")
    files = [records / n for n in ("initial.txt", "installer.sha256", "revision")]
    files += [attempt / n for n in ("start.txt", "versions.txt", "python-packages.txt", "brew-packages.txt")]
    files.append(records / "mode")
    if rebuild:
        files.append(attempt / "builds.txt")
    files += [summary, *attempt.glob("*.csv"), *attempt.glob("*.jpg")]
    # Each original view is archived losslessly. Exclude server configuration,
    # raw logs, connection files, private receipts and failure screenshots.
    copies += [raw / f"{s}-{e}-{Path(m).name}.png" for s in SUBJECTS for e in EDITIONS for m in MEDIA]
    payload = {p.name: p for p in files}
    if rebuild:
        from publications import OUTPUTS, PROJECTS, REGISTER
        payload.update({"rebuilt/" + p + "/" + n: ROOT / p / "build" / n
                        for p in PROJECTS for n in (*OUTPUTS, REGISTER)})
    payload.update({"browser/" + p.name: p for p in copies})
    checks = "".join(f"{sha(p)}  {n}\n" for n, p in sorted(payload.items()))
    archive = attempt / "evidence.zip"
    with zipfile.ZipFile(archive, "x", zipfile.ZIP_DEFLATED) as z:
        for n, p in payload.items():
            z.write(p, n)
        z.writestr("SHA256SUMS", checks)
    with zipfile.ZipFile(archive) as z:
        require(z.testzip() is None and all(hashlib.sha256(z.read(n)).hexdigest() == sha(p)
                for n, p in payload.items()), "archive readback")
    (attempt / "archive.sha256").write_text(sha(archive) + "  evidence.zip\n", encoding="ascii")
    print("Verified the evidence archive and its contents.")


if __name__ == "__main__":
    main(Path(sys.argv[1]).resolve())
