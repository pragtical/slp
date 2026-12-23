## Implement the resource interface of a custom script, including its source, methods, exports and instance lifecycle.
class ScriptExtension extends Script:

  ## Required implementation of `Script.can_instantiate()`. Returns `true` if the script can be instantiated.
  func _can_instantiate() -> bool: pass
  ## Report whether this backend editor can reload from file when Godot queries `ScriptExtension`.
  func _editor_can_reload_from_file() -> bool: pass

  ## Required implementation of `Script.get_base_script()`. Returns the script directly inherited by this script.
  func _get_base_script() -> Script: pass
  ## Return the resource path to the icon representing this script class in the editor.
  func _get_class_icon_path() -> String: pass
  ## Return the constants requested by Godot from this `ScriptExtension` implementation.
  func _get_constants() -> Dictionary: pass
  ## Return the doc class name requested by Godot from this `ScriptExtension` implementation.
  func _get_doc_class_name() -> StringName: pass
  ## Return the documentation requested by Godot from this `ScriptExtension` implementation.
  func _get_documentation() -> Dictionary[]: pass

  ## Required implementation of `Script.get_global_name()`. Returns the class name associated with the script, if there is one. Returns an empty string otherwise.
  func _get_global_name() -> StringName: pass

  ## Required implementation of `Script.get_instance_base_type()`. Returns the script's base type.
  func _get_instance_base_type() -> StringName: pass
  ## Return the language requested by Godot from this `ScriptExtension` implementation.
  func _get_language() -> ScriptLanguage: pass
  ## Return the line at which the member is declared for editor navigation.
  func _get_member_line(member: StringName) -> int: pass
  ## Return the members requested by Godot from this `ScriptExtension` implementation.
  func _get_members() -> StringName[]: pass
  ## Return the method signature metadata, including arguments and return type, for the named script method.
  func _get_method_info(method: StringName) -> Dictionary: pass

  ## Required implementation of `Script.get_property_default_value()`. Returns the default value of the specified property.
  func _get_property_default_value(property: StringName) -> Variant: pass

  ## Required implementation of `Script.get_rpc_config()`. Returns a `Dictionary` mapping method names to their RPC configuration defined by this script.
  func _get_rpc_config() -> Variant: pass

  ## Return the expected argument count for the given `method`, or `null` if it can't be determined (which will then fall back to the default behavior).
  func _get_script_method_argument_count(method: StringName) -> Variant: pass

  ## Required implementation of `Script.get_script_method_list()`. Returns the list of methods in this `Script`.
  func _get_script_method_list() -> Dictionary[]: pass

  ## Required implementation of `Script.get_script_property_list()`. Returns the list of properties in this `Script`.
  func _get_script_property_list() -> Dictionary[]: pass

  ## Required implementation of `Script.get_script_signal_list()`. Returns the list of signals defined in this `Script`.
  func _get_script_signal_list() -> Dictionary[]: pass
  ## Return the source code requested by Godot from this `ScriptExtension` implementation.
  func _get_source_code() -> String: pass
  ## Report whether this backend has method when Godot queries `ScriptExtension`.
  func _has_method(method: StringName) -> bool: pass
  ## Report whether this backend has property default value when Godot queries `ScriptExtension`.
  func _has_property_default_value(property: StringName) -> bool: pass

  ## Required implementation of `Script.has_script_signal()`. Returns `true` if the script, or a base class, defines a signal with the given name.
  func _has_script_signal(signal: StringName) -> bool: pass

  ## Required implementation of `Script.has_source_code()`. Returns `true` if the script contains non-empty source code.
  func _has_source_code() -> bool: pass
  ## Report whether this backend has static method when Godot queries `ScriptExtension`.
  static func _has_static_method(method: StringName) -> bool: pass
  ## Report whether this backend inherits script when Godot queries `ScriptExtension`.
  func _inherits_script(script: Script) -> bool: pass
  ## Create the script instance bound to the supplied engine object.
  func _instance_create(for_object: Object) -> void*: pass

  ## Override for `Script.instance_has()`. Returns `true` if `base_object` is an instance of this script.
  func _instance_has(object: Object) -> bool: pass

  ## Returns `true` if the script is an abstract script. Abstract scripts cannot be instantiated directly, instead other scripts should inherit them. Abstract scripts will be either unselectable or hidden in the Create New Node dialog (unselectable if there are non-abstract classes inheriting it, otherwise hidden).
  func _is_abstract() -> bool: pass
  ## Report whether this backend is placeholder fallback enabled when Godot queries `ScriptExtension`.
  func _is_placeholder_fallback_enabled() -> bool: pass

  ## Required implementation of `Script.is_tool()`. Returns `true` if the script is a tool script. A tool script can run in the editor.
  func _is_tool() -> bool: pass
  ## Report whether this backend is valid when Godot queries `ScriptExtension`.
  func _is_valid() -> bool: pass
  ## Engine callback for placeholder erased in `ScriptExtension`. Implement this hook in the backend to respond to the engine request.
  func _placeholder_erased(placeholder: void*) -> void: pass
  ## Engine callback for placeholder instance create in `ScriptExtension`. Provide the result as `void*`.
  func _placeholder_instance_create(for_object: Object) -> void*: pass

  ## Required implementation of `Script.reload()`. Reloads the script's class implementation. Returns an error code.
  func _reload(keep_state: bool) -> int: pass
  ## Engine callback for set source code in `ScriptExtension`. Implement this hook in the backend to respond to the engine request.
  func _set_source_code(code: String) -> void: pass
  ## Refresh exported property metadata after the script source changes so the inspector can rebuild its fields.
  func _update_exports() -> void: pass
