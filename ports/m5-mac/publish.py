"""Optional, explicit publication of one reviewed summary. Run after install.sh.

Only the Markdown summary is sent. No general directory upload or Git staging
is used. GitHub's create-file endpoint receives no existing file identifier,
so it refuses to replace a file at this path.
"""
import base64
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import zipfile

REPOSITORY = "once-ere/kelvin-wave"


def checked_summary(records):
    name = (records / "completed").read_text().strip()
    if not re.fullmatch(r"attempt\.[A-Za-z0-9]+", name):
        raise ValueError("Invalid completion record")
    folder = records / name
    archive = folder / "evidence.zip"
    digest = hashlib.sha256(archive.read_bytes()).hexdigest()
    recorded = (folder / "archive.sha256").read_text().split()
    if recorded != [digest, "evidence.zip"]:
        raise ValueError("The archive has changed")
    with zipfile.ZipFile(archive) as z:
        initial = z.read("initial.txt")
        if not initial.endswith(b"History confirmed by guest user\n"):
            raise ValueError("Only an operator-confirmed guest run can be published here")
        report = z.read("RESULTS.md")
    if report != (folder / "RESULTS.md").read_bytes():
        raise ValueError("The local summary differs from the archived copy")
    text = report.decode("utf-8")
    if (not text.startswith("# Kelvin wave notebook verification\n\n**New guest reported by operator,")
            or len(report) > 16000 or re.search(r"[\x00-\x09\x0b-\x1f\x7f]|token=|/Users/|"
            r"127\.0\.0\.1|localhost|password|Authorization:|gh[pousr]_", text, re.I)):
        raise ValueError("Unexpected or private summary content")
    path = "ports/verification/m5-guest/" + digest[:20] + ".md"
    return path, report + f"\nPrivate evidence archive SHA-256 \x60{digest}\x60.\n".encode()


def github(*args, data=None):
    result = subprocess.run(["gh", "api", "--hostname", "github.com", *args], check=True,
                            input=data, stdout=subprocess.PIPE)
    return json.loads(result.stdout)


def publish(path, content):
    endpoint = "repos/" + REPOSITORY + "/contents/" + path
    payload = {"branch": "main", "message": "Record Apple silicon guest notebook verification",
               "content": base64.b64encode(content).decode("ascii")}
    created = github("--method", "PUT", endpoint, "--input", "-", data=json.dumps(payload).encode())
    commit = created["commit"]["sha"]
    if not re.fullmatch("[a-f0-9]{40}", commit):
        raise ValueError("GitHub did not return a commit identifier")
    saved = github(endpoint + "?ref=main")
    if base64.b64decode(saved["content"]) != content:
        raise ValueError("GitHub returned different bytes. Inspect the commit before retrying.")
    print(f"Verified https://github.com/{REPOSITORY}/blob/{commit}/{path}")


def main():
    if sys.argv[1:] not in (["--preview"], ["--publish"]):
        sys.exit("Use --preview to inspect or --publish to request publication.")
    path, content = checked_summary(Path.home() / "Kelvin-Verification")
    print(content.decode("utf-8"))
    print(f"Public destination https://github.com/{REPOSITORY}/blob/main/{path}")
    if sys.argv[1] == "--preview":
        return
    if not sys.stdin.isatty() or not sys.stdout.isatty():
        sys.exit("Review this in a terminal before publishing.")
    if input("Type PUBLISH to create this public file on main. ") != "PUBLISH":
        sys.exit("Cancelled without contacting GitHub.")
    publish(path, content)


if __name__ == "__main__":
    main()
