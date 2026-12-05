# Sample Chapter 20 submission

This is a fictional example of a completed [scorecard](capstone-scorecard.md). Use the format with evidence from your own lab. Times, aliases, and observations below are illustrative. No real system information is included.

**Scope:** One disposable Ubuntu 24.04 server and one authorized client on a private lab network. Console recovery was available throughout the run. Times are in UTC.

## Evidence register

| ID | Check | Example observation and interpretation |
|---|---|---|
| E01 | Baseline at 10:00 | Recorded Ubuntu release and architecture, ordinary admin identity, private interface, filesystem capacity, and initial service state. |
| E02 | Identity and permissions at 10:05 | An ordinary administrator reached the service through the expected access path. The application account could list its own directory. Its attempted write to the private configuration directory was denied. |
| E03 | Storage at 10:10 | Recorded the mount source and free space for the application and backup paths. Inspected ownership and directory access separately. |
| E04 | Client SSH and transfer at 10:15 | Compared the presented host fingerprint with the console fingerprint. Confirmed the remote account and matched the source and received file digests. |
| E05 | Web service at 10:20 | Nginx configuration passed validation, the service was active, and the authorized client's request returned the heading “Linux Server Is Working.” |
| E06 | Defensive change at 10:25 | Verified key-based login and the expected HTTP response from the client after the lab firewall change. Recorded console access and how to reverse the lab rule. |
| E07 | Automation at 10:35 | Recorded health-check results with the service running and stopped. The current-boot cron journal and backup log showed the scheduled run and the resulting archive. |
| E08 | Monitoring at 10:55 | Retained the service journal for the fault window and checked service state. The performance portion lacked a measured resource baseline. |
| E09 | Separate restore at 10:45 | Extracted the archive into a new directory. Recursive comparisons of the application and configuration trees both exited zero with no differences. The live paths were untouched. |
| E10 | Controlled failure at 10:50 | Stopped only the disposable lab's Nginx service. The authorized client request failed, and the journal and inactive state corroborated the cause. Started the service and repeated the same client request. The expected heading returned. |
| E11 | Handoff at 11:00 | Recorded the authorized client path, service verification, private evidence references, and the restore procedure. The temporary cron entry was removed after verification. |

## Scoring

| Domain | Max | Awarded | Evidence |
|---|---:|---:|---|
| Preparation and baseline | 10 | 10 | E01 |
| Identity and access | 8 | 8 | E02 |
| Storage and filesystem | 8 | 8 | E03 |
| Networking and remote administration | 12 | 12 | E04 |
| Service implementation | 12 | 12 | E05 |
| Security and hardening | 10 | 10 | E06 |
| Automation and configuration | 10 | 10 | E07 |
| Monitoring, logs, and performance | 10 | 6 | E08. Service evidence is present. The measured resource baseline is missing. |
| Backup and recovery | 8 | 8 | E09 |
| Troubleshooting and incident response | 8 | 8 | E10 |
| Documentation and handoff | 4 | 4 | E11 |
| **Total** | **100** | **96** | |

## Mandatory gates

1. **Verified.** The authorized client received the expected application response. E05 and E10.
2. **Verified.** Intended access succeeded, and the unauthorized write was denied. E02 and E04.
3. **Verified.** A controlled service failure was diagnosed and fixed. The original client check was repeated. E10.
4. **Verified.** Both separately restored trees matched the source. E09.
5. **Verified in this fictional example.** The evidence records describe checks on the assigned disposable lab and leave no open critical issue. In a real submission, attach sanitized proof from the actual run. E01–E11.

**Example result:** Pass at 96/100 with all five gates verified. If E09 only showed that the archive could be listed, the restore gate would remain open and this outcome would be incomplete.
