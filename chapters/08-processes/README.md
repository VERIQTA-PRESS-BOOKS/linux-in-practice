# Chapter 8: Linux Processes and Job Management

**Book:** printed page 980 · **Competency checklist:** printed page 2641.

| What you need | Printed pages |
| --- | --- |
| Start the main process lab | 1062 |
| Take the Knowledge Check | 1103A–1103A2 |
| Complete Final Practice | 1103A3 |
| Check your answers | 1103A4–1103A5 |
| Start both jobs or restart the exercise | 1103A6 |
| Compare the shell, job numbers, and PIDs | 1103A6T |
| Follow the verification commands | 1103A7 |
| Verify TERM, wait, and cleanup | 1103A7T |
| Use the Chapter 8 Cheat Sheet | 1103B–1103B2 |
| Compare STOP and CONT results | 1103T |

## Track two jobs you started

Start both sleep jobs on page 1103A6 and keep that Bash shell open. Use its job list and the process listing to match each job number to its PID, owner, parent shell, and command. Use your own values. If either job expires, follow the restart directions on that page before sending another signal.

## Evidence to save

- Record both jobs and show how the first changes from sleeping to stopped and back while the second stays asleep.
- Show that the second job is still present after you send TERM to the first and collect its status with `wait`.
- Record both wait statuses and check that neither PID appears after cleanup. The worked Bash session reports 143 for each job after TERM.

Compare your setup on page 1103A6T, state changes on page 1103T, and cleanup on page 1103A7T. Use the commands on page 1103A7 one line at a time so you can check each target before sending a signal.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
