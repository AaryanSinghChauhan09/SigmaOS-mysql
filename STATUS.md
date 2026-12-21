# SigmaOS-mysql Status and Development Rules

> Last inspected: 2026-12-10. Shell syntax checks and the isolated CLI test
> script passed for the current implementation.

## Current status

- **Component:** `SigmaOS-mysql`
- **Purpose:** Bash service controls and status/log reporting for the configured
  database unit.
- **Declared maturity:** `Stable` in `COMPONENT.toml`.
- **License:** GPL-3.0-or-later.
- **Build:** Bash script; no compilation step.
- **CI:** Shell syntax validation and the CLI test script run in CI.
- **Branch and tree:** `main`, clean after a fast-forward merge of the tested fix.
- **Origin:** `https://github.com/AaryanSinghChauhan09/SigmaOS-mysql.git`.
- **Checks passed:** `bash -n sigmaos-mysql`, `bash -n
  tests/test_sigmaos_mysql.sh`, and `bash tests/test_sigmaos_mysql.sh`.

## Connections

- **Provides:** `mysql_service`.
- **Dependencies:** None declared in `COMPONENT.toml`.
- **Interconnect helper:** `tools-sigmaos.sh`.
- **Wiki staging:** `wiki/Home.md` and `wiki/mysql_Wiki.md`.

## Agent and contributor rules

- Read `.agents/skills/sigmaos-mysql-maintenance/SKILL.md` before modifying
  service detection, systemd operations, CLI parsing, tests, or docs.
- Keep the component scoped to service status/control and logs. Do not install
  packages, alter database files, or change database accounts.
- Quote arguments, validate user input before invoking system tools, and send
  errors to standard error with non-zero exit status.
- Keep process and systemd checks testable with isolated command shims. Tests
  must not start or stop host services.
- Keep `COMPONENT.toml`, README, status, changelog, Wiki, and CI aligned.
- Preserve the single `main` branch after the tested fix is merged. Never
  commit secrets or personal data.

## Development plan

1. Confirm the CI run for the merged status-detection and argument-validation
   fix; address any platform-specific failures.
2. Keep `systemctl` and `journalctl` behavior covered by command shims.
3. Add integration with desktop service settings only after the owning
   interface and permission model are defined.

## Change log

- 2026-12-10: Fixed server detection and log-count validation; added isolated
  CLI checks and updated component documentation.

<!-- sigmaos-whats-next:begin -->

## What's next

- **Declared maturity:** `Stable`
- **Next milestone:** desktop integration
- **Test evidence:** bash -n sigmaos-mysql; bash -n tests/test_sigmaos_mysql.sh; bash tests/test_sigmaos_mysql.sh
- Declared next milestone: desktop integration
- Regression-watch: keep parity audits green, respond to fleet issues, and document behavior changes in `wiki/`.
- Agent entry points: `AGENTS.md` (rules), `STATUS.md` (current state + fleet connections), `COMPONENT.toml` (contract), `wiki/` (full docs).

<!-- sigmaos-whats-next:end -->
