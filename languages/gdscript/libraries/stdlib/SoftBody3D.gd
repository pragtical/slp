## A deformable 3D physics mesh.
class SoftBody3D extends MeshInstance3D:

  ## Adds a body to the list of bodies that this body can't collide with.
  func add_collision_exception_with(body: Node) -> void: pass

  ## Distributes and applies a force to all points. A force is time dependent and meant to be applied every physics update.
  func apply_central_force(force: Vector3) -> void: pass

  ## Distributes and applies an impulse to all points.
  func apply_central_impulse(impulse: Vector3) -> void: pass

  ## Applies a force to a point. A force is time dependent and meant to be applied every physics update.
  func apply_force(point_index: int, force: Vector3) -> void: pass

  ## Applies an impulse to a point.
  func apply_impulse(point_index: int, impulse: Vector3) -> void: pass

  ## Returns an array of nodes that were added as collision exceptions for this body.
  func get_collision_exceptions() -> PhysicsBody3D[]: pass

  ## Returns whether or not the specified layer of the `collision_layer` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_layer_value(layer_number: int) -> bool: pass

  ## Returns whether or not the specified layer of the `collision_mask` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_mask_value(layer_number: int) -> bool: pass

  ## Returns the internal `RID` used by the `PhysicsServer3D` for this body.
  func get_physics_rid() -> RID: pass

  ## Returns local translation of a vertex in the surface array.
  func get_point_transform(point_index: int) -> Vector3: pass

  ## Returns `true` if vertex is set to pinned.
  func is_point_pinned(point_index: int) -> bool: pass

  ## Removes a body from the list of bodies that this body can't collide with.
  func remove_collision_exception_with(body: Node) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_layer`, given a `layer_number` between 1 and 32.
  func set_collision_layer_value(layer_number: int, value: bool) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_mask`, given a `layer_number` between 1 and 32.
  func set_collision_mask_value(layer_number: int, value: bool) -> void: pass

  ## Sets the pinned state of a surface vertex. When set to `true`, the optional `attachment_path` can define a `Node3D` the pinned vertex will be attached to.
  func set_point_pinned(point_index: int, pinned: bool, attachment_path: NodePath = NodePath(""), insert_at: int = -1) -> void: pass

  ## The physics layers this SoftBody3D is in. Collision objects can exist in one or more of 32 different layers. See also `collision_mask`.
  var collision_layer: int

  ## The physics layers this SoftBody3D scans. Collision objects can scan one or more of 32 different layers. See also `collision_layer`.
  var collision_mask: int

  ## The body's damping coefficient. Higher values will slow down the body more noticeably when forces are applied.
  var damping_coefficient: float

  ## Defines the behavior in physics when `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`.
  var disable_mode: int

  ## The body's drag coefficient. Higher values increase this body's air resistance.
  var drag_coefficient: float

  ## Higher values will result in a stiffer body, while lower values will increase the body's ability to bend. The value can be between `0.0` and `1.0` (inclusive).
  var linear_stiffness: float

  ## `NodePath` to a `CollisionObject3D` this SoftBody3D should avoid clipping.
  var parent_collision_ignore: NodePath

  ## The number of vertices (points) on the soft body mesh.
  var point_count: int

  ## The pressure coefficient of this soft body. Simulate pressure build-up from inside this body. Higher values increase the strength of this effect.
  var pressure_coefficient: float

  ## If `true`, the `SoftBody3D` will respond to `RayCast3D`s.
  var ray_pickable: bool

  ## Scales the rest lengths of `SoftBody3D`'s edge constraints. Positive values shrink the mesh, while negative values expand it. For example, a value of `0.1` shortens the edges of the mesh by 10%, while `-0.1` expands the edges by 10%.
  var shrinking_factor: float

  ## Increasing this value will improve the resulting simulation, but can affect performance. Use with care.
  var simulation_precision: int

  ## The SoftBody3D's mass.
  var total_mass: float

  ## When `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`, remove from the physics simulation to stop all physics interactions with this `SoftBody3D`.
  const DISABLE_MODE_REMOVE = 0

  ## When `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`, do not affect the physics simulation.
  const DISABLE_MODE_KEEP_ACTIVE = 1
