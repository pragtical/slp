## Custom logger to receive messages from the internal error/warning stream.
class Logger extends RefCounted:

  ## Called when an error is logged. The error provides the `function`, `file`, and `line` that it originated from, as well as either the `code` that generated the error or a `rationale`.
  func _log_error(function: String, file: String, line: int, code: String, rationale: String, editor_notify: bool, error_type: int, script_backtraces: ScriptBacktrace[]) -> void: pass

  ## Called when a message is logged. If `error` is `true`, then this message was meant to be sent to `stderr`.
  func _log_message(message: String, error: bool) -> void: pass

  ## The message received is an error.
  const ERROR_TYPE_ERROR = 0

  ## The message received is a warning.
  const ERROR_TYPE_WARNING = 1

  ## The message received is a script error.
  const ERROR_TYPE_SCRIPT = 2

  ## The message received is a shader error.
  const ERROR_TYPE_SHADER = 3
