# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.2.0] - 2026-06-18

### Added

- `rails monetize_kit:install` rake task and `rails generate monetize_kit:install` generator for initializer and route mounting
- AdSense position-to-slot mapping (`top`, `sidebar`, `footer`, `result_1`, `result_2`, `blog_inline`)
- Affiliate link helpers with static partner data (PDF, hosting, VPN, finance, ERP, general categories)
- Path-based affiliate category inference from request URL
- Click and impression tracking via mountable engine routes

### Changed

- Enhanced monetization helpers and configuration for multi-site Rails apps

## [0.1.0] - 2026-06-18

### Added

- Initial release: mountable Rails engine for monetization
- Google AdSense view helpers
- Custom sponsored banner support (`MonetizeKit::Banner`)
- Basic click/impression logging via `MonetizeKit::Tracker`
- MIT license and gemspec for RubyGems distribution

[0.2.0]: https://github.com/tantoniazi/monetizekit/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/tantoniazi/monetizekit/releases/tag/v0.1.0
