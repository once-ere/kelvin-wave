"""Cross-check publishers before launching JupyterLab and after the last save.

A publisher writes 18 files and a register of their digests. This module
checks the exact set, checks every digest, then independently decodes the
pictures. Browser evidence must later contain those same file and RGB hashes.
"""
import csv
import hashlib
from pathlib import Path
import subprocess
import sys

from PIL import Image, ImageChops, ImageStat

from report import MEDIA, ROOT, SUBJECTS, require, sha, table


REGISTER = "verification/SHA256SUMS"
OUTPUTS = tuple(sorted((*MEDIA, "lesson.ipynb", "lesson.posim",
                       "verification/transcript.txt", "verification/comparisons.csv",
                       "claims/README.md", "hypotheses/README.md",
                       *(f"calculations/{n}.csv" for n in
                         ("experiment", "field", "graph", "profiles", "scalars")))))
PROJECTS = tuple(f"{s}/{e}" for s in SUBJECTS for e in ("c3", "wolframscript"))


def files(folder):
    rows = (folder / REGISTER).read_text(encoding="ascii").splitlines()
    names = [r[66:] for r in rows]
    require(sorted(names) == list(OUTPUTS), f"{folder} register")
    for name in OUTPUTS:
        item = folder / name
        require(not item.is_symlink() and item.is_file() and item.stat().st_size > 0
                and f"{sha(item)}  {name}" in rows, str(item))
    return [(name, sha(folder / name)) for name in (*OUTPUTS, REGISTER)]


def products(root):
    for project in PROJECTS:
        folder = root / project / "build"
        require(not folder.is_symlink(), project)
        for name, digest in files(folder):
            if name in ("lesson.ipynb", "lesson.posim", "verification/transcript.txt"):
                require(digest == sha(root / project / name), f"{project} {name} vs publication")
            yield project, name, digest
        if project.endswith("/c3"):
            yield project, "kelvin", sha(folder / "kelvin")


def decode(file, count):
    # Do not compare compressed WebM bytes between encoders. Read every
    # uncompressed RGB frame in order and reject a partial or extra frame.
    args = ["ffmpeg", "-nostdin", "-v", "error", "-xerror", "-threads", "1",
            "-filter_threads", "1", "-i", str(file), "-map", "0:v:0", "-pix_fmt",
            "rgb24", "-fps_mode", "passthrough", "-threads", "1", "-f", "rawvideo", "-"]
    with subprocess.Popen(args, stdout=subprocess.PIPE) as proc:
        try:
            for _ in range(count):
                rgb = proc.stdout.read(1000 * 560 * 3)
                require(len(rgb) == 1000 * 560 * 3, str(file))
                yield rgb
            require(not proc.stdout.read(1) and proc.wait() == 0, str(file))
        finally:
            if proc.poll() is None:
                proc.kill()


def measure(before, after):
    # Fonts and encoder rounding differ. Compare each complete picture and
    # also its local content, so a shifted diagram or blank title cannot hide
    # behind a large white background. The Rust reader checks the equations.
    a, b = (Image.frombytes("RGB", (1000, 560), data) for data in (before, after))
    mean = sum(ImageStat.Stat(ImageChops.difference(a, b)).mean) / 3
    grid = ImageChops.difference(a.resize((20, 14), Image.Resampling.BOX),
                                 b.resize((20, 14), Image.Resampling.BOX))
    worst = max(high for low, high in grid.getextrema())
    return mean, worst


def inspect(root):
    for project in PROJECTS:
        print("Reviewing 197 pictures in", project, flush=True)
        for name in MEDIA:
            count = 96 if name.endswith(".webm") else 1
            old = decode(root / project / name, count)
            new = decode(root / project / "build" / name, count)
            for index, (a, b) in enumerate(zip(old, new, strict=True), 1):
                mean, worst = (0., 0) if a == b else measure(a, b)
                require(mean <= 6 and worst <= 55,
                        f"{project}/{name}, picture {index}, mean {mean}, grid {worst}")
                yield project, name, index, hashlib.sha256(b).hexdigest(), f"{mean:.6f}", worst


def read_table(path):
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def check(root, attempt):
    actual = list(products(root))
    saved = read_table(attempt / "outputs.csv")
    require(actual == [(r["project"], r["file"], r["sha256"]) for r in saved],
            "publisher products changed after building")
    rows = read_table(attempt / "rendered.csv")
    expected = [(p, n, i + 1) for p in PROJECTS for n in MEDIA
                for i in range(96 if n.endswith(".webm") else 1)]
    require([(r["project"], r["file"], int(r["picture"])) for r in rows] == expected,
            "missing or repeated picture")
    return {key: row["rgb24_sha256"] for key, row in zip(expected, rows, strict=True)}


if __name__ == "__main__":
    destination = Path(sys.argv[1])
    table(destination / "outputs.csv", "project file sha256", products(ROOT))
    table(destination / "rendered.csv", "project file picture rgb24_sha256 mean_error max_block_error",
          inspect(ROOT))
    check(ROOT, destination)
