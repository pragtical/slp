## A class information repository.
class ClassDB extends Object:

  ## Returns `true` if objects can be instantiated from the specified `class`, otherwise returns `false`.
  func can_instantiate(class: StringName) -> bool: pass

  ## Calls a static method on a class.
  static func class_call_static(class: StringName, method: StringName, ...) -> Variant: pass

  ## Returns whether the specified `class` is available or not.
  func class_exists(class: StringName) -> bool: pass

  ## Returns the API type of the specified `class`.
  func class_get_api_type(class: StringName) -> int: pass

  ## Returns an array with all the keys in `enum` of `class` or its ancestry.
  func class_get_enum_constants(class: StringName, enum: StringName, no_inheritance: bool = false) -> PackedStringArray: pass

  ## Returns an array with all the enums of `class` or its ancestry.
  func class_get_enum_list(class: StringName, no_inheritance: bool = false) -> PackedStringArray: pass

  ## Returns the value of the integer constant `name` of `class` or its ancestry. Always returns 0 when the constant could not be found.
  func class_get_integer_constant(class: StringName, name: StringName) -> int: pass

  ## Returns which enum the integer constant `name` of `class` or its ancestry belongs to.
  func class_get_integer_constant_enum(class: StringName, name: StringName, no_inheritance: bool = false) -> StringName: pass

  ## Returns an array with the names all the integer constants of `class` or its ancestry.
  func class_get_integer_constant_list(class: StringName, no_inheritance: bool = false) -> PackedStringArray: pass

  ## Returns the number of arguments of the method `method` of `class` or its ancestry if `no_inheritance` is `false`.
  func class_get_method_argument_count(class: StringName, method: StringName, no_inheritance: bool = false) -> int: pass

  ## Returns an array with all the methods of `class` or its ancestry if `no_inheritance` is `false`. Every element of the array is a `Dictionary` with the following keys: `args`, `default_args`, `flags`, `id`, `name`, `return: (class_name, hint, hint_string, name, type, usage)`.
  func class_get_method_list(class: StringName, no_inheritance: bool = false) -> Dictionary[]: pass

  ## Returns the value of `property` of `object` or its ancestry.
  func class_get_property(object: Object, property: StringName) -> Variant: pass

  ## Returns the default value of `property` of `class` or its ancestor classes.
  func class_get_property_default_value(class: StringName, property: StringName) -> Variant: pass

  ## Returns the getter method name of `property` of `class`.
  func class_get_property_getter(class: StringName, property: StringName) -> StringName: pass

  ## Returns an array with all the properties of `class` or its ancestry if `no_inheritance` is `false`.
  func class_get_property_list(class: StringName, no_inheritance: bool = false) -> Dictionary[]: pass

  ## Returns the setter method name of `property` of `class`.
  func class_get_property_setter(class: StringName, property: StringName) -> StringName: pass

  ## Returns the `signal` data of `class` or its ancestry. The returned value is a `Dictionary` with the following keys: `args`, `default_args`, `flags`, `id`, `name`, `return: (class_name, hint, hint_string, name, type, usage)`.
  func class_get_signal(class: StringName, signal: StringName) -> Dictionary: pass

  ## Returns an array with all the signals of `class` or its ancestry if `no_inheritance` is `false`. Every element of the array is a `Dictionary` as described in `class_get_signal`.
  func class_get_signal_list(class: StringName, no_inheritance: bool = false) -> Dictionary[]: pass

  ## Returns whether `class` or its ancestry has an enum called `name` or not.
  func class_has_enum(class: StringName, name: StringName, no_inheritance: bool = false) -> bool: pass

  ## Returns whether `class` or its ancestry has an integer constant called `name` or not.
  func class_has_integer_constant(class: StringName, name: StringName) -> bool: pass

  ## Returns whether `class` (or its ancestry if `no_inheritance` is `false`) has a method called `method` or not.
  func class_has_method(class: StringName, method: StringName, no_inheritance: bool = false) -> bool: pass

  ## Returns whether `class` or its ancestry has a signal called `signal` or not.
  func class_has_signal(class: StringName, signal: StringName) -> bool: pass

  ## Sets `property` value of `object` to `value`.
  func class_set_property(object: Object, property: StringName, value: Variant) -> int: pass

  ## Returns the names of all engine classes available.
  func get_class_list() -> PackedStringArray: pass

  ## Returns the names of all engine classes that directly or indirectly inherit from `class`.
  func get_inheriters_from_class(class: StringName) -> PackedStringArray: pass

  ## Returns the parent class of `class`.
  func get_parent_class(class: StringName) -> StringName: pass

  ## Creates an instance of `class`.
  func instantiate(class: StringName) -> Variant: pass

  ## Returns whether this `class` is enabled or not.
  func is_class_enabled(class: StringName) -> bool: pass

  ## Returns whether `class` (or its ancestor classes if `no_inheritance` is `false`) has an enum called `enum` that is a bitfield.
  func is_class_enum_bitfield(class: StringName, enum: StringName, no_inheritance: bool = false) -> bool: pass

  ## Returns whether this `class` is exposed or not.
  func is_class_exposed(class: StringName) -> bool: pass

  ## Returns whether `inherits` is an ancestor of `class` or not.
  func is_parent_class(class: StringName, inherits: StringName) -> bool: pass

  ## Native Core class type.
  const API_CORE = 0

  ## Native Editor class type.
  const API_EDITOR = 1

  ## GDExtension class type.
  const API_EXTENSION = 2

  ## GDExtension Editor class type.
  const API_EDITOR_EXTENSION = 3

  ## Unknown class type.
  const API_NONE = 4
