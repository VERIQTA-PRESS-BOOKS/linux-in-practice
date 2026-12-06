# Validation and scope

The book’s representative chapter walkthrough ran on Ubuntu 24.04.4 LTS, ARM64. It exercised shell context, permissions, units and logs, authorized SSH and SCP, disposable storage, cron, a separate restore, and a boot persistence check. It did not execute every printed example or validate the Rocky Linux route.

A separate validation pass on a freshly provisioned Ubuntu 24.04.5 LTS ARM64 cloud-image VM covered representative checkpoints across the chapter sequence. It also checked the corrected capstone HTML response from a client, verified the expected host fingerprint and an SCP transfer, observed SSH and HTTP after activating the lab firewall, diagnosed a controlled service stop, and verified a scheduled backup and separate restore. The ISO installer screens and the complete command-by-command walkthrough remain outside this runtime result. Rocky Linux was evaluated separately in the check below.

The December 6 release audit repeated representative checkpoints for all 20 chapters on a fresh Ubuntu Server 24.04.5 LTS ARM64 cloud-image guest. The public fixture check passed, and the capstone scheduled backup and separate restore produced matching application and configuration files.

A separate iximiuz Labs FlexBox check used Ubuntu 24.04.5 LTS x86_64 as the server and a second VM on the same private network as the client. The fixture check and Ubuntu package setup passed, and the second VM retrieved the expected capstone HTML heading. The Rocky image in this check was Rocky Linux 10.2 and served as the HTTP client. A separate official Rocky Linux 9.9 ARM64 cloud-image guest passed shell context checks, DNF package search and installation, RPM inspection and ownership queries, package removal and reinstallation, NGINX configuration and loopback HTTP checks, and inspection of the systemd journal. This covers selected Rocky comparisons. The Rocky installer and a complete Rocky course walkthrough were outside this run.

Run the local fixture checks from the repository root:

```bash
bash tools/check-fixtures.sh
```

This checks the scratch workspace, synthetic log results, an unchanged fixture copy, and a separate archive restore. It needs Bash and standard utilities. Tests require no administrative access, package installation, or network connection.
