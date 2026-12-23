## Provides access to the Java Native Interface.
class JavaClassWrapper extends Object:

  ## Creates a `JavaObject` implementing the given Java interfaces using the given `Object` as the implementation.
  func create_proxy(object: Object, interfaces: PackedStringArray) -> JavaObject: pass

  ## Creates a `JavaObject` implementing the Java Single Abstract Method (SAM) interface using the Godot `Callable` as the implementation.
  func create_sam_callback(sam_interface: String, callable: Callable) -> JavaObject: pass

  ## Returns the Java exception from the last call into a Java class. If there was no exception, it will return `null`.
  func get_exception() -> JavaObject: pass

  ## Wraps a class defined in Java, and returns it as a `JavaClass` `Object` type that Godot can interact with.
  func wrap(name: String) -> JavaClass: pass
