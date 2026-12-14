# tigr-log documentation

- [Loggers and levels](loggers.md): levels, named loggers, inherited thresholds.
- [Output and formatting](formatting.md): where records go, `Formatter`, timestamps, limits.

## Install

Run from the consumer project's directory.

```sh
daomai install tigr-log
```

You can also pass the ZIP URL from the [latest release](https://github.com/conkiubebong/tigr-log/releases/latest) to `daomai install`.

## Imports

`log` is the main import and `pylog` is the compatibility import; both give every public name. `log` is available from a source checkout and in releases after v0.1.5. `tigr_log` gives only `Formatter`, `Logger`, `basic_config` and `get_logger`.

The module has no dependencies to install. It uses the built-in `time` module.

## Run the test from a checkout

Run from the repository root.

```sh
daomai build tests/probe.tg --path . --release -o module-test
./module-test
```

On Windows use `module-test.exe` for the output and the executable.

Verified targets: windows-x64 and linux-x64. [update.json](../../update.json) records the release ZIP, SHA-256, public imports and dependencies.

Source ownership and signatures: [MODULE_MAP.md](../MODULE_MAP.md).
