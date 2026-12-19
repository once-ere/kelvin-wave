# First installations on Ubuntu and reinstallation on Apple silicon

**19 December 2026, Coordinated Universal Time (UTC).** A first installation starts before the project's developer tools have ever been installed. A reinstallation starts on a computer that has had those tools before. The Ubuntu tests started from new copies of Canonical's minimal operating systems. The Mac test started from a GitHub computer with tools already installed. Its existing development software was set aside before new copies were installed.

| Test computer | Starting condition | Notebooks saved and checked | Still images checked | Videos completed |
|---|---|---:|---:|---:|
| [Ubuntu 24.04.5](https://github.com/once-ere/kelvin-wave/actions/runs/50489631166/job/155789204594) | New system, 26 absence checks passed | 6/6 | 30/30 | 12/12 |
| [Ubuntu 26.04.1](https://github.com/once-ere/kelvin-wave/actions/runs/50489631166/job/155789204741) | New system, 26 absence checks passed | 6/6 | 30/30 | 12/12 |
| [Apple silicon](https://github.com/once-ere/kelvin-wave/actions/runs/50489867549/job/155789943047) | Reinstallation, build verified, browser results under review | Pending | Pending | Pending |

**Remaining limitation.** A Mac that had never had developer tools installed was unavailable. GitHub [documents the restrictions on running a second virtual machine on its Apple silicon hosts](https://docs.github.com/en/actions/reference/runners/github-hosted-runners). The Mac test did not cover the interactive installation dialog on a fresh copy of macOS. A first-time Mac user should follow the [first installation checklist](../../clean-install/README.md) and [step 2A](../../README.md#2a-mac). The machine preparation in the automated Mac test is for disposable GitHub machines only.

## The Ubuntu starting conditions

A **virtual machine** runs a separate operating system with its own disk. The physical or virtual computer running it is the **host**. The system inside it is the **guest**. The [Ubuntu workflow](../../../.github/workflows/ubuntu-minimal.yml) used each GitHub host to boot and operate one guest. The [boot script](../../clean-install/boot-ubuntu.sh) downloaded the original Ubuntu disk and checked its SHA-256 fingerprint, a value computed from all the file's bytes. It used the following images and expected values from Canonical.

| System disk | SHA-256 from Canonical |
|---|---|
| [Ubuntu Minimal 24.04, 11 December](https://cloud-images.ubuntu.com/minimal/releases/noble/release-20261211/) | [`998917f30f02a11770923b651ee0b8526b54096b375981b4b3d1fbf232e59b60`](https://cloud-images.ubuntu.com/minimal/releases/noble/release-20261211/SHA256SUMS) |
| [Ubuntu Minimal 26.04, 15 December](https://cloud-images.ubuntu.com/minimal/releases/resolute/release-20261215/) | [`6276f470cea9c21de7398fddc0bc4fece670cded8b054792a797e5f80586fd2b`](https://cloud-images.ubuntu.com/minimal/releases/resolute/release-20261215/SHA256SUMS) |

The guest had its own Linux kernel, file system and login. Host directories were never mounted inside it. Only the test instructions entered over a local connection. The guest independently downloaded the project, calculator and packages. The initial host checkout visible in the job log belongs to the machine that starts the guest. Look for **Before installation** in the log to find the guest checks.

The [starting inspection](../../clean-install/ubuntu.sh) tested for 21 commands and five software packages. It also checked that the user's Rust installation folders and project folder were absent. The operating system already supplied Python, the `curl` download program and trusted certificates. Neither guest had a compiler, linker, Git, Rust, Python package installer, notebook server or movie decoder from the checked list. The [package inventory](packages.csv) gives versions before installation and immediately after step 2B. A blank means the corresponding package was absent from that inventory. These two snapshots precede Rust, the Python environment and the browser test tools.

| Guest | Initial package count | Count after step 2B | Newly available C compiler | Linker | Git |
|---|---:|---:|---|---|---|
| Ubuntu 24.04.5 | 284 | 609 | GCC 13.3.0 | GNU ld 2.42 | 2.43.0 |
| Ubuntu 26.04.1 | 311 | 613 | GCC 15.2.0 | GNU ld 2.46 | 2.53.0 |

The operating system package manager installed the packages listed in the [Ubuntu instructions](../../README.md#2b-ubuntu). An automatic confirmation replaced the key press. Both guests used a graphical display in memory for the later Chromium test. Neither run tested installation of the Ubuntu Desktop operating system itself.

## Ubuntu evidence

[Starting conditions](../../clean-install/README.md#what-unprovisioned-means-for-this-test) · [Installations](environments.csv) · [Timings](steps.csv) · [Notebook results](reports.csv) · [Rust calculations](checks.csv) · [Images](views.csv) · [Videos](movies.csv) · [Individual measurements](measurements)

On each Ubuntu system all six notebooks ran from empty outputs using **Run → Run All Cells** and **File → Save Notebook**. All 122 results and 59 numerical comparisons matched. Each saved file passed an additional execution after JupyterLab shutdown. All 30 pictures matched and all 12 videos played for eight seconds with zero reported drops.
