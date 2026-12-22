# Chapter 14: Linux Disks, Partitions, Filesystems, and Mounting

**Book:** printed page 1769 · **Competency checklist:** printed page 2653.

| What you need | Printed pages |
| --- | --- |
| Check the tools and create a practice image | 1850 |
| Partition the image and verify the loop mapping | 1851–1851T |
| Format and mount the verified practice partition | 1852 |
| Compare bytes, inodes, and directory sizes | 1853–1853T2 |
| Observe a busy mount and verify the scratch-table remount | 1854–1855T |
| Diagnose the bad UUID and verify detach | 1856–1856T |
| Find any of the 29 original lab topics | 1856T1–1856T2 |
| Complete the assessment and use the Cheat Sheet | 1892A–1892B2 |
| Compare the mounted and unmounted results | 1892T |

## Connect device and mount evidence

Use a disposable Ubuntu VM and the file-backed lab that starts on page 1850. Verify the backing image, loop device, and child partition before formatting. Check the exact mount source again before writing. For the UUID exercise on page 1855, use the scratch table in the lab directory.

## Evidence to save

- Record the backing image, partition, filesystem type, UUID, and exact mount target and options.
- Compare filesystem capacity, allocated file space, and used inode counts before creation and after cleanup.
- Show that the mount-point directory remains after unmounting, then read the same marker after remounting.
- Record the bad-UUID diagnostic for the scratch table and the empty exact-mount and backing-image checks after detach.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
