## A singleton for managing `PhysicsServer2D` implementations.
class PhysicsServer2DManager extends Object:

  ## Register a `PhysicsServer2D` implementation by passing a `name` and a `Callable` that returns a `PhysicsServer2D` object.
  func register_server(name: String, create_callback: Callable) -> void: pass

  ## Set the default `PhysicsServer2D` implementation to the one identified by `name`, if `priority` is greater than the priority of the current default implementation.
  func set_default_server(name: String, priority: int) -> void: pass
