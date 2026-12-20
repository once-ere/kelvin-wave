# Test Kelvin waves in a new copy of macOS on an M5 Mac

**Goal.** Install macOS in a window, start with no developer tools in that copy, then install the tools there and run the three editions of all six lessons. Each edition has its own notebook and pictures. There are 18 notebooks to test. Keep your usual Mac account, projects and development tools in place. You need only the M5 Mac.

A **virtual machine** (VM) is a computer created by software. Your physical M5 Mac is the **host**. The second copy of macOS running inside the VM is the **guest**. **UTM** is the Mac application that creates and runs the VM. It uses [Apple’s virtualization software](https://developer.apple.com/documentation/virtualization/virtualize-macos-on-a-mac). The guest uses a **virtual disk**, storage that looks like a disk inside the window and is kept in files on the host.

**Terminal** is the app where you enter commands. A **notebook** is a document with explanations, calculations you can run and pictures. **JupyterLab** is the program that displays these documents in a browser.

| Order | Where to work | What to do |
|---|---|---|
| 1 | Your usual Mac desktop | Follow sections 1 and 2 below. No Terminal commands. |
| 2 | The new desktop inside the window | Follow sections 3 and 4 before installing any tools. |
| 3 | That same new desktop | Choose the [installer and automatic test](AUTOMATIC.md) for source builds or the [manual test](TEST.md) for published copies. |
| 4 | On paper | Use the [blank test record](RECORD.md) throughout. Keep it when you shut down. |

```text
M5 Mac desktop (host)
├── Existing projects and developer tools      Leave these alone
└── UTM window named Kelvin-Test
    └── New macOS desktop (guest)
        ├── Its own menu bar, Finder, browser and Terminal
        └── Its own disk and account named kelvinlab
            └── Install tools and work on the six lessons here
```

**Before starting a source build.** The automatic installer's `--install` option builds C3 with CMake, runs the six Wolfram Language programs and tests the regenerated notebooks in JupyterLab. You need a Wolfram license usable in the guest and must complete activation in that guest when prompted. A license on your physical Mac does not establish guest activation. For the existing publications only, choose `--published` or the manual test. Neither of these alternatives verifies source generation.

**What changes on the host.** UTM, its settings, the macOS download and the VM files use storage. Running the guest uses memory, processor time and the network. Other applications can slow down. Nothing here requires changing your host’s developer tools, login settings, command search path, disk layout or security settings. If even the app or these files are unacceptable, stop here. The procedure does not require the use of another personal Mac.

**What counts as unprovisioned.** To provision a computer is to prepare it for a job. For this [first installation test](../clean-install/README.md#what-unprovisioned-means-for-this-test), the guest must start from an original macOS installation with no previously supplied developer tools, lesson software, saved settings or downloaded packages for the project. A local account, internet access and the ordinary apps supplied with macOS are expected. Record the starting history **and** inspect the guest. Creating another account on the development Mac, hiding tools, or uninstalling them cannot establish that history. Once you install the first tool the guest is provisioned.

**What has been tested.** All 18 notebooks passed a [separate JupyterLab test on Apple silicon](../verification/native-9dce15e/README.md). The [automatic installer rehearsal](../verification/mac-script-122acc8/README.md) also passed all 18 notebooks on Apple silicon. Both machines came with developer tools. The first installation in a new UTM guest on an M5 remains unverified.

## 1. Prepare the host

1. Save your usual work. Check that you have a current backup. Connect power and a reliable, trusted internet connection. Choose a time when the Mac can finish a large download and installation without closing the lid. Print the [record](RECORD.md) or copy its headings onto paper.
2. In the **Apple menu  → About This Mac**, check the chip, memory and macOS version. Use **System Settings → General → [Storage](https://support.apple.com/guide/mac-help/change-storage-settings-mchl3d437fbc/mac)** to check available space. Record the version, omitting the serial number.
3. For this example allow **4 processor cores**, **8 GiB of memory** and **96 GiB of virtual disk space**. A core can carry out a stream of instructions. Memory holds running programs. Disk space keeps files after shutdown. A gibibyte (GiB) is 1,024 mebibytes (MiB). The disk can grow to about 103 decimal gigabytes (GB). My planning allowance is at least **16 GB of host memory and 170 GB free on the host** before starting, to leave room for the download, temporary files and your work. These are suggested allowances for one VM, not measured requirements. If resources are tight, postpone the test. Preserve your projects and backups.
4. Open **Finder → Applications**. If UTM is already there, use it if it offers the options below. Leave existing VMs and the installed app in place. Otherwise follow [UTM’s Mac installation instructions](https://docs.getutm.app/installation/macos/). Open the [official stable release](https://github.com/utmapp/UTM/releases/latest), expand **Assets**, and download **UTM.dmg**. A `.dmg` is a file that opens like a disk. Double-click it in Downloads, drag UTM to Applications, wait, then eject the UTM disk in Finder. Open **Applications → UTM**. Confirm the ordinary downloaded-app prompt only for the copy you just obtained. Record **UTM → About UTM**.
5. The English control names below follow [UTM 5.0.9](https://github.com/utmapp/UTM/releases/tag/v5.0.9-2). If a security warning blocks launch, or the **host** asks to install developer tools, change system security, update macOS or install additional system software, cancel and record the message. Do not disable protections, replace an existing UTM, or authorize changes to get past the warning.

## 2. Create one new VM on the host

1. In UTM click **+** or **Create a New Virtual Machine**. Choose **Virtualize → macOS 12+**. This runs macOS on the Apple processor. The number identifies the menu choice. The actual version comes from the download. If this choice is unavailable, stop. See [UTM’s macOS instructions](https://docs.getutm.app/guest-support/macos/).
2. On **Hardware** set **Memory** to **8192 MiB** and **CPU Cores** to **4**. Leave display output on. Click **Continue**. On a screen offering **Import IPSW**, leave the file blank and continue. An **IPSW** is an Apple system restore image containing the installation software. UTM will request the latest compatible image from Apple. Do not import an existing machine or a backup.
3. Set the new drive’s **Size** to **96 GiB**. Leave any shared directory field empty. On **Summary** name the VM **Kelvin-Test**. If that name is taken, use a unique name such as **Kelvin-Test-2** and use that name throughout. Keep UTM’s local storage location. Never choose a physical disk, a development folder, or a cloud-synchronized folder. Review the settings and click **Save**.
4. Wait for the download to finish. Record the image name or version if shown. In UTM, when the new machine is stopped, hold **Control** and click **only the new name**, then choose **Edit**. Check the table below and save. If installation has already begun, let it finish without interruption. In that case use the guest’s ** → Shut Down** as soon as setup permits, check the settings while stopped, then start it again before opening the guide or installing anything.

| In the new VM’s settings | What to select |
|---|---|
| [Sharing](https://docs.getutm.app/settings-apple/sharing/) | An empty list. No host folder, even read-only. |
| [Virtualization](https://docs.getutm.app/settings-apple/virtualization/) | Clear **Enable Clipboard Sharing** if available. The clipboard is where copied text is held. Skip **Install Guest Tools**. |
| [Network](https://docs.getutm.app/settings-apple/devices/network/) | **Shared Network**. Leave advanced settings alone. Do not select **Bridged** or add rules to forward incoming connections. |
| Drives and devices | Only the new virtual disk and any installation media UTM supplies. Do not attach external disks, phones or other devices. |

**Shared Network allows communication between the guest and host.** It gives the guest internet access without sharing a folder. It does not isolate network services. Leave host services and firewall settings alone. Do not connect the guest to host file servers, sign into development accounts or put private keys in the guest. Keep the notebook service local to the guest.

5. If installation has yet to start, select **Kelvin-Test → ▶ Run**. UTM’s [installation prompt](https://github.com/utmapp/UTM/blob/v5.0.9-2/Platform/macOS/Display/VMDisplayAppleWindowController.swift) warns that installing macOS would erase any system on **this VM’s primary drive**. Confirm only when the selected VM is the one you just created with an empty virtual disk. If asked to select or erase a physical drive, if a recovery utility opens, or if the name is wrong, stop. Neither Disk Utility nor a host restart is part of this procedure.
6. Allow the installation and restarts to finish. Leave UTM open. If UTM reports completion and the VM is stopped, click **▶ Run** again. The welcome screen should appear **inside a UTM window**. Keep it in a window so you can see the boundary.

## 3. Set up the guest as a new Mac

From here on, **click inside Kelvin-Test first**. The Apple menu at the very top of your physical screen belongs to the host. Use the menu bar and icons drawn **inside** the UTM window. If you cannot see the boundary, return to a window before continuing.

1. In [Apple’s Setup Assistant](https://support.apple.com/guide/imac/set-up-your-mac-apd5bdcf1655/mac), choose language, country and keyboard. The guest normally sees a wired network even if the host uses Wi-Fi.
2. Choose **Set Up as New** or the option to transfer nothing. Skip setup from another device, migration, backups and device enrollment. If required to enroll the guest in an organization, stop and record that restriction.
3. For the Apple Account choose **Set Up Later** and confirm **Skip** if offered. Leave iCloud and synchronization off. Read the terms and proceed only if you accept. Screens may appear in a different order.
4. Create the first local account. Use **Kelvin Lab** for the full name and verify that the **account name** is exactly **kelvinlab**. Choose a unique password and keep it private. The first account should be an **administrator**, a user permitted to install software. Check **System Settings → Users & Groups** inside the guest. Skip optional services. Do not import apps, passwords or preferences.
5. In the guest open **Safari**. With sharing off, type the following address once into **guest Safari** and press Return. Open this guide and scroll to section 4. If GitHub asks for login, check the address. These instructions and the projects are public.

```text
https://github.com/once-ere/kelvin-wave/tree/main/ports/m5-mac
```

## 4. Check the guest before installing tools

Use **guest Finder → Go → Utilities → Terminal**. Avoid a keyboard shortcut that could open the host’s Terminal. Keep this window open. Copy each complete command box from guest Safari using its copy button. In guest Terminal choose **Edit → Paste**, press Return if needed, and wait for the **prompt**, the line waiting for another command. Use one box at a time. Stop at an unexpected result.

### Confirm the computer and account

The first box defines a check called `kelvin_guest` in this Terminal window. It reads the computer model, processor type, username and personal folder. It prints a message and returns success only if all four agree. Later commands use `&&`, which runs the next command only if the previous one succeeded. This check helps catch the wrong window. It does not prove the computer’s history.

```bash
kelvin_guest() {
  if [[ "$(uname -sm)" == "Darwin arm64" &&
        "$(/usr/sbin/sysctl -n hw.model)" == VirtualMac* &&
        "$(id -un)" == "kelvinlab" &&
        "$HOME" == "/Users/kelvinlab" ]]; then
    echo "Guest and account match."
  else
    echo "STOP. Check the UTM window, computer model and guest account."
    return 1
  fi
}
kelvin_guest
```

Expect **Guest and account match.** If a later box says `command not found: kelvin_guest`, the check is missing in that window. Return here and repeat this box. Keep every check in place. A future guest model might have a different name. If the check fails, stop and record the four values below without publishing personal details.

```bash
uname -sm
/usr/sbin/sysctl -n hw.model
id -un
echo "$HOME"
sw_vers
```

Expect `Darwin arm64` (macOS on Apple silicon), a model beginning with [`VirtualMac`](https://bugzilla.mozilla.org/show_bug.cgi?id=2037075), `kelvinlab` and `/Users/kelvinlab`. Record the version and build number from `sw_vers`. A build number identifies a particular release of macOS.

### Inspect the starting state once

Apple’s Xcode and Command Line Tools provide software for building programs. A **compiler** translates code into instructions. A **linker** combines compiled instructions and libraries to make a program. The following inspection looks for a selected Apple developer directory, an installation receipt, previously used folders and available tools. A receipt is a record of an installed package. It also checks for the lesson folder and settings left by earlier work.

```bash
kelvin_guest && {
  if xcode-select -p 2>/dev/null; then
    echo "FOUND selected Apple developer tools"
  else
    echo "No selected Apple developer directory"
  fi
  if /usr/sbin/pkgutil --pkg-info com.apple.pkg.CLTools_Executables 2>/dev/null; then
    echo "FOUND Apple tools receipt"
  else
    echo "No Apple tools receipt"
  fi
  for item in /Applications/Xcode.app /Library/Developer/CommandLineTools /opt/homebrew /usr/local/Homebrew "$HOME/.cargo" "$HOME/.rustup" "$HOME/.jupyter" "$HOME/kelvin-wave"
  do
    if test -e "$item"; then echo "FOUND $item"; fi
  done
  for tool in brew rustup rustc cargo python3.13 pip3.13 jupyter jupyter-lab ffmpeg ffprobe posim
  do
    if command -v "$tool"; then echo "FOUND $tool"; fi
  done
  echo "Inspection finished"
}
```

Check **guest Finder → Applications** for Xcode under any other name. Expect the guest confirmation, **No selected Apple developer directory**, **No Apple tools receipt**, then **Inspection finished**, with no **FOUND** lines. A fresh Mac may supply launchers named `git`, `clang` or `python3` that ask to install tools. Leave them unopened until the next part. Record the output and the history of the installation. If something was already supplied, keep the evidence and stop the first installation test. Removing a tool cannot repair the history.

**Next step.** Inside the new guest, choose either [Install and test automatically](AUTOMATIC.md) or [Install and test by hand](TEST.md). Start only one procedure. Both install software. The automatic test will reject a guest that has already started the manual installation. To repeat the first installation later, create a new, empty VM from section 2 with another name. An existing guest remains useful for ordinary lessons.

## Shut down the guest

After the [last test](TEST.md#8-finish-or-resume), keep your paper record and shut down from **inside the guest** using ** → Shut Down**. Wait until UTM shows the VM stopped. Quitting UTM now leaves the VM available for another day. Use **▶ Run** to return to it.

To reclaim space later, check that you have the evidence you want and that you no longer need **anything** in the guest. In UTM check the stopped VM’s exact name, then Control-click it and use **Delete** only if you intend to permanently discard that VM and all its contents. [UTM distinguishes deleting a VM from removing a shortcut](https://docs.getutm.app/basics/actions/). If anything is ambiguous, leave the VM stopped. Leave other VMs, shared application data and existing installations alone.
