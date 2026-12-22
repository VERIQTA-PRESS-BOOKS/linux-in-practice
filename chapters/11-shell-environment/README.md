# Chapter 11: Linux Environment Variables and Shell Configuration

**Book:** printed page 1331 · **Competency checklist:** printed page 2767.

| What you need | Printed pages |
| --- | --- |
| Create the isolated practice home | 1332–1333 |
| Check startup behavior after editing the practice file | 1440, then 1332 |
| Recover from a broken practice PATH | 1453–1454 |
| Take the Knowledge Check | 1476–1477 |
| Complete Final Practice | 1478 |
| Check your answers | 1479–1480 |
| Create the Final Practice variable and executable | 1481 |
| Compare inherited and clean environments | 1482 |
| Check function precedence and restore PATH | 1483 |
| Use the Chapter 11 Cheat Sheet | 1484–1485 |
| Compare variable scope | 1486 |

## Observe inheritance

In the temporary Bash shell, choose a harmless variable. Compare what a child sees before and after you export it. Try a one-command assignment and confirm that the parent value stays the same.

## Trace a command lookup

Use page 1481 to create the lab executable and page 1482 to check how Bash resolves its name. Final Practice uses the temporary home without editing its startup files. For the separate startup-file lab, check your practice home before editing and follow the cold-start directions on page 1332.

## Evidence to save

- Record what an ordinary child sees and what the clean Bash process sees.
- Show both results from `type -a` when the function and executable share a name. Then remove the function and check the selected path again.
- Restore PATH, remove the test variable, and show the failed name lookup and successful explicit-path run.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
