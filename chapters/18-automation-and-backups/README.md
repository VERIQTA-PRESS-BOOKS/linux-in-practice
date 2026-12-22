# Chapter 18: Linux Automation, Cron, Archives, and Backups

Start Chapter 18 on printed page **2252**. Build the full backup project starting on **2305**. Use a disposable Ubuntu VM for Final Practice and keep your source, archives, logs, and restore directories separate.

## Find your place

| What you want to do | Printed page |
| --- | --- |
| Build and test the complete backup script | 2316–2323 |
| Take the Knowledge Check | 2374A–2374A2 |
| Read the Final Practice task and compare answers | 2374A3–2374A5 |
| Download the practice files and create the lab script | 2374A6 |
| Restore the manual archive and test a missing source | 2374A7–2374A7T |
| Run cron, restore the new archive, and verify crontab cleanup | 2374A8–2374A8T |
| Look up commands in the Cheat Sheet | 2374B–2374B2 |
| Compare the worked manual restore | 2374T |
| Check your skills against the competency checklist | 2662 |

## Practice files

Open each file, choose **Raw**, and save the plain text under its original name in the private `backup-source` folder created on page **2374A6**.

- [notes.txt](../../practice-files/backup-source/notes.txt)
- [settings.txt](../../practice-files/backup-source/settings.txt)

## Evidence to save

- Save the archive listings and the results of the manual and scheduled restore comparisons. Both comparisons should be silent and return `0`.
- Record the intentional missing-source status and the separate check that confirms no finished archive exists.
- Save the temporary cron line and the log timestamp for a fresh archive. After verifying the scheduled restore, remove only the lab entry and compare your before and after crontabs.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
