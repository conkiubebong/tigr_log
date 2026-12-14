# Module map

Public API and dependency map for **tigr-log**, checked against `tigr_log/logging/pylog.tg`. Paths are relative to the repository root. User documentation: [docs/README.md](docs/README.md).

- Distribution/import identifiers: `tigr-log`, `log`, `tigr_log`, `pylog`

## Source ownership

- `tigr_log/logging/pylog.tg`: implementation
- `log/__init__.tg`: main entry
- `tigr_log/__init__.tg`: package entry
- `pylog.tg`: compatibility entry

## Public API

All defined in `tigr_log/logging/pylog.tg`.

- `basic_config(level: int)`
- `get_logger(name: str)`
- `level_name(level: int)`
- `Logger(name: str)`: `set_level(level: int)`, `get_effective_level()`, `is_enabled_for(level: int)`, `debug(msg: str)`, `info(msg: str)`, `warning(msg: str)`, `error(msg: str)`, `critical(msg: str)`
- `Formatter(include_timestamp: bool)`: `format(level: int, name: str, msg: str)`
- `NOTSET`, `DEBUG`, `INFO`, `WARNING`, `ERROR`, `CRITICAL`

`basic_config`, `get_logger` and `Logger.set_level` share the private `_Registry`. Each emit method checks the registry-derived threshold, then calls `Formatter.format` and prints the result.

## Package entry points

- `log` → `log/__init__.tg`
- `tigr_log` → `tigr_log/__init__.tg` (exports `Formatter`, `Logger`, `basic_config`, `get_logger`)
- `pylog` → `pylog.tg`

## Dependencies

- `tigr_log/logging/pylog.tg` → `time`
- `log/__init__.tg` → `tigr_log.logging.pylog`
- `tigr_log/__init__.tg` → `tigr_log.logging.pylog`
- `pylog.tg` → `tigr_log.logging.pylog`
