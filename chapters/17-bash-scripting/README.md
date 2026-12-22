# Chapter 17: Bash Shell Scripting From Zero

Start Chapter 17 on printed page **2133**. Build the system health-check project starting on **2205** and find the complete script on **2220–2223**. Then use the companion script to practice testing an HTTP check on a disposable server inside your Ubuntu VM.

## Find your place

| What you want to do | Printed page |
| --- | --- |
| Validate and test the system health-check script | 2223–2226 |
| Take the Knowledge Check | 2251A–2251A2 |
| Read the Final Practice task and check your answers | 2251A3–2251A5 |
| Save the HTTP script and start the loopback server | 2251A6 |
| Verify the listener and page text | 2251A6T |
| Test exit statuses and clean up the server | 2251A7 |
| Compare the different-directory and stopped-server results | 2251A7T |
| Look up Bash commands | 2251B–2251B2 |
| Compare the healthy, HTTP 404, and rejected-argument results | 2251T |
| Check your skills against the competency checklist | 2660 |

## Companion script

[Open check-lab-http.sh](../../tools/check-lab-http.sh). Open **Raw**, save the plain text in your home directory as `check-lab-http.sh`, and run the syntax check in the book before starting the lab server.

## Evidence to save

Record the command, expected status, observed status, and message for each case. Note whether the message appeared on standard output or standard error.

- A successful check returns `0`. Verify it again from a different directory.
- The HTTP 404 and stopped-server checks return `1`. Use the diagnostic to tell an HTTP response from a connection failure.
- The argument `"two words"` returns `2` because the script rejects its format before running curl.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
