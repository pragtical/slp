## Represents a class from the Java Native Interface.
class JavaClass extends RefCounted:

  ## Returns the Java class name.
  func get_java_class_name() -> String: pass

  ## Returns the object's Java methods and their signatures as an `Array` of dictionaries, in the same format as `Object.get_method_list`.
  func get_java_method_list() -> Dictionary[]: pass

  ## Returns a `JavaClass` representing the Java parent class of this class.
  func get_java_parent_class() -> JavaClass: pass

  ## Returns `true` if the given `method` name exists in the object's Java methods.
  func has_java_method(method: StringName) -> bool: pass
