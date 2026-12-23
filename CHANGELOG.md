# Changelog

All notable changes to this module are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the module uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [2.0.0] - 2026-12-23

### Added

- `enabled`, `name_prefix`, `external_id` and `managed_policy_arns` variables
- `unique_id` output
- Examples, unit tests and CI from the SUDO module template

### Changed

- **Breaking:** `principals` is now a list of strings (ARNs or service names)
- **Breaking:** the default ExternalId is randomly generated instead of `CHANGEME`
- **Breaking:** requires Terraform >= 1.3.0 and AWS provider >= 6.0.0
- Resources are renamed, with `moved` blocks to preserve state

### Removed

- Committed `.terraform.lock.hcl`

[Unreleased]: https://github.com/sudo-terraform-aws-modules/terraform-aws-iam-role/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/sudo-terraform-aws-modules/terraform-aws-iam-role/releases/tag/v2.0.0
