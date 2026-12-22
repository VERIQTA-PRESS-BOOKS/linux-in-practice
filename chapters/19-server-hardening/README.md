# Chapter 19: Linux Security and Beginner Server Hardening

Start Chapter 19 on printed page **2434**. Use your own disposable Ubuntu VM. Keep a working session or recovery console available while you complete the file permissions exercise.

## Find your place

| What you want to do | Printed page |
| --- | --- |
| Start the broader hardening project | 2512 |
| Review effective SSH settings and the optional firewall exercise | 2516–2521 |
| Take the Knowledge Check and compare answers | 2567–2571 |
| Record the owner and test identity, then confirm baseline access | 2572–2573 |
| Restrict the example file, roll back, and clean up | 2574–2575 |
| Look up commands in the Cheat Sheet | 2576–2577 |
| Compare the owner read and the expected denial | 2578 |
| Check your skills against the competency checklist | 2784 |

## Evidence to save

- Record the file owner and the separate `nobody` identity. At mode `644`, verify and record `Account: nobody` and `Readable`.
- At mode `600`, verify that the owner can still read the file from a separate session and that the second-identity check prints `Account: nobody` and `Unreadable`. A sudo error means the check did not establish access.
- Restore mode `644`, record the second identity’s successful read check, then confirm cleanup of the lab file and its empty directory.

The file permissions exercise works without SSH or firewall changes. If you also do the optional review, record your authorized login path and how to restore the starting policy before applying any change.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
