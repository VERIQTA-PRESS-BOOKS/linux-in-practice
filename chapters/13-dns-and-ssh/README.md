# Chapter 13: DNS, SSH, and Remote Server Administration

**Book:** printed page 1627 · **Competency checklist:** printed page 2771.

| What you need | Printed pages |
| --- | --- |
| Set up and start the one-VM loopback lab | 1714–1715 |
| Take the Knowledge Check and check answers | 1755–1756, 1758–1759 |
| Complete Final Practice | 1757 |
| Pin the server host key and verify the account | 1760–1761 |
| Transfer the file, compare the diagnostics, and stop the listener | 1762 |
| Compare the expected connection and login errors | 1763 and 1764 |
| Use the Chapter 13 Cheat Sheet | 1765–1766 |
| Compare a pinned login and the transfer results | 1767 |

## Verify an authorized transfer

Start with the book’s one-VM loopback lab. Use the VM console to establish the expected server host key before connecting. Verify the account and working directory in the authenticated session. Use the sample created in the book or save a copy of the [companion practice file](../../practice-files/transfer/sample.txt) at the sample path the book uses.

Save the resolver result, matching host-key fingerprints, remote account, transfer destination, digests, byte comparison, expected connection diagnostics, and the empty listener check after cleanup. Keep private keys out of your notes.

Use two endpoints only for the separate exercise in an authorized private lab. Establish that server’s expected host key through its console before connecting.

[Chapter index](../../README.md#find-your-chapter) · [Lab record](../../templates/lab-record.md)
