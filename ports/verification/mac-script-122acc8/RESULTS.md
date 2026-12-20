# Kelvin wave notebook verification

**GitHub reinstallation on a previously provisioned Mac.** Completed 2026-12-20 05:35:29 UTC.

Tested [revision 122acc89e54dacbbbd6001cc2947034e00d3a056](https://github.com/once-ere/kelvin-wave/tree/122acc89e54dacbbbd6001cc2947034e00d3a056).
Apple silicon, rustSolveIt revision f656982a9eed262f5d99a7dba1753f3f19171f87.

The posim kernel executed the six lessons in all three published editions in JupyterLab.
The Rust calculator and lesson programs were built locally. The C3 and WolframScript publications were used as supplied.

All 18 passed in 18 attempts. The 60 code cells produced 366 replies including 177 numerical comparisons.
Both shutdowns, reopening, individual cell execution and kernel restart passed for each notebook.

All 90 still images matched the displayed pixels. All 36 videos reached eight seconds.
Chromium reported 2 dropped frames and 94 to 96 distinct frame notifications per movie.
All 3,456 decoded movie frames matched the Apple silicon reference at revision 66c79bf.

| Component | Version |
|---|---|
| os | 15.8.3 |
| lab | 4.7.0 |
| browser | 161.0.8219.4 |
| playwright | 1.66.1 |
| python | Python 3.13.18 |
| rust | rustc 1.100.1 (20ddd0171 2026-11-25) |
| node | v24.24.0 |

| Subject and edition | Cells | Replies | Comparisons | Final answer |
|---|---:|---:|---:|---:|
| 01-shallow-water/rust | 3 | 14 | 6 | 0.8646647167633873 |
| 02-baroclinic-ocean/rust | 3 | 19 | 9 | 49.55371955948746 |
| 03-rotating-channel/rust | 3 | 21 | 9 | 2.4144598168787583 |
| 04-equatorial-topology/rust | 4 | 14 | 9 | 0.6065306597126334 |
| 05-warming-climate/rust | 3 | 21 | 10 | 837.0948140632391 |
| 06-fjords-lakes/rust | 4 | 33 | 16 | 0.7364028618842733 |
| 01-shallow-water/c3 | 3 | 14 | 6 | 0.8646647167633873 |
| 02-baroclinic-ocean/c3 | 3 | 19 | 9 | 49.55371955948746 |
| 03-rotating-channel/c3 | 3 | 21 | 9 | 2.4144598168787583 |
| 04-equatorial-topology/c3 | 4 | 14 | 9 | 0.6065306597126334 |
| 05-warming-climate/c3 | 3 | 21 | 10 | 837.0948140632391 |
| 06-fjords-lakes/c3 | 4 | 33 | 16 | 0.7364028618842733 |
| 01-shallow-water/wolframscript | 3 | 14 | 6 | 0.8646647167633873 |
| 02-baroclinic-ocean/wolframscript | 3 | 19 | 9 | 49.55371955948746 |
| 03-rotating-channel/wolframscript | 3 | 21 | 9 | 2.4144598168787583 |
| 04-equatorial-topology/wolframscript | 4 | 14 | 9 | 0.6065306597126334 |
| 05-warming-climate/wolframscript | 3 | 21 | 10 | 837.0948140632391 |
| 06-fjords-lakes/wolframscript | 4 | 33 | 16 | 0.7364028618842733 |
