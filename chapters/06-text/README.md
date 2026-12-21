# Chapter 6: Viewing, Editing, and Searching Text in Linux

**Book:** printed page 738 · **Competency checklist:** printed page 2637.

| What you need | Printed pages |
| --- | --- |
| Create the main practice directory and its first log | 745–746 |
| Create the main lab’s API log | 827–828 |
| Take the Knowledge Check | 859A–859A2 |
| Complete Final Practice | 859A3 |
| Check your answers | 859A4–859A5 |
| Create your Final Practice files | 859A6 |
| Find the verification commands | 859A7 |
| Compare the severity tally and configuration edit | 859A7T |
| Review the edit workflow | 859A7D |
| Use the Chapter 6 Cheat Sheet | 859B–859B2 |
| Check the matches, surrounding records, and source | 859T |

## Inspect matching lines

Use the [practice log](../../practice-files/logs/service.log) to try the search on its own. Run these commands from the repository root.

```bash
grep -n '^[^ ]* ERROR ' practice-files/logs/service.log
grep -c '^[^ ]* ERROR ' practice-files/logs/service.log
grep -n -C 1 '^[^ ]* ERROR ' practice-files/logs/service.log
```

Lines 2 and 4 have severity `ERROR`. In the context display, a colon marks a matched line and a hyphen marks a neighbor. The `INFO` entry containing “no error occurred” does not count.

## Complete the full exercise

Use the setup on page 859A6 to create the log, configuration, and copies in your Final Practice directory. Follow page 859A7 to check the matches, tally the severities, compare your one-line configuration edit, and verify that the original log stayed unchanged.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
