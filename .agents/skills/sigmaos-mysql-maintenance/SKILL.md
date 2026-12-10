---
name: sigmaos-mysql-maintenance
description: Maintain SigmaOS-mysql shell service detection, systemd controls, CLI validation, and isolated tests.
---

# SigmaOS-mysql Maintenance

Use this skill when changing service status, command handling, log access,
tests, or related documentation.

## Source of truth

- `COMPONENT.toml` defines the component contract and declared maturity.
- `sigmaos-mysql` implements command parsing and all system interactions.
- `tests/test_sigmaos_mysql.sh` uses command shims; it must not start or stop
  host services.
- `README.md`, `STATUS.md`, and `wiki/mysql_Wiki.md` describe the supported
  commands and limits.

## Change guidance

- Keep the component limited to service control and read-only status/log
  reporting. Do not install packages or edit database data/configuration.
- Validate command arity and log counts before invoking `systemctl` or
  `journalctl`. Quote all forwarded arguments.
- Detect executable names independently; do not use a multi-name string as a
  single command or process pattern.
- Report unit load state separately from active state so inactive and missing
  services are distinguishable.
- Keep root privileges delegated to the system service manager; do not add
  privilege escalation inside the script.
- Update the manifest test evidence, changelog, status, README, Wiki, and CI
  whenever behavior or verification commands change.

## Required checks

```sh
bash -n sigmaos-mysql
bash -n tests/test_sigmaos_mysql.sh
bash tests/test_sigmaos_mysql.sh
```

The test harness must remain deterministic and operate only on temporary
files and fake service commands.
