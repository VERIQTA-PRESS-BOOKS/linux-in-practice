# Chapter 5: Linux Permissions, Ownership, and Access Control

**Book:** printed page 482 · **Competency checklist:** printed page 2755.

| What you need | Printed pages |
| --- | --- |
| Prepare the VM and temporary accounts | 483 |
| Add Alice to the practice group | 570 |
| Find the Final Practice commands | 484 |
| Compare the initial reads and the blocked path | 485 |
| Take the Knowledge Check | 625–626 |
| Complete Final Practice | 627 |
| Check your answers | 628–629 |
| Use the Chapter 5 Cheat Sheet | 630–631 |
| Compare restored access and the new file’s mode | 632 |

## Prove a permission rule

Work in the disposable Ubuntu VM. Complete the setup on page 483 and Lab Step 15 on page 570. Follow page 484 to create `config.txt` and test access as Alice and Bob. The expected denials are part of the exercise. Compare your results with pages 485 and 632.

## Evidence to save

- Record the file owner, group, and mode, then identify which directories each account must traverse.
- Compare Alice’s and Bob’s reads. Show how restoring directory search access lets Alice read again while Bob stays denied and the file remains at mode `640`.
- Record the mode of a fresh file created in the `umask 077` subshell.

## Optional extra practice

After Final Practice, use a private copy of [project/config/app.conf](../../practice-files/project/config/app.conf) to repeat the path and access checks in your practice workspace.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
