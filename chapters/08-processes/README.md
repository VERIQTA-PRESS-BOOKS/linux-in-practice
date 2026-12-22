# Chapter 8: Linux Processes and Job Management

**Book:** printed page 900 · **Competency checklist:** printed page 2761.

| What you need | Printed pages |
| --- | --- |
| Start the main process lab | 982 |
| Take the Knowledge Check | 1024–1025 |
| Complete Final Practice | 1026 |
| Check your answers | 1027–1028 |
| Start both jobs or restart the exercise | 1029 |
| Compare the shell, job numbers, and PIDs | 1030 |
| Follow the verification commands | 1031 |
| Verify TERM, wait, and cleanup | 1032 |
| Use the Chapter 8 Cheat Sheet | 1033–1034 |
| Compare STOP and CONT results | 1035 |

## Track two jobs you started

Start both sleep jobs on page 1029 and keep that Bash shell open. Use its job list and the process listing to match each job number to its PID, owner, parent shell, and command. Use your own values. If either job expires, follow the restart directions on that page before sending another signal.

## Evidence to save

- Record both jobs and show how the first changes from sleeping to stopped and back while the second stays asleep.
- Show that the second job is still present after you send TERM to the first and collect its status with `wait`.
- Record both wait statuses and check that neither PID appears after cleanup. The worked Bash session reports 143 for each job after TERM.

Compare your setup on page 1030, state changes on page 1035, and cleanup on page 1032. Use the commands on page 1031 one line at a time so you can check each target before sending a signal.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
