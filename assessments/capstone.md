# Chapter 20 core capstone

Open Chapter 20 on printed page **2507**, the final practical examination on **2600**, and the assessment on **2677–2679**. Scope: one disposable Linux server and an authorized client. Pass with **85/100** and every mandatory gate satisfied. Score evidence from your own lab.

| Domain | Points | Evidence |
|---|---:|---|
| Preparation and baseline | 10 | Dated OS, identity, network, storage, and service baseline for the project VM. |
| Identity and access | 8 | A named ordinary admin, a service identity, and evidence of permitted and denied actions. |
| Storage and filesystem | 8 | Confirmed project paths, ownership, mount context, and capacity. |
| Networking and remote administration | 12 | An authorized client check, verified SSH host identity, and a verified file transfer. |
| Service implementation | 12 | Web configuration validation, unit state, and a successful response from the intended client. |
| Security and hardening | 10 | Expected access verified after a defensive change, with an explicit recovery route. |
| Automation and configuration | 10 | A health check tested for success and failure, plus evidence of scheduled execution. |
| Monitoring, logs, and performance | 10 | Time-bounded evidence tied to the service and a measured baseline. |
| Backup and recovery | 8 | A separate restore with comparison against the original files. |
| Troubleshooting and incident response | 8 | One controlled failure, diagnosis, correction, and repeat of the original check. |
| Documentation and handoff | 4 | A concise record another learner can follow independently. |

## Mandatory gates

- [ ] The required web service responds from the intended authorized client.
- [ ] Intended administrative access succeeds and a deliberately unauthorized file access is denied.
- [ ] A controlled service failure is diagnosed, corrected, and verified by repeating the original check.
- [ ] Required lab data is restored separately and compared with the expected contents.
- [ ] No unresolved critical functional or safety defect remains. Submitted evidence comes from the learner’s actual runs.

Optional infrastructure extension: multi-host DNS and time services, database backup and recovery, trusted HTTPS, monitoring alerts, centralized logging, and configuration drift checks. Agree on the topology and acceptance checks before starting. The core score does not depend on these capabilities.

[Chapter 20 guide](../chapters/20-capstone/README.md) · [Lab record](../templates/lab-record.md)
