## A built-in type representing a signal of an `Object`.
class Signal:

  ## Connects this signal to the specified `callable`. Optional `flags` can be also added to configure the connection's behavior (see `Object.ConnectFlags` constants). You can provide additional arguments to the connected `callable` by using `Callable.bind`. Returns `OK` if the signal was successfully connected, or `ERR_INVALID_PARAMETER` if the `Callable` is null or invalid.
  func connect(callable: Callable, flags: int = 0) -> int: pass

  ## Disconnects this signal from the specified `Callable`. If the connection does not exist, prints an error. Use `is_connected` to make sure that the connection exists.
  func disconnect(callable: Callable) -> void: pass

  ## Emits this signal. All `Callable`s connected to this signal will be triggered. This method supports a variable number of arguments, so parameters can be passed as a comma separated list.
  func emit(...) -> void: pass

  ## Returns an `Array` of connections for this signal. Each connection is represented as a `Dictionary` that contains three entries:
  func get_connections() -> Array: pass

  ## Returns the name of this signal.
  func get_name() -> StringName: pass

  ## Returns the object emitting this signal.
  func get_object() -> Object: pass

  ## Returns the ID of the object emitting this signal (see `Object.get_instance_id`).
  func get_object_id() -> int: pass

  ## Returns `true` if any `Callable` is connected to this signal.
  func has_connections() -> bool: pass

  ## Returns `true` if the specified `Callable` is connected to this signal.
  func is_connected(callable: Callable) -> bool: pass

  ## Returns `true` if this `Signal` has no object and the signal name is empty. Equivalent to `signal == Signal()`.
  func is_null() -> bool: pass
