## Represents an object from the Java Native Interface.
class JavaObject extends RefCounted:

  ## Returns the `JavaClass` that this object is an instance of.
  func get_java_class() -> JavaClass: pass

  ## Returns `true` if the given `method` name exists in the object's Java methods.
  func has_java_method(method: StringName) -> bool: pass
