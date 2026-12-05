# Start here

Use an authorized, disposable Ubuntu Server **24.04 LTS** guest with a recovery console for the full course. The book's representative walkthrough used **24.04.4 LTS on ARM64**. Use the installer for your guest architecture. Intel and AMD 64-bit guests use **amd64**, and Apple silicon or another ARM64 guest uses **arm64**. If you deliberately emulate a different architecture, match the image to the guest configuration.

- [Ubuntu Server 24.04.4 LTS amd64 installer](https://releases.ubuntu.com/noble/ubuntu-24.04.4-live-server-amd64.iso)
- [Ubuntu Server 24.04.4 LTS arm64 installer](https://cdimage.ubuntu.com/releases/noble/release/ubuntu-24.04.4-live-server-arm64.iso)
- [Ubuntu 24.04 LTS amd64 release listing](https://releases.ubuntu.com/noble/)
- [Ubuntu 24.04 LTS ARM64 release listing](https://cdimage.ubuntu.com/releases/noble/release/)

Rocky Linux 9 is a comparison route. It was outside the prior Ubuntu walkthrough. For that route, choose the correct Rocky Linux 9 Minimal installer: [x86_64](https://download.rockylinux.org/pub/rocky/9/isos/x86_64/Rocky-9-latest-x86_64-minimal.iso) or [aarch64](https://download.rockylinux.org/pub/rocky/9/isos/aarch64/Rocky-9-latest-aarch64-minimal.iso).

## Copy the practice files

Download the repository ZIP from GitHub’s **Code** menu or clone the repository into your guest. Open a shell in the repository root, then run:

```bash
bash tools/start-lab.sh
```

The script prints a new scratch directory. Copy the printed path into your lab notes and change into that directory before following fixture-based examples. The workspace is yours to modify. Keep the repository and the supplied fixtures as your clean reference.

Use an ordinary account. The starter script does not install packages, change services, or ask for administrative privileges. For storage, service, and firewall exercises, use the isolation and recovery steps in the corresponding chapter. Keep a known working access path before changing remote access.

Proceed to the [chapter index](README.md#find-your-chapter) and use the [lab record](templates/lab-record.md) throughout the book.
