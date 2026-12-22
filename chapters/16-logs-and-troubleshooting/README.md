# Chapter 16: Linux Logs, Monitoring, and Troubleshooting

Chapter 16 starts on printed page **2041**. Begin the full log lab on **2091**. Use a disposable Ubuntu VM with systemd for Final Practice.

## Find your place

| What you want to do | Printed page |
| --- | --- |
| Follow a practice log in two terminals | 2119–2121 |
| Take the Knowledge Check | 2153–2154 |
| Read the Final Practice task | 2155 |
| Compare your answers | 2156–2157 |
| Set up the disposable unit and record the intentional failure | 2158 |
| Compare grep matches and context | 2159 |
| Repeat the unit check and verify recovery | 2160 |
| Look up commands in the Cheat Sheet | 2162–2163 |
| Compare failure and recovery in the worked terminal | 2164 |
| Check your skills against the competency checklist | 2777 |

## Practice file

[Open service.log](../../practice-files/logs/service.log). Open **Raw** on GitHub and save the plain text as `service.log`. Read the ERROR matches and the surrounding INFO and WARN events in order.

## Evidence to save

- Record the host, time zone, boot, unit, and time window for the service exercise.
- Save the two ERROR matches and the lines that give them context from the practice log.
- Capture the service check’s exit status before and after creating the marker. In this exercise, the file check returns `1` when the marker is absent and `0` when it is present.
- Save the matching journal lines for failure and recovery. If the timestamps match, compare the order of the events and the two invocation IDs shown by the service runs. Remove identifying details before sharing your notes.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
