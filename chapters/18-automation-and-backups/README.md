# Chapter 18: Linux Automation, Cron, Archives, and Backups

Start Chapter 18 on printed page **2297**. Build the full backup project starting on **2351**. Use a disposable Ubuntu VM for Final Practice and keep your source, archives, logs, and restore directories separate.

## Find your place

| What you want to do | Printed page |
| --- | --- |
| Build and test the complete backup script | 2362–2369 |
| Take the Knowledge Check | 2421–2422 |
| Read the Final Practice task and compare answers | 2423–2425 |
| Download the practice files and create the lab script | 2426 |
| Restore the manual archive and test a missing source | 2427–2428 |
| Run cron, restore the new archive, and verify crontab cleanup | 2429–2430 |
| Look up commands in the Cheat Sheet | 2431–2432 |
| Compare the worked manual restore | 2433 |
| Check your skills against the competency checklist | 2782 |

## Practice files

Open each file, choose **Raw**, and save the plain text under its original name in the private `backup-source` folder created on page **2426**.

- [notes.txt](../../practice-files/backup-source/notes.txt)
- [settings.txt](../../practice-files/backup-source/settings.txt)

## Evidence to save

- Save the archive listings and the results of the manual and scheduled restore comparisons. Both comparisons should be silent and return `0`.
- Record the intentional missing-source status and the separate check that confirms no finished archive exists.
- Save the temporary cron line and the log timestamp for a fresh archive. After verifying the scheduled restore, remove only the lab entry and compare your before and after crontabs.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
