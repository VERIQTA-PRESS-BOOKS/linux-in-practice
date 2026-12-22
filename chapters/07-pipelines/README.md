# Chapter 7: Linux Pipes, Redirection, and Command Chaining

**Book:** printed page 768 · **Competency checklist:** printed page 2759.

| What you need | Printed pages |
| --- | --- |
| Create the main practice directory | 778 |
| Create the first API log | 808 |
| Create the application log for the main lab | 836 |
| Build and count a report with `tee` | 848 |
| Take the Knowledge Check | 889–890 |
| Complete Final Practice | 891 |
| Check your answers | 892–893 |
| Create the Final Practice workspace and log | 894 |
| Follow the verification commands | 895 |
| Compare the two pipeline statuses | 896 |
| Use the Chapter 7 Cheat Sheet | 897–898 |
| Verify the report and separated streams | 899 |

## Inspect matching lines before you count

Try this quick drill from the repository root using the [practice log](../../practice-files/logs/service.log).

```bash
grep '^[^ ]* ERROR ' practice-files/logs/service.log
grep '^[^ ]* ERROR ' practice-files/logs/service.log | wc -l
```

The filter finds two records with severity `ERROR`. Read both records before relying on the count.

## Build and verify the full report

Follow page 894 to create `service log.txt` in your scratch workspace. Use the worked commands on page 895 to save matching records with `tee`, keep output separate from diagnostics, and capture the status before running another command. Compare your output with pages 848, 896, and 899.

Both missing-input pipelines print zero. In the book’s Bash example, the default pipeline returns status 0, and the pipeline with `pipefail` returns status 2. Save the diagnostic and status with the count so your notes explain what happened.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
