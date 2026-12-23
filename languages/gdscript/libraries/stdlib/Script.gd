## A class stored as a resource.
class Script extends Resource:

  ## Returns `true` if the script can be instantiated.
  func can_instantiate() -> bool: pass

  ## Returns the script directly inherited by this script.
  func get_base_script() -> Script: pass

  ## Returns the class name associated with the script, if there is one. Returns an empty string otherwise.
  func get_global_name() -> StringName: pass

  ## Returns the script's base type.
  func get_instance_base_type() -> StringName: pass

  ## Returns the default value of the specified property.
  func get_property_default_value(property: StringName) -> Variant: pass

  ## Returns a `Dictionary` mapping method names to their RPC configuration defined by this script.
  func get_rpc_config() -> Variant: pass

  ## Returns a dictionary containing constant names and their values.
  func get_script_constant_map() -> Dictionary: pass

  ## Returns the list of methods in this `Script`.
  func get_script_method_list() -> Dictionary[]: pass

  ## Returns the list of properties in this `Script`.
  func get_script_property_list() -> Dictionary[]: pass

  ## Returns the list of signals defined in this `Script`.
  func get_script_signal_list() -> Dictionary[]: pass

  ## Returns `true` if the script, or a base class, defines a method with the given name.
  func has_script_method(method_name: StringName) -> bool: pass

  ## Returns `true` if the script, or a base class, defines a signal with the given name.
  func has_script_signal(signal_name: StringName) -> bool: pass

  ## Returns `true` if the script contains non-empty source code.
  func has_source_code() -> bool: pass

  ## Returns `true` if `base_object` is an instance of this script.
  func instance_has(base_object: Object) -> bool: pass

  ## Returns `true` if the script is an abstract script. An abstract script does not have a constructor and cannot be instantiated.
  func is_abstract() -> bool: pass

  ## Returns `true` if the script is a tool script. A tool script can run in the editor.
  func is_tool() -> bool: pass

  ## Reloads the script's class implementation. Returns an error code.
  func reload(keep_state: bool = false) -> int: pass

  ## The script source code or an empty string if source code is not available. When set, does not reload the class implementation automatically.
  var source_code: String
