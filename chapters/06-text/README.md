# Chapter 6: Viewing, Editing, and Searching Text in Linux

**Book:** printed page 738 · **Competency checklist:** printed page 2637.

**In the book** · Review starts on printed page **859A** and the Cheat Sheet starts on **859B**. Use the links in the review section to open Final Practice or Answers.

## Inspect matching lines

Use logs/service.log for the chapter’s text drills. Each line starts with a timestamp. Match `ERROR` in the severity field and read the surrounding lines.

```bash
grep -n '^[^ ]* ERROR ' logs/service.log
grep -c '^[^ ]* ERROR ' logs/service.log
```

**Companion resource:** [logs/service.log](../../fixtures/logs/service.log).

## Evidence to save

- **Inspect a source file:** Use a known lab text file and record its name and purpose.

- **Find and interpret matching lines:** Record line numbers or context for a match before reporting a count.

- **Verify a text transformation:** Distinguish displayed output from a change to the source file.

## Worked check

Lines 2 and 4 have severity `ERROR`. The `INFO` message containing “no error occurred” is excluded.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
