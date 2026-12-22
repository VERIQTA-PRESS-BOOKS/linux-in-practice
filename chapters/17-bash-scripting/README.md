# Chapter 17: Bash Shell Scripting From Zero

Start Chapter 17 on printed page **2165**. Build the system health-check project starting on **2238** and find the complete script on **2253–2256**. Then use the companion script to practice testing an HTTP check on a disposable server inside your Ubuntu VM.

## Find your place

| What you want to do | Printed page |
| --- | --- |
| Validate and test the system health-check script | 2256–2259 |
| Take the Knowledge Check | 2285–2286 |
| Read the Final Practice task and check your answers | 2287–2289 |
| Save the HTTP script and start the loopback server | 2290 |
| Verify the listener and page text | 2291 |
| Test exit statuses and clean up the server | 2292 |
| Compare the different-directory and stopped-server results | 2293 |
| Look up Bash commands | 2294–2295 |
| Compare the healthy, HTTP 404, and rejected-argument results | 2296 |
| Check your skills against the competency checklist | 2780 |

## Companion script

[Open check-lab-http.sh](../../tools/check-lab-http.sh). Open **Raw**, save the plain text in your home directory as `check-lab-http.sh`, and run the syntax check in the book before starting the lab server.

## Evidence to save

Record the command, expected status, observed status, and message for each case. Note whether the message appeared on standard output or standard error.

- A successful check returns `0`. Verify it again from a different directory.
- The HTTP 404 and stopped-server checks return `1`. Use the diagnostic to tell an HTTP response from a connection failure.
- The argument `"two words"` returns `2` because the script rejects its format before running curl.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
