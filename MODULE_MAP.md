# Module map

## Capabilities

Install `tigr-log` with `daomai install tigr-log`. Import `tigr_log` for the core interface or `pylog` for compatibility exports including level constants. Uses the built-in `time` module for optional timestamps. Release verification covers Windows x64 and Linux x64.

| Task | Public API | Source |
| --- | --- | --- |
| Configure named loggers and inherit thresholds through dotted names | `get_logger`, `basic_config`, `Logger.set_level`, `Logger.get_effective_level` | `tigr_log/logging/pylog.tg` |
| Check severity and write enabled log messages to stdout | `Logger.is_enabled_for`, `Logger.info`, `Logger.warning`, `Logger.error` | `tigr_log/logging/pylog.tg` |
| Format a record for display with an optional runtime clock prefix | `Formatter.format`, `pylog.level_name` | `tigr_log/logging/pylog.tg` |

Loggers with the same name share threshold configuration within the process. The logger's built-in output is standard output.

The package entry `tigr_log/__init__.tg` and the compatibility entry `pylog.tg` import `tigr_log/logging/pylog.tg`.

See the [consumer example](README.md#import).

Public API and dependency map for **tigr-log**, checked against `tigr_log/logging/pylog.tg`.

- Distribution/import identifiers: `tigr-log`, `tigr_log`, `pylog`

## Source ownership

- `tigr_log/logging/pylog.tg`

- `tigr_log/__init__.tg`
- `pylog.tg`

## Public API

- `tigr_log/logging/pylog.tg` — `basic_config(level: int)`
- `tigr_log/logging/pylog.tg` — `critical(self, msg: str)`
- `tigr_log/logging/pylog.tg` — `debug(self, msg: str)`
- `tigr_log/logging/pylog.tg` — `error(self, msg: str)`
- `tigr_log/logging/pylog.tg` — `format(self, level: int, name: str, msg: str)`
- `tigr_log/logging/pylog.tg` — `get_effective_level(self)`
- `tigr_log/logging/pylog.tg` — `get_logger(name: str)`
- `tigr_log/logging/pylog.tg` — `info(self, msg: str)`
- `tigr_log/logging/pylog.tg` — `is_enabled_for(self, level: int)`
- `tigr_log/logging/pylog.tg` — `level_name(level: int)`
- `tigr_log/logging/pylog.tg` — `set_level(self, level: int)`
- `tigr_log/logging/pylog.tg` — `warning(self, msg: str)`
- `tigr_log/logging/pylog.tg` — `Logger`, `Formatter`, `NOTSET`, `DEBUG`, `INFO`, `WARNING`, `ERROR`, `CRITICAL`

`basic_config`, `get_logger` and `Logger.set_level` share the private `_Registry`. Each emit method checks the registry-derived threshold, then calls `Formatter.format` and prints the result.

## Package entry points

- `tigr_log` → `tigr_log/__init__.tg`
- `pylog` → `pylog.tg`

## Dependencies

- `tigr_log/logging/pylog.tg` → `time`
- `pylog.tg` → `tigr_log.logging.pylog`
- `tigr_log/__init__.tg` → `tigr_log.logging.pylog`
