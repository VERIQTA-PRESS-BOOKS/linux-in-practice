# Chapter 11: Linux Environment Variables and Shell Configuration

**Book:** printed page 1373 · **Competency checklist:** printed page 2647.

| What you need | Printed pages |
| --- | --- |
| Create the isolated practice home | 1373A–1373T |
| Check startup behavior after editing the practice file | 1480, then 1373A |
| Recover from a broken practice PATH | 1493–1494 |
| Take the Knowledge Check | 1515A–1515A2 |
| Complete Final Practice | 1515A3 |
| Check your answers | 1515A4–1515A5 |
| Create the Final Practice variable and executable | 1515A6 |
| Compare inherited and clean environments | 1515A7 |
| Check function precedence and restore PATH | 1515A7T |
| Use the Chapter 11 Cheat Sheet | 1515B–1515B2 |
| Compare variable scope | 1515T |

## Observe inheritance

In the temporary Bash shell, choose a harmless variable. Compare what a child sees before and after you export it. Try a one-command assignment and confirm that the parent value stays the same.

## Trace a command lookup

Use page 1515A6 to create the lab executable and page 1515A7 to check how Bash resolves its name. Final Practice uses the temporary home without editing its startup files. For the separate startup-file lab, check your practice home before editing and follow the cold-start directions on page 1373A.

## Evidence to save

- Record what an ordinary child sees and what the clean Bash process sees.
- Show both results from `type -a` when the function and executable share a name. Then remove the function and check the selected path again.
- Restore PATH, remove the test variable, and show the failed name lookup and successful explicit-path run.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
