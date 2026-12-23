## Exposes the internal debugger.
class EngineDebugger extends Object:

  ## Clears all breakpoints.
  func clear_breakpoints() -> void: pass

  ## Starts a debug break in script execution, optionally specifying whether the program can continue based on `can_continue` and whether the break was due to a breakpoint.
  func debug(can_continue: bool = true, is_error_breakpoint: bool = false) -> void: pass

  ## Returns the current debug depth.
  func get_depth() -> int: pass

  ## Returns the number of lines that remain.
  func get_lines_left() -> int: pass

  ## Returns `true` if a capture with the given name is present otherwise `false`.
  func has_capture(name: StringName) -> bool: pass

  ## Returns `true` if a profiler with the given name is present otherwise `false`.
  func has_profiler(name: StringName) -> bool: pass

  ## Inserts a new breakpoint with the given `source` and `line`.
  func insert_breakpoint(line: int, source: StringName) -> void: pass

  ## Returns `true` if the debugger is active otherwise `false`.
  func is_active() -> bool: pass

  ## Returns `true` if the given `source` and `line` represent an existing breakpoint.
  func is_breakpoint(line: int, source: StringName) -> bool: pass

  ## Returns `true` if a profiler with the given name is present and active otherwise `false`.
  func is_profiling(name: StringName) -> bool: pass

  ## Returns `true` if the debugger is skipping breakpoints otherwise `false`.
  func is_skipping_breakpoints() -> bool: pass

  ## Forces a processing loop of debugger events. The purpose of this method is just processing events every now and then when the script might get too busy, so that bugs like infinite loops can be caught.
  func line_poll() -> void: pass

  ## Calls the `add` callable of the profiler with given `name` and `data`.
  func profiler_add_frame_data(name: StringName, data: Array) -> void: pass

  ## Calls the `toggle` callable of the profiler with given `name` and `arguments`. Enables/Disables the same profiler depending on `enable` argument.
  func profiler_enable(name: StringName, enable: bool, arguments: Array = []) -> void: pass

  ## Registers a message capture with given `name`. If `name` is "my_message" then messages starting with "my_message:" will be called with the given callable.
  func register_message_capture(name: StringName, callable: Callable) -> void: pass

  ## Registers a profiler with the given `name`. See `EngineProfiler` for more information.
  func register_profiler(name: StringName, profiler: EngineProfiler) -> void: pass

  ## Removes a breakpoint with the given `source` and `line`.
  func remove_breakpoint(line: int, source: StringName) -> void: pass

  ## Starts a debug break in script execution, optionally specifying whether the program can continue based on `can_continue` and whether the break was due to a breakpoint.
  func script_debug(language: ScriptLanguage, can_continue: bool = true, is_error_breakpoint: bool = false) -> void: pass

  ## Sends a message with given `message` and `data` array.
  func send_message(message: String, data: Array) -> void: pass

  ## Sets the current debugging depth.
  func set_depth(depth: int) -> void: pass

  ## Sets the current debugging lines that remain.
  func set_lines_left(lines: int) -> void: pass

  ## Unregisters the message capture with given `name`.
  func unregister_message_capture(name: StringName) -> void: pass

  ## Unregisters a profiler with given `name`.
  func unregister_profiler(name: StringName) -> void: pass
