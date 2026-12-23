## Abstract base class for 3D game objects affected by physics.
class PhysicsBody3D extends CollisionObject3D:

  ## Adds a body to the list of bodies that this body can't collide with.
  func add_collision_exception_with(body: Node) -> void: pass

  ## Returns `true` if the specified linear or rotational `axis` is locked.
  func get_axis_lock(axis: int) -> bool: pass

  ## Returns an array of nodes that were added as collision exceptions for this body.
  func get_collision_exceptions() -> PhysicsBody3D[]: pass

  ## Returns the gravity vector computed from all sources that can affect the body, including all gravity overrides from `Area3D` nodes and the global world gravity.
  func get_gravity() -> Vector3: pass

  ## Moves the body along the vector `motion`. In order to be frame rate independent in `Node._physics_process` or `Node._process`, `motion` should be computed using `delta`.
  func move_and_collide(motion: Vector3, test_only: bool = false, safe_margin: float = 0.001, recovery_as_collision: bool = false, max_collisions: int = 1) -> KinematicCollision3D: pass

  ## Removes a body from the list of bodies that this body can't collide with.
  func remove_collision_exception_with(body: Node) -> void: pass

  ## Locks or unlocks the specified linear or rotational `axis` depending on the value of `lock`.
  func set_axis_lock(axis: int, lock: bool) -> void: pass

  ## Checks for collisions without moving the body. In order to be frame rate independent in `Node._physics_process` or `Node._process`, `motion` should be computed using `delta`.
  func test_move(from: Transform3D, motion: Vector3, collision: KinematicCollision3D = null, safe_margin: float = 0.001, recovery_as_collision: bool = false, max_collisions: int = 1) -> bool: pass

  ## Lock the body's rotation in the X axis.
  var axis_lock_angular_x: bool

  ## Lock the body's rotation in the Y axis.
  var axis_lock_angular_y: bool

  ## Lock the body's rotation in the Z axis.
  var axis_lock_angular_z: bool

  ## Lock the body's linear movement in the X axis.
  var axis_lock_linear_x: bool

  ## Lock the body's linear movement in the Y axis.
  var axis_lock_linear_y: bool

  ## Lock the body's linear movement in the Z axis.
  var axis_lock_linear_z: bool
