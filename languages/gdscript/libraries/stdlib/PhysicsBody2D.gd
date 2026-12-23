## Abstract base class for 2D game objects affected by physics.
class PhysicsBody2D extends CollisionObject2D:

  ## Adds a body to the list of bodies that this body can't collide with.
  func add_collision_exception_with(body: Node) -> void: pass

  ## Returns an array of nodes that were added as collision exceptions for this body.
  func get_collision_exceptions() -> PhysicsBody2D[]: pass

  ## Returns the gravity vector computed from all sources that can affect the body, including all gravity overrides from `Area2D` nodes and the global world gravity.
  func get_gravity() -> Vector2: pass

  ## Moves the body along the vector `motion`. In order to be frame rate independent in `Node._physics_process` or `Node._process`, `motion` should be computed using `delta`.
  func move_and_collide(motion: Vector2, test_only: bool = false, safe_margin: float = 0.08, recovery_as_collision: bool = false) -> KinematicCollision2D: pass

  ## Removes a body from the list of bodies that this body can't collide with.
  func remove_collision_exception_with(body: Node) -> void: pass

  ## Checks for collisions without moving the body. In order to be frame rate independent in `Node._physics_process` or `Node._process`, `motion` should be computed using `delta`.
  func test_move(from: Transform2D, motion: Vector2, collision: KinematicCollision2D = null, safe_margin: float = 0.08, recovery_as_collision: bool = false) -> bool: pass

  ## Overrides `CollisionObject2D.input_pickable` on `PhysicsBody2D`. Defaults to `false`.
  var input_pickable: bool
