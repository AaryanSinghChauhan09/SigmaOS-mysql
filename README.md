# SigmaOS-mysql

SigmaOS-mysql is a Bash service manager for the configured MySQL-compatible
database unit. It uses systemd for service controls and reports unit state,
available server binaries/processes, the local listening port, and the
configured path.

- **Category:** Services
- **Language:** Bash

## Build & Test

```sh
bash -n sigmaos-mysql
bash -n tests/test_sigmaos_mysql.sh
bash tests/test_sigmaos_mysql.sh
```

Supported commands are `status`, `start`, `stop`, `restart`, `reload`,
`enable`, `disable`, and `logs [-n COUNT]`. `COUNT` must be a non-negative
integer. Service-control commands require `systemctl`; log viewing requires
`journalctl`. Status checks report when the unit or server process is
unavailable. The script does not install, configure, or modify database
accounts.

The tests use isolated command shims for systemd, log access, and process
lookup; they do not start or stop a host database service.

## See Also

- [SigmaOS component registry](https://github.com/AaryanSinghChauhan09/SigmaOS/blob/main/COMPONENTS.toml)
- [SigmaOS-mysql Wiki](https://github.com/AaryanSinghChauhan09/SigmaOS-mysql/wiki)
