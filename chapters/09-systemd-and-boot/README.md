# Chapter 9: Linux Services, systemd, and the Boot Process

**Book:** printed page 1104 · **Competency checklist:** printed page 2643.

| What you need | Printed pages |
| --- | --- |
| Check the disposable Ubuntu VM | 1184A |
| Build and start the loopback web service | 1185–1192 |
| Take the Knowledge Check | 1244A–1244A2 |
| Complete Final Practice | 1244A3 |
| Check your answers | 1244A4–1244A5 |
| Record the baseline and add the temporary fault | 1244A6 |
| Diagnose and recover the service | 1244A7 |
| Compare current activity, enablement, and the socket | 1244A7T |
| Use the Chapter 9 Cheat Sheet | 1244B–1244B2 |
| Compare failed and recovered HTTP requests | 1244T |

## Trace a service from systemd to the client

Use the full disposable Ubuntu VM from page 1184A. Keep the original unit file after Steps 1–10 and run Final Practice in the same VM. Check the unit, its process, and the local HTTP response before adding the temporary drop-in.

## Evidence to save

- Record PID 1, the boot, the unit fragment and drop-ins, and the service process’s PID and owner.
- Record the loopback socket and the original HTTP response. Compare the failed and recovered results using the same request.
- Save the current-boot journal line that explains the working-directory failure.
- Compare enablement before and after the fault. A manually started service can be active while disabled. Save your evidence before restoring the clean snapshot.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
