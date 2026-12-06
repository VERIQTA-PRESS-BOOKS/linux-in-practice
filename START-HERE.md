# Start here

Set up one Ubuntu Server VM before you open Chapter 1. You’ll use the VM’s console to install Ubuntu and type your first commands.

## Download Ubuntu Server

Use Ubuntu Server **24.04 LTS** for the full course. Download the **24.04.5 LTS** installer that matches the processor architecture configured for your VM.

| Your VM uses | Download | What Ubuntu reports with `uname -m` |
|---|---|---|
| 64-bit Intel or AMD | [Ubuntu Server amd64 ISO](https://releases.ubuntu.com/noble/ubuntu-24.04.5-live-server-amd64.iso) | `x86_64` |
| 64-bit ARM, including a VM on Apple silicon | [Ubuntu Server arm64 ISO](https://cdimage.ubuntu.com/ubuntu/releases/noble/release/ubuntu-24.04.5-live-server-arm64.iso) | `aarch64` |

If you intentionally emulate a different processor, match the ISO to the guest architecture selected in your VM app. If a direct download moves, find the installer in the [amd64 release listing](https://releases.ubuntu.com/noble/) or the [ARM64 release listing](https://cdimage.ubuntu.com/ubuntu/releases/noble/release/).

For optional Rocky Linux 9 exercises, choose the Rocky Linux 9 Minimal ISO for [x86_64](https://download.rockylinux.org/pub/rocky/9/isos/x86_64/Rocky-9-latest-x86_64-minimal.iso) or [aarch64](https://download.rockylinux.org/pub/rocky/9/isos/aarch64/Rocky-9-latest-aarch64-minimal.iso).

## Install Ubuntu Server in a new VM

1. **Create the VM.** In your virtualization app, create a Linux guest with 2 virtual CPUs, 4 GiB of RAM, and a new 25 GiB virtual disk. Use a NAT or private network that gives the VM internet access for installing packages. Leave shared host folders and physical disks disconnected. You'll add any separate client needed for a later lab when you reach that chapter.
2. **Boot the installer.** In the VM settings, attach the ISO as the virtual CD/DVD or boot image. Start the VM and open its console window. Select the Ubuntu Server boot option when prompted. Click inside the console if the installer isn't receiving keyboard input.
3. **Choose the installation settings.** Pick your language and keyboard layout. Choose Ubuntu Server and accept the network defaults if the VM received an address. Use guided storage on the new virtual disk. Before confirming, check that the selected disk is the empty virtual disk you created.
4. **Create your account.** Set a hostname such as `linux-lab` and create a regular administrator account named `veriqta`. Choose a password you can enter with the keyboard layout you selected. Select **Install OpenSSH server** for later remote-access exercises. Keep SSH on the private lab network.
5. **Finish and restart.** When the installer finishes, choose to reboot. If asked to remove the installation medium, eject the ISO in your VM app and continue. If you land back in the installer, detach the ISO and start the VM from its virtual disk.

If you need help recognizing an installer screen, open the [Ubuntu Server installation guide](https://ubuntu.com/tutorials/install-ubuntu-server).

## Sign in and check your terminal

After boot, the VM console shows a text login prompt such as `linux-lab login:`. Type your username and press Enter. Type your password at the next prompt. The console hides the password while you type. Press Enter again.

A prompt such as `veriqta@linux-lab:~$` means you are signed in and Bash is ready for a command. Type the lines below one at a time. Press Enter after each line.

```bash
whoami
hostname
pwd
cat /etc/os-release
uname -m
ip -br address
sudo -v
```

- `whoami` and `hostname` should show the account and VM name you chose.
- `pwd` should show your home directory, such as `/home/veriqta`.
- In the release output, look for `VERSION_ID="24.04"`. Compare `uname -m` with the download table above.
- `ip -br address` shows the VM’s interfaces. For internet access, look for a configured address on an interface besides `lo`.
- `sudo -v` checks your administrative access. Enter your own account password if prompted. Expect the prompt to return without an error.

Take a clean snapshot in your VM app if it supports snapshots. Save the VM name and your recovery point in the [lab record](templates/lab-record.md).

## Copy the practice files

Choose one way to get the practice files. If Git is missing, run `sudo apt update` and `sudo apt install git` in the Ubuntu guest. Then clone and enter the repository.

```bash
git clone https://github.com/VERIQTA-PRESS-BOOKS/linux-in-practice.git
cd linux-in-practice
```

If you downloaded the ZIP from GitHub’s **Code** menu, transfer it into the guest and extract it with `unzip`. Install `unzip` with APT if needed. Open a shell in the extracted directory that contains `tools/`.

From the repository root, run:

```bash
bash tools/start-lab.sh
```

The script prints a new scratch directory. Copy the printed path into your lab notes and change into that directory before opening the practice files. Make changes in your workspace so you can return to the original files if needed.

Use an ordinary account. The starter script does not install packages, change services, or ask for administrative privileges. For storage, service, and firewall exercises, use the isolation and recovery steps in the corresponding chapter. Keep a known working access path before changing remote access.

Once you can sign in, run the terminal checks, and open your practice workspace, start [Chapter 1 on printed page 169](chapters/01-foundations/README.md).
