# Chapter 10: Linux Package Management and Software Installation

**Book:** printed page 1190 · **Competency checklist:** printed page 2765.

| What you need | Printed pages |
| --- | --- |
| Check the Ubuntu VM and package tools | 1274 |
| Refresh metadata, install, and preview removal | 1275–1279 |
| Use the optional Rocky Linux 9 comparison | 1280–1283 |
| Take the Knowledge Check | 1320–1321 |
| Complete Final Practice | 1322 |
| Check your answers | 1323–1324 |
| Plan the Ubuntu package change | 1325 |
| Verify the installation | 1326 |
| Compare metadata, candidates, and the installation plan | 1327 |
| Use the Chapter 10 Cheat Sheet | 1328–1329 |
| Compare the executable, ownership, and removal preview | 1330 |

## Compare installed and available versions

On Ubuntu, `apt-cache policy bash` shows the installed and candidate versions. Record the candidate’s repository. This query leaves installed packages alone.

## Plan and verify the lab installation

Start with a clean disposable Ubuntu VM and check that `tree` is absent. Follow page 1325 to refresh metadata and simulate the installation. Review the install, upgrade, and removal counts, then compare them with the real transaction before confirming.

Save these results with your lab notes:

- The distribution, architecture, installed Bash version, and repository candidate.
- The installation preview and the confirmed package version.
- The path to `tree`, the package that owns it, and the output showing your practice file.
- The removal preview after installation. Check that it proposes removing only `tree` before restoring the clean VM snapshot.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
