# Changelog

## [Unreleased]

### Fixed
- Detect the server binary and process names independently in status output.
- Report systemd load and active state without labeling an inactive service as missing.
- Reject malformed log counts and unexpected arguments before invoking service tools.

### Added
- Isolated CLI tests for status detection, argument validation, and log invocation.

## [0.1.0] - 2026-12-02

### Added
- Initial SigmaOS SigmaOS-mysql component
