## A singleton for managing `NavigationServer3D` implementations.
class NavigationServer3DManager extends Object:

  ## Registers a `NavigationServer3D` implementation by passing a `name` and a `Callable` that returns a `NavigationServer3D` object.
  func register_server(name: String, create_callback: Callable) -> void: pass

  ## Sets the default `NavigationServer3D` implementation to the one identified by `name`, if `priority` is greater than the priority of the current default implementation.
  func set_default_server(name: String, priority: int) -> void: pass
