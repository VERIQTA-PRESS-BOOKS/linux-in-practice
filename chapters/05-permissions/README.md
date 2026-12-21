# Chapter 5: Linux Permissions, Ownership, and Access Control

**Book:** printed page 599 · **Competency checklist:** printed page 2635.

| What you need | Printed pages |
| --- | --- |
| Prepare the VM and temporary accounts | 599A |
| Add Alice to the practice group | 683 |
| Find the Final Practice commands | 599B |
| Compare the initial reads and the blocked path | 599T |
| Take the Knowledge Check | 737A–737A2 |
| Complete Final Practice | 737A3 |
| Check your answers | 737A4–737A5 |
| Use the Chapter 5 Cheat Sheet | 737B–737B2 |
| Compare restored access and the new file’s mode | 737T |

## Prove a permission rule

Work in the disposable Ubuntu VM. Complete the setup on page 599A and Lab Step 15 on page 683. Follow page 599B to create `config.txt` and test access as Alice and Bob. The expected denials are part of the exercise. Compare your results with pages 599T and 737T.

## Evidence to save

- Record the file owner, group, and mode, then identify which directories each account must traverse.
- Compare Alice’s and Bob’s reads. Show how restoring directory search access lets Alice read again while Bob stays denied and the file remains at mode `640`.
- Record the mode of a fresh file created in the `umask 077` subshell.

## Optional extra practice

After Final Practice, use a private copy of [project/config/app.conf](../../practice-files/project/config/app.conf) to repeat the path and access checks in your practice workspace.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
