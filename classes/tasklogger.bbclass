TASKLOGGER_LOGFILE = "${TMPDIR}/log/task-events.jsonl"
TASKLOGGER_EMIT_STARTED ?= "0"
TASKLOGGER_EMIT_FAILED ?= "0"
TASKLOGGER_EMIT_SUCCEEDED ?= "1"

addhandler log_task_event

def log_emit_task(e, type):
    import json
    entry = {
        "event": type,
        "task": e.task,
        "recipe": e.pn,
        "version": e.pv,
        "timestamp": e.time,
    }

    logfile = e.data.getVar('TASKLOGGER_LOGFILE')
    with open(logfile, 'a') as f:
        f.write(json.dumps(entry) + "\n")

python log_task_event() {
    from bb.build import TaskStarted, TaskFailed, TaskSucceeded

    if isinstance(e, TaskSucceeded) and (e.data.getVar('TASKLOGGER_EMIT_SUCCEEDED') == '1'):
        log_emit_task(e, str(type(e).__name__))
    elif isinstance(e, TaskStarted) and (e.data.getVar('TASKLOGGER_EMIT_STARTED') == '1'):
        log_emit_task(e, "TaskStarted")
    elif isinstance(e, TaskFailed) and (e.data.getVar('TASKLOGGER_EMIT_FAILED') == '1'):
        log_emit_task(e, "TaskFailed")
}
