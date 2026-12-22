# Chapter 20: Complete Linux Administration and Troubleshooting Project

**Book:** printed page 2507 · **Competency checklist:** printed page 2666.

**Find it in the book** · Knowledge Check **2618A** · Final Practice **2618A3** · Answers **2618A5** · Cheat Sheet **2618B**.

## Make the capstone reproducible

Use the book’s one-server project and an authorized client. Keep a private lab record and fill in the scorecard with references to evidence from your own run.

[Capstone instructions and rubric](../../assessments/capstone.md) · [Fillable scorecard](../../assessments/capstone-scorecard.md) · [Sample submission](../../assessments/capstone-example.md)

## Follow the capstone

| What you want to do | Printed pages |
| --- | --- |
| Start the lab and record your baseline | 2507–2522 |
| Set up the accounts and practice paths | 2523–2528 |
| Deploy and validate the Nginx site | 2534–2537, 2618A7 |
| Verify the authorized client, SSH identity, and transfer | 2539–2543 |
| Prepare the practice configuration before any backup | 2552A |
| Install and schedule the verified-archive script | 2554–2557 |
| Record the same client request before, during, and after the outage | 2618A8, 2618T |
| Restore the scheduled archive and compare both trees | 2618A9–2618A9T |
| Confirm persistence, a current-boot backup, and crontab cleanup | 2592–2593 |
| Score your evidence against the five mandatory gates | 2677–2679 |

Keep the client URL and successful heading check in your private record before stopping the service. Repeat that same request during the outage and after recovery. Save the time and result each time.

For the restore, match the scheduler event with a `Verified archive:` line in the backup log. Use that archive to verify `recovery-check.conf` and compare both restored trees. After reboot, compare boot IDs and confirm that the temporary schedule produced a fresh archive before removing the lab entry.

## Verify the Ubuntu web service

Use these checkpoints with printed pages **2527** and **2534–2537** on the disposable Ubuntu VM. The application directory contains the public page. Directory mode `751` lets Nginx traverse it and leaves directory listing restricted. Keep the configuration, logs, and backup directories at `750`. After creating the page, set its mode to `644`.

```bash
sudo chmod 751 /opt/veriqta-app
sudo chmod 644 /opt/veriqta-app/index.html
sudo -u www-data test -r /opt/veriqta-app/index.html
```

Enable the book's `veriqta-app` site once. Inspect `ls -l /etc/nginx/sites-enabled`. In this fresh, dedicated lab only, unlink Ubuntu's enabled `default` symlink if present. The original configuration stays in `sites-available` for recovery.

```bash
if [ -L /etc/nginx/sites-enabled/default ]; then
    sudo unlink /etc/nginx/sites-enabled/default
fi
sudo nginx -t && sudo systemctl reload nginx
curl -fsS http://127.0.0.1/ | grep -F 'Linux Server Is Working'
```

If the immediate request sees the old page, repeat it after the reload settles. A blank check or HTTP error means the web gate is still open. Inspect the enabled symlinks and `/var/log/nginx/error.log`. Repeat the content check from the intended client using the server's private lab address.

## Verify the remaining gates

- Use the [remote access checklist](remote-access.md) to install the client public key, verify the server fingerprint, and check the transferred file.
- Keep the temporary backup schedule through the reboot check. Confirm a scheduled run on the new boot, then edit root’s crontab and remove only the line added for this lab.
- Extract a chosen archive into a new directory. Use `diff -r` to compare the restored application and configuration trees with the source. If you use `/tmp`, keep the verification result in your lab record. The temporary folder may disappear on reboot.

## Evidence to save

- **Baseline and deploy a lab service:** Identify the server, account, configuration, and expected client response.

- **Diagnose and recover:** Use evidence to explain one controlled fault and prove recovery.

- **Hand over a verified system:** Supply an independent restore test and enough notes for another learner to repeat the checks.

## Worked check

Another learner can repeat the client check, identify the controlled failure and recovery, and verify the separate restore.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
