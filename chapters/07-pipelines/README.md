# Chapter 7: Linux Pipes, Redirection, and Command Chaining

**Book:** printed page 860 · **Competency checklist:** printed page 2639.

| What you need | Printed pages |
| --- | --- |
| Create the main practice directory | 870 |
| Create the first API log | 900 |
| Create the application log for the main lab | 928 |
| Build and count a report with `tee` | 939T |
| Take the Knowledge Check | 979A–979A2 |
| Complete Final Practice | 979A3 |
| Check your answers | 979A4–979A5 |
| Create the Final Practice workspace and log | 979A6 |
| Follow the verification commands | 979A7 |
| Compare the two pipeline statuses | 979A7T |
| Use the Chapter 7 Cheat Sheet | 979B–979B2 |
| Verify the report and separated streams | 979T |

## Inspect matching lines before you count

Try this quick drill from the repository root using the [practice log](../../practice-files/logs/service.log).

```bash
grep '^[^ ]* ERROR ' practice-files/logs/service.log
grep '^[^ ]* ERROR ' practice-files/logs/service.log | wc -l
```

The filter finds two records with severity `ERROR`. Read both records before relying on the count.

## Build and verify the full report

Follow page 979A6 to create `service log.txt` in your scratch workspace. Use the worked commands on page 979A7 to save matching records with `tee`, keep output separate from diagnostics, and capture the status before running another command. Compare your output with pages 939T, 979A7T, and 979T.

Both missing-input pipelines print zero. In the book’s Bash example, the default pipeline returns status 0, and the pipeline with `pipefail` returns status 2. Save the diagnostic and status with the count so your notes explain what happened.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
