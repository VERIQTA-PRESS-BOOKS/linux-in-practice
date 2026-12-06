# Chapter 7: Linux Pipes, Redirection, and Command Chaining

**Book:** printed page 860 · **Competency checklist:** printed page 2639.

**In the book** · Review starts on printed page **979A** and the Cheat Sheet starts on **979B**. Use the links in the review section to open Final Practice or Answers.

## Separate a result from an error

Run the chapter’s search and count practice on logs/service.log. Match the severity field after the timestamp. Inspect the matching lines before adding `wc -l`.

```bash
grep '^[^ ]* ERROR ' logs/service.log
grep '^[^ ]* ERROR ' logs/service.log | wc -l
```

Repeat the diagnosis with a missing path in your scratch workspace.

**Companion resource:** [logs/service.log](../../fixtures/logs/service.log).

## Evidence to save

- **Build a pipeline in stages:** Save a small sample of the intermediate result and the final result.

- **Separate data and diagnostics:** Show evidence of a failed input separately from standard output.

- **Explain the exit status:** Record the status immediately and interpret it for the command used.

## Worked check

Your notes explain the matched result separately from the diagnostic and status for the missing input.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
