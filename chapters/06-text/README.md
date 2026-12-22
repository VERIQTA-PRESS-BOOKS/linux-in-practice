# Chapter 6: Viewing, Editing, and Searching Text in Linux

**Book:** printed page 633 · **Competency checklist:** printed page 2757.

| What you need | Printed pages |
| --- | --- |
| Create the main practice directory and its first log | 640–641 |
| Create the main lab’s API log | 723–724 |
| Take the Knowledge Check | 756–757 |
| Complete Final Practice | 758 |
| Check your answers | 759–760 |
| Create your Final Practice files | 761 |
| Find the verification commands | 762 |
| Compare the severity tally and configuration edit | 763 |
| Review the edit workflow | 764 |
| Use the Chapter 6 Cheat Sheet | 765–766 |
| Check the matches, surrounding records, and source | 767 |

## Inspect matching lines

Use the [practice log](../../practice-files/logs/service.log) to try the search on its own. Run these commands from the repository root.

```bash
grep -n '^[^ ]* ERROR ' practice-files/logs/service.log
grep -c '^[^ ]* ERROR ' practice-files/logs/service.log
grep -n -C 1 '^[^ ]* ERROR ' practice-files/logs/service.log
```

Lines 2 and 4 have severity `ERROR`. In the context display, a colon marks a matched line and a hyphen marks a neighbor. The `INFO` entry containing “no error occurred” does not count.

## Complete the full exercise

Use the setup on page 761 to create the log, configuration, and copies in your Final Practice directory. Follow page 762 to check the matches, tally the severities, compare your one-line configuration edit, and verify that the original log stayed unchanged.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
