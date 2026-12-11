# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## Unreleased

## 0.1.0 - 2026-12-11

This is the first tagged release of `sprocket.nvim`.

### Added

- Sprocket language server integration, Vim syntax highlighting for WDL, format on save, the `:Sprocket` commands, a statusline component, and a `:checkhealth` report.
- Added the `validation`, `from`, `after`, `env`, and `object` keywords to the syntax highlighting ([#1](https://github.com/stjude-rust-labs/sprocket.nvim/pull/1)).

### Changed

- The `server` options now match the current Sprocket language server configuration. `server.lint` is a table with an `enabled` field, `server.log_level` takes `"error"`, `"warn"`, `"info"`, `"debug"`, or `"trace"` and defaults to `"error"`, and changed settings are sent to the running server ([#2](https://github.com/stjude-rust-labs/sprocket.nvim/pull/2)).

### Fixed

- Fixed numeric literal highlighting for uppercase `0X` hex, `0o` octal, `0b` binary, exponent, and leading- or trailing-dot forms. A leading `-` is no longer part of the literal ([#3](https://github.com/stjude-rust-labs/sprocket.nvim/pull/3)).
- Symbolic module imports such as `import openwdl/csvkit` no longer highlight the module path as a function name ([#3](https://github.com/stjude-rust-labs/sprocket.nvim/pull/3)).
