# First macOS installation and JupyterLab test record

**Blank worksheet.** Print this page or copy the tables onto paper. Follow the [setup guide](README.md) and [test procedure](TEST.md). Record what you observe. Leave an unknown value marked **unknown**. Use **pass**, **fail** or **skipped** for each check. Avoid passwords, serial numbers, account details, full server addresses and login codes.

## Before installing developer tools

The **host** is the physical Mac. The **guest** is the new macOS desktop inside UTM. Only the guest must start without developer tools.

| Observation | Record here |
|---|---|
| Date, local time, time zone and tester initials | |
| Host chip, macOS version, memory and free space | |
| UTM version, new guest name, cores, memory and virtual disk size | |
| New empty virtual disk, automatic Apple image download, image name if shown | |
| No migration, imported accounts, cloud synchronization, shared folders, clipboard sharing or attached host disks | |
| Guest network mode and any extra host changes requested or made | |
| Guest macOS version and build, processor type and virtual model | |
| Guest and account check, local administrator confirmed | |
| Exact inspection messages, including any FOUND lines | |
| Guest Applications checked for Xcode under any name | |
| Was the guest unprovisioned when inspected? Give the history and evidence. | |

## Installation in the guest

| Observation | Record here |
|---|---|
| Time of first install request, Apple dialog and outcome | |
| Developer directory, tools receipt version, compiler and linker paths, Git version | |
| Chrome, Homebrew, Python, FFmpeg and ffprobe versions | |
| Rust compiler version, architecture and Cargo version | |
| Full Kelvin wave revision from Git | |
| Python path, package check and JupyterLab version | |
| Full rustSolveIt revision and calculator architecture | |
| Optional Gemini comparison, if run. Give the counts for both Rust builds, Python and Notebook 01. | |
| Did the notebook reproduce 14 replies? Did each example match all nine inputs and pass all 13 comparisons? | |
| Did the files in the ZIP and both calculator reports match their respective references? Record any differences. | |
| Final line of the six-lesson verification | |

Use **Chrome → About Google Chrome** inside the guest for its version. Use the versions printed in Terminal for the other programs.

## Run and save each notebook

Write the lesson number in any separate notes. For **Start** check that saved code outputs were absent. For **Run** check the kernel, cell numbering, absence of errors and completed save. Enter the observed numbers. In **Checks** record the outcomes of `check`, `execute` and `media` in that order.

| Lesson | Start | Run | Cells | Final answer | Results | Comparisons | Shutdown | Checks |
|---|---|---|---:|---|---:|---:|---|---|
| 01 Shallow water | | | | | | | | |
| 02 Baroclinic ocean | | | | | | | | |
| 03 Rotating channel | | | | | | | | |
| 04 Equatorial waves | | | | | | | | |
| 05 Warming climate | | | | | | | | |
| 06 Fjords and lakes | | | | | | | | |

## Inspect each item in JupyterLab

Check the [individual visual predictions](TEST.md#c-inspect-all-seven-visual-items). **Geometry** and **Balance** refer to the two diagram filenames. For the movies record the time reached, the observed motion and any pauses or missing pictures. Use the notes area for detail. A completed player clock alone cannot establish smooth playback.

| Lesson | Geometry | Balance | Graph 1 | Map | Map movie | Graph 2 | Comparison movie |
|---|---|---|---|---|---|---|---|
| 01 | | | | | | | |
| 02 | | | | | | | |
| 03 | | | | | | | |
| 04 | | | | | | | |
| 05 | | | | | | | |
| 06 | | | | | | | |

| Final review | Observed |
|---|---|
| Completed notebooks out of 6, cells out of 20, results out of 122, comparisons out of 59 | |
| Diagrams out of 12, graphs out of 12, maps out of 6, videos completed out of 12 | |
| Any missed checks, first error, changes to the instructions, retries and outcomes | |
| First installation verdict and reason | |
| Notebook and media verdict and reason | |
| Guest shut down, record kept, any unexpected changes to host | |

A guest with uncertain starting history can still pass the notebook checks. Label the first installation **unverified** in that case. Keep failed attempts and later successful retries separate.

**Notes on motion, labels, equations, errors and retries**

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________
