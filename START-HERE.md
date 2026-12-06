# Start here

Use an authorized, disposable Ubuntu Server **24.04 LTS** guest with a recovery console for the full course. The book's representative walkthrough used **24.04.5 LTS on ARM64**. Use the installer for your guest architecture. Intel and AMD 64-bit guests use **amd64**, and Apple silicon or another ARM64 guest uses **arm64**. If you deliberately emulate a different architecture, match the image to the guest configuration.

- [Ubuntu Server 24.04.5 LTS amd64 installer](https://releases.ubuntu.com/noble/ubuntu-24.04.5-live-server-amd64.iso)
- [Ubuntu Server 24.04.5 LTS arm64 installer](https://cdimage.ubuntu.com/releases/noble/release/ubuntu-24.04.5-live-server-arm64.iso)
- [Ubuntu 24.04 LTS amd64 release listing](https://releases.ubuntu.com/noble/)
- [Ubuntu 24.04 LTS ARM64 release listing](https://cdimage.ubuntu.com/releases/noble/release/)

Rocky Linux 9 is a comparison route. Selected DNF/RPM and NGINX exercises were verified on Rocky Linux 9.9 ARM64. Follow Ubuntu Server for the full course. For that route, choose the correct Rocky Linux 9 Minimal installer: [x86_64](https://download.rockylinux.org/pub/rocky/9/isos/x86_64/Rocky-9-latest-x86_64-minimal.iso) or [aarch64](https://download.rockylinux.org/pub/rocky/9/isos/aarch64/Rocky-9-latest-aarch64-minimal.iso).

## Install Ubuntu Server in a new VM

1. Choose a hypervisor that supports your guest architecture. Create a disposable Linux VM with 2 virtual CPUs, 4 GiB of RAM, a 25 GiB virtual system disk, a private or NAT network, and a working console. Attach the matching Ubuntu Server ISO. Keep host folders and physical disks disconnected.
2. Boot from the ISO. Choose the language and keyboard. Keep the default network setup if it receives an address. If the installer offers an update, continue with the supplied installer for the matching lab baseline. Select Ubuntu Server and use guided storage on the VM's empty virtual disk. Verify its size before accepting the write.
3. Create an ordinary administrator named `veriqta` and a lab hostname such as `linux-lab`. Select **Install OpenSSH server** for the later remote administration labs. Keep SSH off public interfaces. Finish, reboot, and detach the installer ISO when prompted.
4. Sign in at the VM console. Run the checks below. Compare the reported release and guest architecture to your selected image. Verify administrative access before taking a clean snapshot.

```bash
cat /etc/os-release
uname -m
whoami
hostname
ip -br address
sudo -v
```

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

The script prints a new scratch directory. Copy the printed path into your lab notes and change into that directory before following fixture-based examples. The workspace is yours to modify. Keep the repository and the supplied fixtures as your clean reference.

Use an ordinary account. The starter script does not install packages, change services, or ask for administrative privileges. For storage, service, and firewall exercises, use the isolation and recovery steps in the corresponding chapter. Keep a known working access path before changing remote access.

Proceed to the [chapter index](README.md#find-your-chapter) and use the [lab record](templates/lab-record.md) throughout the book.
