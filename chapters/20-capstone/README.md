# Chapter 20: Complete Linux Administration and Troubleshooting Project

**Book:** printed page 2579 · **Competency checklist:** printed page 2786.

**Find it in the book** · Knowledge Check **2694** · Final Practice **2696** · Answers **2698** · Cheat Sheet **2705**.

## Make the capstone reproducible

Use the book’s one-server project and an authorized client. Keep a private lab record and fill in the scorecard with references to evidence from your own run.

[Capstone instructions and rubric](../../assessments/capstone.md) · [Fillable scorecard](../../assessments/capstone-scorecard.md) · [Sample submission](../../assessments/capstone-example.md)

## Follow the capstone

| What you want to do | Printed pages |
| --- | --- |
| Start the lab and record your baseline | 2579–2594 |
| Set up the accounts and practice paths | 2595–2600 |
| Deploy and validate the Nginx site | 2606–2609, 2700 |
| Verify the authorized client, SSH identity, and transfer | 2611–2615 |
| Prepare the practice configuration before any backup | 2625 |
| Install and schedule the verified-archive script | 2627–2631 |
| Record the same client request before, during, and after the outage | 2702, 2707 |
| Restore the scheduled archive and compare both trees | 2703–2704 |
| Confirm persistence, a current-boot backup, and crontab cleanup | 2667–2668 |
| Score your evidence against the five mandatory gates | 2797–2799 |

Keep the client URL and successful heading check in your private record before stopping the service. Repeat that same request during the outage and after recovery. Save the time and result each time.

For the restore, match the scheduler event with a `Verified archive:` line in the backup log. Use that archive to verify `recovery-check.conf` and compare both restored trees. After reboot, compare boot IDs and confirm that the temporary schedule produced a fresh archive before removing the lab entry.

## Verify the Ubuntu web service

Use these checkpoints with printed pages **2599** and **2534–2537** on the disposable Ubuntu VM. The application directory contains the public page. Directory mode `751` lets Nginx traverse it and leaves directory listing restricted. Keep the configuration, logs, and backup directories at `750`. After creating the page, set its mode to `644`.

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

If the immediate request sees the old page, repeat it after the reload settles. If you see no matching heading or receive an HTTP error, keep investigating. Inspect the enabled symlinks and `/var/log/nginx/error.log`. Repeat the content check from the intended client using the server's private lab address.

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
