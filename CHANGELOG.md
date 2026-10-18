# Changelog

All notable changes to this repository are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and versions follow
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- The repository skeleton: the layout in `CATALOGUE.md` §3, the licence files,
  `scripts/check.sh` and `scripts/build-ig.sh`.

### Changed

- Validation moved from a GitHub Actions workflow to `scripts/check.sh`, and the IG
  build to `scripts/build-ig.sh`: no workflow is committed, and the IG Publisher
  (Java) still runs only as a build step under the rule 14 exception.
