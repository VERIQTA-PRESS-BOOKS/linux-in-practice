# Chapter 13: DNS, SSH, and Remote Server Administration

**Book:** printed page 1643 · **Competency checklist:** printed page 2651.

| What you need | Printed pages |
| --- | --- |
| Set up and start the one-VM loopback lab | 1729A–1729B |
| Take the Knowledge Check and check answers | 1768A–1768A2, 1768A4–1768A5 |
| Complete Final Practice | 1768A3 |
| Pin the server host key and verify the account | 1768A6–1768A6T |
| Transfer the file, compare the diagnostics, and stop the listener | 1768A7 |
| Compare the expected connection and login errors | 1768A7T and 1768A7R |
| Use the Chapter 13 Cheat Sheet | 1768B–1768B2 |
| Compare a pinned login and the transfer results | 1768T |

## Verify an authorized transfer

Start with the book’s one-VM loopback lab. Use the VM console to establish the expected server host key before connecting. Verify the account and working directory in the authenticated session. Use the sample created in the book or save a copy of the [companion practice file](../../practice-files/transfer/sample.txt) at the sample path the book uses.

Save the resolver result, matching host-key fingerprints, remote account, transfer destination, digests, byte comparison, expected connection diagnostics, and the empty listener check after cleanup. Keep private keys out of your notes.

Use two endpoints only for the separate exercise in an authorized private lab. Establish that server’s expected host key through its console before connecting.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
