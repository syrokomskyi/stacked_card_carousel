# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

### Changed

- Raised the minimum Dart SDK constraint to `>=3.13.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `material_ui` `^1.14.0`.
- Adopted private named initializing formals and removed a deprecated lint-rule entry while preserving the public constructor API.

## 1.0.0

### Added

- Added the standard web scaffold to the example so the demo can be run and compile-verified in browsers.

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Mechanically advanced the example artifact to 2.0.0 as part of the same fleet-wide reset.
- Migrated to `textScaler`, sorted dependencies, and removed an unreachable switch default.

### Fixed

- Fixed the carousel page-controller lifecycle: listeners no longer accumulate across rebuilds, and default controllers are per instance and disposed with the widget.

## 0.0.4

### Changed

- Updated the project and released the null-safety version.

### CI/Infra

- Deleted the vacuous placeholder test.

## 0.0.3-nullsafety

### Changed

- Migrated to null safety.

## 0.0.2+1

### Docs

- Minor documentation fixes.

## 0.0.2

### Docs

- Minor documentation and formatting fixes.

## 0.0.1

### Added

- Initial release.
