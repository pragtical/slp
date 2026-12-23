## A singleton for managing `NavigationServer2D` implementations.
class NavigationServer2DManager extends Object:

  ## Registers a `NavigationServer2D` implementation by passing a `name` and a `Callable` that returns a `NavigationServer2D` object.
  func register_server(name: String, create_callback: Callable) -> void: pass

  ## Sets the default `NavigationServer2D` implementation to the one identified by `name`, if `priority` is greater than the priority of the current default implementation.
  func set_default_server(name: String, priority: int) -> void: pass
