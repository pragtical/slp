## Base class for all other classes in the engine.
class Object:

  ## Override this method to customize the behavior of `get`. Should return the given `property`'s value, or `null` if the `property` should be handled normally.
  func _get(property: StringName) -> Variant: pass

  ## Override this method to provide a custom list of additional properties to handle by the engine.
  func _get_property_list() -> Dictionary[]: pass

  ## Called when the object's script is instantiated, oftentimes after the object is initialized in memory (through `Object.new()` in GDScript, or `new GodotObject` in C#). It can be also defined to take in parameters. This method is similar to a constructor in most programming languages.
  func _init() -> void: pass

  ## Returns the current iterable value. `iter` stores the iteration state, but unlike `_iter_init` and `_iter_next` the state is supposed to be read-only, so there is no `Array` wrapper.
  func _iter_get(iter: Variant) -> Variant: pass

  ## Initializes the iterator. `iter` stores the iteration state. Since GDScript does not support passing arguments by reference, a single-element array is used as a wrapper. This array should not be resized. Returns `true` so long as the iterator has not reached the end.
  func _iter_init(iter: Array) -> bool: pass

  ## Moves the iterator to the next iteration. `iter` stores the iteration state. Since GDScript does not support passing arguments by reference, a single-element array is used as a wrapper. This array should not be resized. Returns `true` so long as the iterator has not reached the end.
  func _iter_next(iter: Array) -> bool: pass

  ## Called when the object receives a notification, which can be identified in `what` by comparing it with a constant. See also `notification`.
  func _notification(what: int) -> void: pass

  ## Override this method to customize the given `property`'s revert behavior. Should return `true` if the `property` has a custom default value and is revertible in the Inspector dock. Use `_property_get_revert` to specify the `property`'s default value.
  func _property_can_revert(property: StringName) -> bool: pass

  ## Override this method to customize the given `property`'s revert behavior. Should return the default value for the `property`. If the default value differs from the `property`'s current value, a revert icon is displayed in the Inspector dock.
  func _property_get_revert(property: StringName) -> Variant: pass

  ## Override this method to customize the behavior of `set`. Should set the `property` to `value` and return `true`, or `false` if the `property` should be handled normally. The exact way to set the `property` is up to this method's implementation.
  func _set(property: StringName, value: Variant) -> bool: pass

  ## Override this method to customize the return value of `to_string`, and therefore the object's representation as a `String`.
  func _to_string() -> String: pass

  ## Override this method to customize existing properties. Every property info goes through this method, except properties added with `_get_property_list`. The dictionary contents is the same as in `_get_property_list`.
  func _validate_property(property: Dictionary) -> void: pass

  ## Adds a user-defined signal named `signal`. Optional arguments for the signal can be added as an `Array` of dictionaries, each defining a `name` `String` and a `type` `int` (see `Variant.Type`). See also `has_user_signal` and `remove_user_signal`.
  func add_user_signal(signal: String, arguments: Array = []) -> void: pass

  ## Calls the `method` on the object and returns the result. This method supports a variable number of arguments, so parameters can be passed as a comma separated list.
  func call(method: StringName, ...) -> Variant: pass

  ## Calls the `method` on the object during idle time. Always returns `null`, not the method's result.
  func call_deferred(method: StringName, ...) -> Variant: pass

  ## Calls the `method` on the object and returns the result. Unlike `call`, this method expects all parameters to be contained inside `arg_array`.
  func callv(method: StringName, arg_array: Array) -> Variant: pass

  ## Returns `true` if the object is allowed to translate messages with `tr` and `tr_n`. See also `set_message_translation`.
  func can_translate_messages() -> bool: pass

  ## If this method is called during `NOTIFICATION_PREDELETE`, this object will reject being freed and will remain allocated. This is mostly an internal function used for error handling to avoid the user from freeing objects when they are not intended to.
  func cancel_free() -> void: pass

  ## Connects a `signal` by name to a `callable`. Optional `flags` can be also added to configure the connection's behavior (see `ConnectFlags` constants). Returns `OK` if the signal was successfully connected, or `ERR_INVALID_PARAMETER` if the `Callable` is null, invalid, or if the signal doesn't exist on the object.
  func connect(signal: StringName, callable: Callable, flags: int = 0) -> int: pass

  ## Disconnects a `signal` by name from a given `callable`. If the connection does not exist, prints an error. Use `is_connected` to make sure that the connection exists.
  func disconnect(signal: StringName, callable: Callable) -> void: pass

  ## Emits the given `signal` by name. The signal must exist, so it should be a built-in signal of this class or one of its inherited classes, or a user-defined signal (see `add_user_signal`). This method supports a variable number of arguments, so parameters can be passed as a comma separated list.
  func emit_signal(signal: StringName, ...) -> int: pass

  ## Deletes the object from memory. Pre-existing references to the object become invalid, and any attempt to access them will result in a runtime error. Checking the references with [method @GlobalScope.is_instance_valid] will return `false`. This is equivalent to the `memdelete` function in GDExtension C++.
  func free() -> void: pass

  ## Returns the `Variant` value of the given `property`. If the `property` does not exist, this method returns `null`.
  func get(property: StringName) -> Variant: pass

  ## Returns the object's built-in class name, as a `String`. See also `is_class`.
  func get_class() -> String: pass

  ## Returns an `Array` of signal connections received by this object. Each connection is represented as a `Dictionary` that contains three entries:
  func get_incoming_connections() -> Dictionary[]: pass

  ## Gets the object's property indexed by the given `property_path`. The path should be a `NodePath` relative to the current object and can use the colon character (`:`) to access nested properties.
  func get_indexed(property_path: NodePath) -> Variant: pass

  ## Returns the object's unique instance ID. This ID can be saved in `EncodedObjectAsID`, and can be used to retrieve this object instance with [method @GlobalScope.instance_from_id].
  func get_instance_id() -> int: pass

  ## Returns the object's metadata value for the given entry `name`. If the entry does not exist, returns `default`. If `default` is `null`, an error is also generated.
  func get_meta(name: StringName, default: Variant = null) -> Variant: pass

  ## Returns the object's metadata entry names as an `Array` of `StringName`s.
  func get_meta_list() -> StringName[]: pass

  ## Returns the number of arguments of the given `method` by name.
  func get_method_argument_count(method: StringName) -> int: pass

  ## Returns this object's methods and their signatures as an `Array` of dictionaries. Each `Dictionary` contains the following entries:
  func get_method_list() -> Dictionary[]: pass

  ## Returns the object's property list as an `Array` of dictionaries. Each `Dictionary` contains the following entries:
  func get_property_list() -> Dictionary[]: pass

  ## Returns the object's `Script` instance, or `null` if no script is attached.
  func get_script() -> Variant: pass

  ## Returns an `Array` of connections for the given `signal` name. Each connection is represented as a `Dictionary` that contains three entries:
  func get_signal_connection_list(signal: StringName) -> Dictionary[]: pass

  ## Returns the list of existing signals as an `Array` of dictionaries.
  func get_signal_list() -> Dictionary[]: pass

  ## Returns the name of the translation domain used by `tr` and `tr_n`. See also `TranslationServer`.
  func get_translation_domain() -> StringName: pass

  ## Returns `true` if any connection exists on the given `signal` name.
  func has_connections(signal: StringName) -> bool: pass

  ## Returns `true` if a metadata entry is found with the given `name`. See also `get_meta`, `set_meta` and `remove_meta`.
  func has_meta(name: StringName) -> bool: pass

  ## Returns `true` if the given `method` name exists in the object.
  func has_method(method: StringName) -> bool: pass

  ## Returns `true` if the given `signal` name exists in the object.
  func has_signal(signal: StringName) -> bool: pass

  ## Returns `true` if the given user-defined `signal` name exists. Only signals added with `add_user_signal` are included. See also `remove_user_signal`.
  func has_user_signal(signal: StringName) -> bool: pass

  ## Returns `true` if the object is blocking its signals from being emitted. See `set_block_signals`.
  func is_blocking_signals() -> bool: pass

  ## Returns `true` if the object inherits from the given `class`. See also `get_class`.
  func is_class(class: StringName) -> bool: pass

  ## Returns `true` if a connection exists between the given `signal` name and `callable`.
  func is_connected(signal: StringName, callable: Callable) -> bool: pass

  ## Returns `true` if the methods `Node.queue_free` or `SceneTree.queue_delete` was called for the object.
  func is_queued_for_deletion() -> bool: pass

  ## Sends the given `what` notification to all classes inherited by the object, triggering calls to `_notification`, starting from the highest ancestor (the `Object` class) and going down to the object's script.
  func notification(what: int, reversed: bool = false) -> void: pass

  ## Emits the `property_list_changed` signal. This is mainly used to refresh the editor, so that the Inspector and editor plugins are properly updated.
  func notify_property_list_changed() -> void: pass

  ## Returns `true` if the given `property` has a custom default value. Use `property_get_revert` to get the `property`'s default value.
  func property_can_revert(property: StringName) -> bool: pass

  ## Returns the custom default value of the given `property`. Use `property_can_revert` to check if the `property` has a custom default value.
  func property_get_revert(property: StringName) -> Variant: pass

  ## Removes the given entry `name` from the object's metadata. See also `has_meta`, `get_meta` and `set_meta`.
  func remove_meta(name: StringName) -> void: pass

  ## Removes the given user signal `signal` from the object. See also `add_user_signal` and `has_user_signal`.
  func remove_user_signal(signal: StringName) -> void: pass

  ## Assigns `value` to the given `property`. If the property does not exist or the given `value`'s type doesn't match, nothing happens.
  func set(property: StringName, value: Variant) -> void: pass

  ## If set to `true`, the object becomes unable to emit signals. As such, `emit_signal` and signal connections will not work, until it is set to `false`.
  func set_block_signals(enable: bool) -> void: pass

  ## Assigns `value` to the given `property`, at the end of the current frame. This is equivalent to calling `set` through `call_deferred`.
  func set_deferred(property: StringName, value: Variant) -> void: pass

  ## Assigns a new `value` to the property identified by the `property_path`. The path should be a `NodePath` relative to this object, and can use the colon character (`:`) to access nested properties.
  func set_indexed(property_path: NodePath, value: Variant) -> void: pass

  ## If set to `true`, allows the object to translate messages with `tr` and `tr_n`. Enabled by default. See also `can_translate_messages`.
  func set_message_translation(enable: bool) -> void: pass

  ## Adds or changes the entry `name` inside the object's metadata. The metadata `value` can be any `Variant`, although some types cannot be serialized correctly.
  func set_meta(name: StringName, value: Variant) -> void: pass

  ## Attaches `script` to the object, and instantiates it. As a result, the script's `_init` is called. A `Script` is used to extend the object's functionality.
  func set_script(script: Variant) -> void: pass

  ## Sets the name of the translation domain used by `tr` and `tr_n`. See also `TranslationServer`.
  func set_translation_domain(domain: StringName) -> void: pass

  ## Returns a `String` representing the object. Defaults to `"<ClassName#RID>"`. Override `_to_string` to customize the string representation of the object.
  func to_string() -> String: pass

  ## Translates a `message`, using the translation catalogs configured in the Project Settings. Further `context` can be specified to help with the translation. Note that most `Control` nodes automatically translate their strings, so this method is mostly useful for formatted strings or custom drawn text.
  func tr(message: StringName, context: StringName = &"") -> String: pass

  ## Translates a `message` or `plural_message`, using the translation catalogs configured in the Project Settings. Further `context` can be specified to help with the translation.
  func tr_n(message: StringName, plural_message: StringName, n: int, context: StringName = &"") -> String: pass

  ## Emitted when `notify_property_list_changed` is called.
  signal property_list_changed()

  ## Emitted when the object's script is changed.
  signal script_changed()

  ## Notification received when the object is initialized, before its script is attached. Used internally.
  const NOTIFICATION_POSTINITIALIZE = 0

  ## Notification received when the object is about to be deleted. Can be used like destructors in object-oriented programming languages.
  const NOTIFICATION_PREDELETE = 1

  ## Notification received when the object finishes hot reloading. This notification is only sent for extensions classes and derived.
  const NOTIFICATION_EXTENSION_RELOADED = 2

  ## Deferred connections trigger their `Callable`s on idle time (at the end of the frame), rather than instantly.
  const CONNECT_DEFERRED = 1

  ## Persisting connections are stored when the object is serialized (such as when using `PackedScene.pack`). In the editor, connections created through the Signals dock are always persisting.
  const CONNECT_PERSIST = 2

  ## One-shot connections disconnect themselves after emission.
  const CONNECT_ONE_SHOT = 4

  ## Reference-counted connections can be assigned to the same `Callable` multiple times. Each disconnection decreases the internal counter. The signal fully disconnects only when the counter reaches 0.
  const CONNECT_REFERENCE_COUNTED = 8

  ## On signal emission, the source object is automatically appended after the original arguments of the signal, regardless of the connected `Callable`'s unbinds which affect only the original arguments of the signal (see `Callable.unbind`, `Callable.get_unbound_arguments_count`).
  const CONNECT_APPEND_SOURCE_OBJECT = 16
