# Chapter 14: Linux Disks, Partitions, Filesystems, and Mounting

**Book:** printed page 1768 · **Competency checklist:** printed page 2773.

| What you need | Printed pages |
| --- | --- |
| Check the tools and create a practice image | 1849 |
| Partition the image and verify the loop mapping | 1850–1851 |
| Format and mount the verified practice partition | 1852 |
| Compare bytes, inodes, and directory sizes | 1853–1855 |
| Observe a busy mount and verify the scratch-table remount | 1856–1858 |
| Diagnose the bad UUID and verify detach | 1857, 1859, 1892 |
| Find the 29 storage lab topics | 1860–1861 |
| Complete the assessment | 1889–1894 |
| Use the Chapter 14 Cheat Sheet | 1895–1896 |
| Compare the mounted and unmounted results | 1897 |

## Connect device and mount evidence

Use a disposable Ubuntu VM and the file-backed lab that starts on page 1849. Verify the backing image, loop device, and child partition before formatting. Check the exact mount source again before writing. For the UUID exercise on page 1857, use the scratch table in the lab directory.

## Evidence to save

- Record the backing image, partition, filesystem type, UUID, and exact mount target and options.
- Compare filesystem capacity, allocated file space, and used inode counts before creation and after cleanup.
- Show that the mount-point directory remains after unmounting, then read the same marker after remounting.
- Record the bad-UUID diagnostic for the scratch table and the empty exact-mount and backing-image checks after detach.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
