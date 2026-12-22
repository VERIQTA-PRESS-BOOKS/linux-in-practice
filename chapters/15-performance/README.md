# Chapter 15: Linux CPU, Memory, Swap, and Performance Fundamentals

Start Chapter 15 on printed page **1898**. The main resource investigation begins on **1987**. Use a disposable Ubuntu VM and keep one Bash terminal open for Final Practice.

## Find your place in the book

| What you want to do | Printed page |
| --- | --- |
| Take the Knowledge Check | 2028–2029 |
| Read the Final Practice task | 2030 |
| Check your answers | 2031–2032 |
| Save a baseline and identify the timed CPU worker | 2033–2034 |
| Stop the worker and compare all three phases | 2035–2036 |
| Identify the backing disk and sample its activity, if sysstat is available | 2037 |
| Look up commands in the Cheat Sheet | 2038–2039 |
| Check the worker PID and exit status against the worked terminal | 2040 |
| Check your skills against the competency checklist | 2775 |

## Evidence to save

- Save the baseline, active, and recovery files with timestamps and the logical CPU count. For each phase, compare the later one-second rows from `vmstat` using the same fields.
- Record the worker PID and its parent PID while the load is active. After waiting for the job, record its exit status and check that the exact worker PID has disappeared. In this lab, `143` is the early TERM result and `124` is the time-limit result.
- Explain what changed across the three phases. Compare user CPU, system CPU, idle time, available memory, and swap traffic. Note what additional evidence would lead you to investigate a different resource.

One busy worker can leave most of a multi-CPU VM idle. Use the worker’s process row alongside the VM-wide interval readings. If you suspect sustained pressure, collect a longer series of comparable samples.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
