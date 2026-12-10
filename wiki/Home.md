# SigmaOS-mysql

SigmaOS-mysql provides service status, control, and log access for the
configured database service.

## Pages

- [Component guide](mysql_Wiki.md) — commands, behavior, test coverage, and
  integration contract.
- [Repository README](../README.md)
- [Current status and development rules](../STATUS.md)

## Contract

The component provides `mysql_service`, declares no component dependencies,
and uses systemd and journal logs through standard command line tools.
