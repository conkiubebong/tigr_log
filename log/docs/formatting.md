# Output and formatting

## Where records go

A logger prints each enabled record to **standard output** as `LEVEL name: message`. The root logger is shown as `root`. Python's `logging` writes to standard error by default; this module does not.

## Formatter

`Formatter(include_timestamp).format(level, name, msg)` returns the record as a `str` without printing it and without checking any threshold.

With `include_timestamp` set to `True`, the value of the built-in `time.now()` is put in front, followed by a space. It is a raw number of seconds since the Unix epoch, not a calendar date.

```tigr
from pylog import INFO, WARNING, Formatter, level_name

def main() -> None:
    plain = Formatter(False)
    print(plain.format(WARNING, "app", "disk almost full"))    # WARNING app: disk almost full
    print(plain.format(INFO, "", "started"))                   # INFO root: started
    print(Formatter(True).format(INFO, "app", "started"))      # <seconds> INFO app: started
    print(level_name(35))                                      # WARNING

main()
```

A `Formatter` you create does not change what loggers print: they always use the form without a timestamp.

## Not provided

There are no handlers, filters, file output, format strings or lazy message arguments. Build the message yourself, for example with an f-string. The registry of logger names has no locking.

See also [Loggers and levels](loggers.md).
