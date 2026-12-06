# Chapter 20: Complete Linux Administration and Troubleshooting Project

**Book:** printed page 2507 · **Competency checklist:** printed page 2666.

**In the book** · Review starts on printed page **2618A** and the Cheat Sheet starts on **2618B**. Use the links in the review section to open Final Practice or Answers.

## Make the capstone reproducible

Use the book’s one-server project and an authorized client. Keep a private lab record and fill in the scorecard with references to evidence from your own run.

[Capstone instructions and rubric](../../assessments/capstone.md) · [Fillable scorecard](../../assessments/capstone-scorecard.md) · [Sample submission](../../assessments/capstone-example.md)

## Verify the Ubuntu web service

Use these checkpoints with sections 20.21 and 20.33–20.37 on the disposable Ubuntu VM. The application directory contains the public page. Directory mode `751` lets Nginx traverse it and leaves directory listing restricted. Keep the configuration, logs, and backup directories at `750`. After creating the page, set its mode to `644`.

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
