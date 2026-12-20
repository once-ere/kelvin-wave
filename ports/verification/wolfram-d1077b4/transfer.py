"""Reproduce the exact licensed Windows build for one GitHub Mac rehearsal.

This historical record is only for the hosted test without a Wolfram license.
The M5 guest never uses it. The generated files were byte-identical to Git
except for the two occurrences of a WebM track identifier and the matching
hashes in the register. Store the differences and all 114 expected digests.
"""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "ports/m5-mac"))
from publications import OUTPUTS, REGISTER, SUBJECTS, files, read_table, require, sha, table

HERE = Path(__file__).resolve().parent


def record(root):
    rows = []
    for study in SUBJECTS:
        original = ROOT / study / "wolframscript"
        rebuilt = root / study / "wolframscript/build"
        for name, digest in files(rebuilt):
            old, new = (p.joinpath(name).read_bytes() for p in (original, rebuilt))
            first, second = "", ""
            if name.endswith(".webm"):
                # This particular FFmpeg muxer wrote the track identifier
                # after the three bytes 73 c5 88, then referred to it again.
                require(new[281:284] == old[281:284] == bytes.fromhex("73c588"), name)
                a, b = old[284:292], new[284:292]
                require(old.count(a) == 2 and old.replace(a, b) == new, name)
                first, second = a.hex(), b.hex()
            elif name != REGISTER:
                require(old == new, name)
            rows.append((study, name, digest, first, second))
    table(HERE / "rebuilt.csv", "lesson file sha256 old_track new_track", rows)


def recover(root):
    rows = read_table(HERE / "rebuilt.csv")
    expected = [(s, n) for s in SUBJECTS for n in (*OUTPUTS, REGISTER)]
    require([(r["lesson"], r["file"]) for r in rows] == expected, "transfer inventory")
    for study in SUBJECTS:
        original = ROOT / study / "wolframscript"
        dest = root / study / "wolframscript/build"
        dest.mkdir(parents=True, exist_ok=False)
        for row in (r for r in rows if r["lesson"] == study):
            name = row["file"]
            if name == REGISTER:
                data = "".join(f"{sha(dest / n)}  {n}\n" for n in OUTPUTS).encode("ascii")
            else:
                data = (original / name).read_bytes()
                if name.endswith(".webm"):
                    data = data.replace(bytes.fromhex(row["old_track"]), bytes.fromhex(row["new_track"]))
            target = dest / name
            target.parent.mkdir(exist_ok=True)
            target.write_bytes(data)
            require(sha(target) == row["sha256"], f"Windows transfer {study}/{name}")
        files(dest)
        print("Verified all 19 files from licensed Windows build", study)


if __name__ == "__main__":
    if len(sys.argv) == 3 and sys.argv[1] == "--record":
        record(Path(sys.argv[2]))
    elif len(sys.argv) == 3 and sys.argv[1] == "--recover":
        recover(Path(sys.argv[2]))
    else:
        sys.exit("Use --record or --recover with the root of the isolated test checkout.")
