## A built-in type representing a method or a standalone function.
class Callable:

  ## Returns a copy of this `Callable` with one or more arguments bound. When called, the bound arguments are passed after the arguments supplied by `call`. See also `unbind`.
  func bind(...) -> Callable: pass

  ## Returns a copy of this `Callable` with one or more arguments bound, reading them from an array. When called, the bound arguments are passed after the arguments supplied by `call`. See also `unbind`.
  func bindv(arguments: Array) -> Callable: pass

  ## Calls the method represented by this `Callable`. Arguments can be passed and should match the method's signature.
  func call(...) -> Variant: pass

  ## Calls the method represented by this `Callable` in deferred mode, i.e. at the end of the current frame. Arguments can be passed and should match the method's signature.
  func call_deferred(...) -> void: pass

  ## Calls the method represented by this `Callable`. Unlike `call`, this method expects all arguments to be contained inside the `arguments` `Array`.
  func callv(arguments: Array) -> Variant: pass

  ## Creates a new `Callable` for the method named `method` in the specified `variant`. To represent a method of a built-in `Variant` type, a custom callable is used (see `is_custom`). If `variant` is `Object`, then a standard callable will be created instead.
  static func create(variant: Variant, method: StringName) -> Callable: pass

  ## Returns the total number of arguments this `Callable` should take, including optional arguments. This means that any arguments bound with `bind` are subtracted from the result, and any arguments unbound with `unbind` are added to the result.
  func get_argument_count() -> int: pass

  ## Returns the array of arguments bound via successive `bind` or `unbind` calls. These arguments will be added after the arguments passed to the call, from which `get_unbound_arguments_count` arguments on the right have been previously excluded.
  func get_bound_arguments() -> Array: pass

  ## Returns the total amount of arguments bound via successive `bind` or `unbind` calls. This is the same as the size of the array returned by `get_bound_arguments`. See `get_bound_arguments` for details.
  func get_bound_arguments_count() -> int: pass

  ## Returns the name of the method represented by this `Callable`. If the callable is a GDScript lambda function, returns the function's name or `"<anonymous lambda>"`.
  func get_method() -> StringName: pass

  ## Returns the object on which this `Callable` is called.
  func get_object() -> Object: pass

  ## Returns the ID of this `Callable`'s object (see `Object.get_instance_id`).
  func get_object_id() -> int: pass

  ## Returns the total amount of arguments unbound via successive `bind` or `unbind` calls. See `get_bound_arguments` for details.
  func get_unbound_arguments_count() -> int: pass

  ## Returns the 32-bit hash value of this `Callable`'s object.
  func hash() -> int: pass

  ## Returns `true` if this `Callable` is a custom callable. Custom callables are used:
  func is_custom() -> bool: pass

  ## Returns `true` if this `Callable` has no target to call the method on. Equivalent to `callable == Callable()`.
  func is_null() -> bool: pass

  ## Returns `true` if this `Callable` is a standard callable. This method is the opposite of `is_custom`. Returns `false` if this callable is a lambda function.
  func is_standard() -> bool: pass

  ## Returns `true` if the callable's object exists and has a valid method name assigned, or is a custom callable.
  func is_valid() -> bool: pass

  ## Perform an RPC (Remote Procedure Call) on all connected peers. This is used for multiplayer and is normally not available, unless the function being called has been marked as RPC (using [annotation @GDScript.@rpc] or `Node.rpc_config`). Calling this method on unsupported functions will result in an error. See `Node.rpc`.
  func rpc(...) -> void: pass

  ## Perform an RPC (Remote Procedure Call) on a specific peer ID (see multiplayer documentation for reference). This is used for multiplayer and is normally not available unless the function being called has been marked as RPC (using [annotation @GDScript.@rpc] or `Node.rpc_config`). Calling this method on unsupported functions will result in an error. See `Node.rpc_id`.
  func rpc_id(peer_id: int, ...) -> void: pass

  ## Returns a copy of this `Callable` with a number of arguments unbound. In other words, when the new callable is called the last few arguments supplied by the user are ignored, according to `argcount`. The remaining arguments are passed to the callable. This allows to use the original callable in a context that attempts to pass more arguments than this callable can handle, e.g. a signal with a fixed number of arguments. See also `bind`.
  func unbind(argcount: int) -> Callable: pass
