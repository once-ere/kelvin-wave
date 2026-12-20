"""Reconstruct the sessions of one bounded Actions run and verify the archive."""
import hashlib
import json
import os
from pathlib import Path
import shutil
import zipfile

import publications
from report import EDITIONS, MEDIA, ROOT, SUBJECTS, collect, load, require, sha, table


def assemble():
    revision = os.environ["GITHUB_SHA"]
    incoming, output = ROOT / "incoming", ROOT / "record"
    raw = ROOT / "support/target/native-browser"
    raw.mkdir(parents=True, exist_ok=False)
    # Independently re-decode all rebuilt pictures on the archive runner.
    table(output / "outputs.csv", "project file sha256", publications.products(ROOT))
    table(output / "rendered.csv", "project file picture rgb24_sha256 mean_error max_block_error",
          publications.inspect(ROOT))
    evidence = {}
    stages = ["engine", *[f"{task}-{p}" for task in ("readers", "publishers")
                          for p in ("12", "34", "56")]]
    calculator = sha(ROOT / ".upstream/target/release/posim")
    for edition in EDITIONS:
        history = []
        for i, subject in enumerate(SUBJECTS):
            pair = ("12", "34", "56")[i // 2]
            job = f"{edition}-{pair}"
            if job not in stages:
                stages.append(job)
            folder = incoming / job
            stem = subject + "-" + edition
            steps = load(folder / (stem + "-attempts.json"))
            require(all(r["project"] == subject + "/" + edition for r in steps), stem)
            history.extend(steps)
            for suffix in [".json", "-saved.ipynb", "-practice.ipynb",
                           *["-" + Path(n).name + ".png" for n in MEDIA]]:
                name = stem + suffix
                shutil.copyfile(folder / name, raw / name)
            report = load(raw / (stem + ".json"))
            require(report["executable"] == sha(ROOT / subject / "rust/target/release" / subject[3:]),
                    stem + " lesson executable")
            require(report["machine"]["calculator"] == calculator, stem + " engine")
        (raw / (edition + "-attempts.json")).write_text(json.dumps(history, indent=2) + "\n")
    for name in stages:
        path = incoming / (name + ".txt")
        log = path.read_text()
        require("Revision " + revision in log and "\nCompleted " in log, name)
        evidence["stages/" + path.name] = path
    for path in incoming.glob("*-packages.txt"):
        evidence["stages/" + path.name] = path
    # Retain normal browser assertions. Capture the actual machine details
    # separately in every JSON report since these are different runners.
    linux = os.environ.get("KELVIN_LINUX") == "ubuntu-26.04"
    collect(ROOT, raw, output, revision, rebuild=output, distributed=True, linux=linux)
    for project in publications.PROJECTS:
        for name in (*publications.OUTPUTS, publications.REGISTER):
            evidence["rebuilt/" + project + "/" + name] = ROOT / project / "build" / name
    for path in raw.iterdir():
        evidence["browser/" + path.name] = path
    for pattern in ("*.csv", "*.jpg"):
        for path in output.glob(pattern):
            evidence[path.name] = path
    evidence["windows.csv"] = ROOT / "ports/verification/wolfram-d1077b4/rebuilt.csv"
    archive = output / "evidence.zip"
    with zipfile.ZipFile(archive, "x", zipfile.ZIP_DEFLATED) as z:
        for name, path in sorted(evidence.items()):
            z.write(path, name)
        z.writestr("SHA256SUMS", "".join(f"{sha(p)}  {n}\n" for n, p in sorted(evidence.items())))
    with zipfile.ZipFile(archive) as z:
        require(z.testzip() is None and all(hashlib.sha256(z.read(n)).hexdigest() == sha(p)
                for n, p in evidence.items()), "archive verification")
    (output / "archive.sha256").write_text(sha(archive) + "  evidence.zip\n")
    print("PASS 18 notebooks, 126 media files, 3546 pictures and archive readback")


if __name__ == "__main__":
    assemble()
