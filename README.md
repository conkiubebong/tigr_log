# tigr-log

Application logging for Tigr: named loggers, severity thresholds inherited through dotted names, and `LEVEL name: message` records on standard output. The API is a subset shaped like Python's `logging`. Verified on Windows x64 and Linux x64.

## Install

```sh
daomai install tigr-log
```

## Quick start

```tigr
from pylog import INFO, basic_config, get_logger

basic_config(INFO)
logger = get_logger("app.worker")
logger.debug("hidden")
logger.info("ready")
```

The program prints `INFO app.worker: ready`.

## Imports

| Import | Gives | Page |
|---|---|---|
| `log` | the whole public API (in releases after v0.1.5) | [Loggers and levels](log/docs/loggers.md) |
| `pylog` | the whole public API | [Loggers and levels](log/docs/loggers.md) |
| `tigr_log` | `Formatter`, `Logger`, `basic_config`, `get_logger` (no level constants or `level_name`) | [Output and formatting](log/docs/formatting.md) |

Full index: [log/docs/README.md](log/docs/README.md). Licence: [MIT](log/LICENSE).
