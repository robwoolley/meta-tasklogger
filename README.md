# meta-tasklogger

## Adding to a build

Clone it to your layers directory

```bash
git clone https://github.com/robwoolley/meta-tasklogger /path/to/layers/meta-tasklogger
```

Use bitbake-layers to add meta-tasklogger

```bash
bitbake-layers add-layer /path/to/meta-tasklogger
```

Add the follow line to inherit the tasklogger bbclass in your local.conf.

```bash
INHERIT += "tasklogger"
```

## Read the task event log

A new log file named `task-events.jsonl` should appear under $BUILDDIR/tmp/log.

This file is in JSON Lines (jsonl) format with each line contains a JSON object with structured log metadata.

```
{"event": "TaskSucceeded", "task": "do_package", "recipe": "bash", "version": "5.3", "timestamp": 1763950154.7362885}
```

## Maintainers
   * Rob Woolley <rob.woolley@windriver.com>
