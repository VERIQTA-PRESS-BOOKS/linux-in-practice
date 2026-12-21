# Start here

Set up one Ubuntu Server virtual machine (VM) before you open Chapter 1. Your **host** is the computer you already use. Your **guest** is the Ubuntu system you create inside it. The **VM console** is the window in your VM app that shows the guest’s screen.

![Choose a local VM, an AWS cloud VM, or an existing lab VM. Use the setup links below.](assets/start-here/choose-your-setup.svg)

1. For a local VM, [download Ubuntu Server](#download-ubuntu-server) and choose your setup for [Windows](#windows-with-virtualbox), [macOS](#macos-with-utm), or [Linux](#linux-desktop-with-virtual-machine-manager). If you prefer a cloud VM, follow the [AWS EC2 setup guide](AWS-LAB.md). If someone already gave you a lab VM, [start there](#already-have-a-lab-server).
2. If you created a local VM, [install Ubuntu](#install-ubuntu-server-in-a-new-vm). Once your local or cloud machine is ready, [sign in and check your terminal](#sign-in-and-check-your-terminal), then [copy your practice files](#copy-the-practice-files).

## Download Ubuntu Server

Use Ubuntu Server **24.04 LTS** for the full course. Download the **24.04.5 LTS** installer that matches the processor architecture configured for your VM.

| Your VM uses | Download | What Ubuntu reports with `uname -m` |
|---|---|---|
| 64-bit Intel or AMD | [Ubuntu Server amd64 ISO](https://releases.ubuntu.com/noble/ubuntu-24.04.5-live-server-amd64.iso) | `x86_64` |
| 64-bit ARM, including a VM on Apple silicon | [Ubuntu Server arm64 ISO](https://cdimage.ubuntu.com/ubuntu/releases/noble/release/ubuntu-24.04.5-live-server-arm64.iso) | `aarch64` |

If you intentionally emulate a different processor, match the ISO to the guest architecture selected in your VM app. If a direct download moves, find the installer in the [amd64 release listing](https://releases.ubuntu.com/noble/) or the [ARM64 release listing](https://cdimage.ubuntu.com/ubuntu/releases/noble/release/).

For optional Rocky Linux 9 exercises, choose the Rocky Linux 9 Minimal ISO for [x86_64](https://download.rockylinux.org/pub/rocky/9/isos/x86_64/Rocky-9-latest-x86_64-minimal.iso) or [aarch64](https://download.rockylinux.org/pub/rocky/9/isos/aarch64/Rocky-9-latest-aarch64-minimal.iso).

## Create your virtual machine

Use 2 virtual CPUs, 4 GiB of memory, and a new 25 GiB virtual disk as starting values. Keep host folders and physical disks disconnected. Use NAT or a private network with internet access so the guest can download packages. Later, when a lab needs two machines, give the client and server a private network on which they can reach each other.

### Windows with VirtualBox

1. On Windows, open **Settings → System → About**. Under **System type**, look for an x64 or ARM-based processor. Choose the matching Ubuntu ISO above. If you have Windows on ARM, check [Oracle’s host support and limitations](https://docs.oracle.com/en/virtualization/virtualbox/7.2/user/installation.html) before installing. You can use an existing lab VM if this route is unavailable.
2. On [VirtualBox Downloads](https://www.virtualbox.org/wiki/Downloads), look under **platform packages** and choose **Windows hosts** for an Intel or AMD PC. Download and open the Windows `.exe` installer. You only need the platform package for these steps. On Windows on ARM, choose the Windows ARM64 package only if Oracle lists support for your configuration. After installation, open **VirtualBox Manager**.
3. Select **New**, name the VM `linux-lab`, and select the Ubuntu ISO under **ISO Image**. Choose Linux and the Ubuntu guest type if the app asks. Choose manual installation by clearing **Install OS Using Unattended Installation**, or by selecting **Skip Unattended Installation** if that is the option you see.
4. Set the VM’s memory and CPUs. In the disk step, create a new virtual disk. Under **Settings → Network**, keep the first adapter attached to **NAT** for setup.
5. Select the VM and choose **Start**. Type the rest of the commands in the Ubuntu console that opens. Continue at [Install Ubuntu Server](#install-ubuntu-server-in-a-new-vm).

[VirtualBox VM creation guide](https://docs.oracle.com/en/virtualization/virtualbox/7.2/user/create-vm.html)

### macOS with UTM

1. Open **Apple menu → About This Mac**. An Apple chip uses the **arm64** ISO. An Intel processor uses **amd64**.
2. Download [UTM for macOS](https://mac.getutm.app/). If you download the disk image, open it and drag UTM to **Applications**. Open UTM.
3. Choose **Create a New Virtual Machine → Virtualize → Linux**. Browse to the matching Ubuntu Server ISO when asked for a boot image.
4. Set the memory, CPUs, and storage. Skip folder sharing, name the VM `linux-lab`, save it, and press **Run**. Continue at [Install Ubuntu Server](#install-ubuntu-server-in-a-new-vm). After installation, use the VM’s drive controls to eject the ISO if the VM boots back into the installer.

[UTM’s Ubuntu VM guide](https://docs.getutm.app/guides/ubuntu/)

### Linux desktop with Virtual Machine Manager

These host commands are for **Ubuntu or Debian**. Open a terminal on your Linux desktop. For another distribution, follow its KVM and libvirt setup instructions, then use the same VM creation steps.

```bash
sudo apt update
sudo apt install qemu-system libvirt-daemon-system virt-manager
sudo usermod -aG libvirt "$USER"
```

1. Sign out of your desktop session and sign back in so the new group membership takes effect. Open **Virtual Machine Manager** from your application menu.
2. Choose **File → New Virtual Machine**, select **Local install media**, and browse to the ISO that matches your host architecture. Use `uname -m` on the host if you need to check it.
3. Set the VM’s memory and CPUs. Enable storage and create a new virtual disk. Name the VM `linux-lab` and choose the default NAT virtual network.
4. Finish creating the VM. Open its console and continue at [Install Ubuntu Server](#install-ubuntu-server-in-a-new-vm).

[Ubuntu’s libvirt setup guide](https://ubuntu.com/server/docs/how-to/virtualisation/libvirt/)

### Already have a lab server

If an instructor or lab provider gave you an Ubuntu VM, open its console and sign in with the regular account they supplied. If they gave you SSH access, follow their connection instructions and verify the server fingerprint through their trusted console or documentation before accepting it. Run the [terminal checks](#sign-in-and-check-your-terminal) to confirm you have Ubuntu 24.04 LTS and administrative access inside the lab. Use a disposable lab machine for exercises that change services, disks, or firewall rules.

## Install Ubuntu Server in a new VM

![On a local VM, type Linux commands in the Ubuntu guest console inside your VM app.](assets/start-here/find-the-ubuntu-console.svg)

1. Open the VM console. Select the Ubuntu Server boot option when prompted. Click inside the console if the installer isn't receiving keyboard input.
2. Pick your language and keyboard layout. Use the arrow keys and Enter to move through the menus.
3. **Choose the installation settings.** Choose Ubuntu Server and accept the network defaults if the VM received an address. Use guided storage on the new virtual disk. Before confirming, check that the selected disk is the empty virtual disk you created.
4. **Create your account.** Set a hostname such as `linux-lab` and create a regular administrator account named `veriqta`. Choose a password you can enter with the keyboard layout you selected. Select **Install OpenSSH server** for later remote-access exercises. Keep SSH on the private lab network.
5. **Finish and restart.** When the installer finishes, choose to reboot. If asked to remove the installation medium, eject the ISO in your VM app and continue. If you land back in the installer, detach the ISO and start the VM from its virtual disk.

If you need help recognizing an installer screen, open the [Ubuntu Server installation guide](https://ubuntu.com/tutorials/install-ubuntu-server).

## Sign in and check your terminal

After boot, the VM console shows a text login prompt such as `linux-lab login:`. Type your username and press Enter. Type your password at the next prompt. The console hides the password while you type. Press Enter again.

![Enter your username and password at login. Once the shell prompt appears, type the command after it.](assets/start-here/login-and-prompt.svg)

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

## If you get stuck

| What you see | What to check |
|---|---|
| The VM says there is no bootable device | Confirm that the ISO is attached to the VM and matches its architecture. Start from the virtual CD/DVD for installation. |
| The installer opens again after restart | Eject the ISO and boot from the virtual disk. |
| The console rejects your password | Confirm you entered the username you created. Check Caps Lock and the keyboard layout. |
| Ubuntu has no usable network address | Check that the VM network adapter is connected and set to NAT or the network assigned by your lab provider. |
| The command runs in PowerShell or the Mac terminal | Switch to the Ubuntu VM console or to your verified SSH session. Run `cat /etc/os-release` there. |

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

The script prints the full path of a fresh practice workspace. Copy that path into your lab notes. To create a workspace and enter it in one step, use this instead:

```bash
lab_dir=$(bash tools/start-lab.sh) && cd -- "$lab_dir" && pwd
```

Use the copy in your workspace when an exercise asks you to change a file. The [practice file index](PRACTICE-FILES.md) shows which chapters use each file.

Use an ordinary account. The starter script does not install packages, change services, or ask for administrative privileges. For storage, service, and firewall exercises, use the isolation and recovery steps in the corresponding chapter. Keep a known working access path before changing remote access.

Once you can sign in, run the terminal checks, and open your practice workspace, start [Chapter 1 on printed page 169](chapters/01-foundations/README.md).
