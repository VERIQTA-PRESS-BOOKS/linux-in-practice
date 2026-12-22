# Chapter 10: Linux Package Management and Software Installation

**Book:** printed page 1245 · **Competency checklist:** printed page 2645.

| What you need | Printed pages |
| --- | --- |
| Check the Ubuntu VM and package tools | 1328A |
| Refresh metadata, install, and preview removal | 1329–1333 |
| Use the optional Rocky Linux 9 comparison | 1334–1337 |
| Take the Knowledge Check | 1372A–1372A2 |
| Complete Final Practice | 1372A3 |
| Check your answers | 1372A4–1372A5 |
| Plan the Ubuntu package change | 1372A6 |
| Verify the installation | 1372A7 |
| Compare metadata, candidates, and the installation plan | 1372A7T |
| Use the Chapter 10 Cheat Sheet | 1372B–1372B2 |
| Compare the executable, ownership, and removal preview | 1372T |

## Compare installed and available versions

On Ubuntu, `apt-cache policy bash` shows the installed and candidate versions. Record the candidate’s repository. This query leaves installed packages alone.

## Plan and verify the lab installation

Start with a clean disposable Ubuntu VM and check that `tree` is absent. Follow page 1372A6 to refresh metadata and simulate the installation. Review the install, upgrade, and removal counts, then compare them with the real transaction before confirming.

Save these results with your lab notes:

- The distribution, architecture, installed Bash version, and repository candidate.
- The installation preview and the confirmed package version.
- The path to `tree`, the package that owns it, and the output showing your practice file.
- The removal preview after installation. Check that it proposes removing only `tree` before restoring the clean VM snapshot.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
