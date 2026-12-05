# Validation and scope

The book’s representative chapter walkthrough ran on Ubuntu 24.04.4 LTS, ARM64. It exercised shell context, permissions, units and logs, authorized SSH and SCP, disposable storage, cron, a separate restore, and a boot persistence check. It did not execute every printed example or validate the Rocky Linux route.

Run the local fixture checks from the repository root:

```bash
bash tools/check-fixtures.sh
```

This checks the scratch workspace, synthetic log results, an unchanged fixture copy, and a separate archive restore. It needs Bash and standard utilities. Tests require no administrative access, package installation, or network connection.
