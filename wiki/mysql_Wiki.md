# SigmaOS-mysql

SigmaOS-mysql is a small Bash component for service state, service controls,
and journal log retrieval. It does not install or configure the database.

## Component contract

- **Provides:** `mysql_service`
- **Dependencies:** none declared
- **Service unit:** `mysql.service`
- **Status port:** `3306`
- **Configuration path reported:** `/etc/mysql/my.cnf`
- **License:** GPL-3.0-or-later

The component manifest and central registry are authoritative for dependencies
and maturity.

## Commands

```sh
./sigmaos-mysql status
./sigmaos-mysql start
./sigmaos-mysql stop
./sigmaos-mysql restart
./sigmaos-mysql reload
./sigmaos-mysql enable
./sigmaos-mysql disable
./sigmaos-mysql logs -n 50
```

`status` reports the systemd unit's load/active state, whether a server binary
or process is present, whether the local port accepts a connection, and
whether the configured path exists. It does not imply that a reachable port is
healthy or that credentials work.

Service-control commands require `systemctl`; `logs` requires `journalctl`.
`logs -n COUNT` accepts a non-negative integer. Extra arguments and malformed
counts fail before the system command is invoked.

## Implementation and safety

The shell script delegates service controls to systemd and reads logs through
the journal. It performs no package installation, database file mutation,
account management, or embedded privilege escalation. Status probing reports
observable host state without changing it.

## Development checks

```sh
bash -n sigmaos-mysql
bash -n tests/test_sigmaos_mysql.sh
bash tests/test_sigmaos_mysql.sh
```

The test script substitutes temporary fake `systemctl`, `journalctl`, and
`pgrep` commands. It does not start, stop, or modify a host database service.

## Connections

- [SigmaOS component registry](https://github.com/AaryanSinghChauhan09/SigmaOS/blob/main/COMPONENTS.toml)
- [SigmaOS-mysql source repository](https://github.com/AaryanSinghChauhan09/SigmaOS-mysql)

## Development plan

1. Merge the current service-detection and input-validation fix after CI
   passes.
2. Keep service state and CLI failure paths covered by deterministic tests.
3. Add desktop service integration only after its permission and ownership
   boundaries are documented.
