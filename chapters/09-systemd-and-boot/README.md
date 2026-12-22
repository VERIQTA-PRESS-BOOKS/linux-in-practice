# Chapter 9: Linux Services, systemd, and the Boot Process

**Book:** printed page 1036 · **Competency checklist:** printed page 2763.

| What you need | Printed pages |
| --- | --- |
| Check the disposable Ubuntu VM | 1117 |
| Build and start the loopback web service | 1118–1125 |
| Take the Knowledge Check | 1179–1180 |
| Complete Final Practice | 1181 |
| Check your answers | 1182–1183 |
| Record the baseline and add the temporary fault | 1184 |
| Diagnose and recover the service | 1185 |
| Compare current activity, enablement, and the socket | 1186 |
| Use the Chapter 9 Cheat Sheet | 1187–1188 |
| Compare failed and recovered HTTP requests | 1189 |

## Trace a service from systemd to the client

Use the full disposable Ubuntu VM from page 1117. Keep the original unit file after Steps 1–10 and run Final Practice in the same VM. Check the unit, its process, and the local HTTP response before adding the temporary drop-in.

## Evidence to save

- Record PID 1, the boot, the unit fragment and drop-ins, and the service process’s PID and owner.
- Record the loopback socket and the original HTTP response. Compare the failed and recovered results using the same request.
- Save the current-boot journal line that explains the working-directory failure.
- Compare enablement before and after the fault. A manually started service can be active while disabled. Save your evidence before restoring the clean snapshot.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
