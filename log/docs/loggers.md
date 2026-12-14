# Loggers and levels

## Levels

| Name | Value |
|---|---|
| `NOTSET` | 0 |
| `DEBUG` | 10 |
| `INFO` | 20 |
| `WARNING` | 30 |
| `ERROR` | 40 |
| `CRITICAL` | 50 |

`level_name(level)` returns the name of the highest level at or below `level`; anything below 10 is `NOTSET`.

## API

| API | Behavior |
|---|---|
| `get_logger(name)` | Return a logger with the given name and register the name. |
| `Logger(name)` | Return a handle with the given name. |
| `basic_config(level)` | Set the root threshold. It starts at `WARNING`. |
| `Logger.set_level(level)` | Set this name's threshold. `NOTSET` makes it inherit again. |
| `Logger.get_effective_level()` | Return the threshold in force for this logger. |
| `Logger.is_enabled_for(level)` | True when `level` is at or above the effective threshold. |
| `Logger.debug(msg)`, `info(msg)`, `warning(msg)`, `error(msg)`, `critical(msg)` | Print the record if its level is enabled. `msg` is a `str`. |

Handles with the same name share their threshold within the process. The empty name is the root logger.

## Inherited thresholds

A logger without its own level takes the level of the nearest dotted parent that has one: `app.db.pool`, then `app.db`, then `app`, then the root. A parent does not have to be created first. If no level is found, including after `basic_config(NOTSET)`, the threshold is `WARNING`.

```tigr
from pylog import DEBUG, ERROR, NOTSET, get_logger

def main() -> None:
    pool = get_logger("app.db.pool")
    print(pool.get_effective_level())    # 30, from the root

    get_logger("app").set_level(DEBUG)
    pool.debug("connected")              # DEBUG app.db.pool: connected

    get_logger("app.db").set_level(ERROR)
    pool.warning("slow query")           # not printed
    print(pool.is_enabled_for(ERROR))    # True

    get_logger("app.db").set_level(NOTSET)
    print(pool.get_effective_level())    # 10, from "app" again

main()
```

See also [Output and formatting](formatting.md).
