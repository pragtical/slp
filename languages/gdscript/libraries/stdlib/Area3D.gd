## A region of 3D space that detects other `CollisionObject3D`s entering or exiting it.
class Area3D extends CollisionObject3D:

  ## Returns a list of intersecting `Area3D`s. The overlapping area's `CollisionObject3D.collision_layer` must be part of this area's `CollisionObject3D.collision_mask` in order to be detected.
  func get_overlapping_areas() -> Area3D[]: pass

  ## Returns a list of intersecting `PhysicsBody3D`s, `SoftBody3D`s, and `GridMap`s. The overlapping body's `CollisionObject3D.collision_layer` must be part of this area's `CollisionObject3D.collision_mask` in order to be detected.
  func get_overlapping_bodies() -> Node3D[]: pass

  ## Returns `true` if intersecting any `Area3D`s, otherwise returns `false`. The overlapping area's `CollisionObject3D.collision_layer` must be part of this area's `CollisionObject3D.collision_mask` in order to be detected.
  func has_overlapping_areas() -> bool: pass

  ## Returns `true` if intersecting any `PhysicsBody3D`s, `SoftBody3D`s, or `GridMap`s, otherwise returns `false`. The overlapping body's `CollisionObject3D.collision_layer` must be part of this area's `CollisionObject3D.collision_mask` in order to be detected.
  func has_overlapping_bodies() -> bool: pass

  ## Returns `true` if the given `Area3D` intersects or overlaps this `Area3D`, `false` otherwise.
  func overlaps_area(area: Node) -> bool: pass

  ## Returns `true` if the given physics body intersects or overlaps this `Area3D`, `false` otherwise.
  func overlaps_body(body: Node) -> bool: pass

  ## Emitted when the received `area` enters this area. Requires `monitoring` to be set to `true`.
  signal area_entered(area: Area3D)

  ## Emitted when the received `area` exits this area. Requires `monitoring` to be set to `true`.
  signal area_exited(area: Area3D)

  ## Emitted when a `Shape3D` of the received `area` enters a shape of this area. Requires `monitoring` to be set to `true`.
  signal area_shape_entered(area_rid: RID, area: Area3D, area_shape_index: int, local_shape_index: int)

  ## Emitted when a `Shape3D` of the received `area` exits a shape of this area. Requires `monitoring` to be set to `true`.
  signal area_shape_exited(area_rid: RID, area: Area3D, area_shape_index: int, local_shape_index: int)

  ## Emitted when the received `body` enters this area. `body` can be a `PhysicsBody3D`, `SoftBody3D` or `GridMap`. `GridMap`s are detected if their `MeshLibrary` has collision shapes configured. Requires `monitoring` to be set to `true`.
  signal body_entered(body: Node3D)

  ## Emitted when the received `body` exits this area. `body` can be a `PhysicsBody3D`, `SoftBody3D` or `GridMap`. `GridMap`s are detected if their `MeshLibrary` has collision shapes configured. Requires `monitoring` to be set to `true`.
  signal body_exited(body: Node3D)

  ## Emitted when a `Shape3D` of the received `body` enters a shape of this area. `body` can be a `PhysicsBody3D`, `SoftBody3D` or `GridMap`. `GridMap`s are detected if their `MeshLibrary` has collision shapes configured. Requires `monitoring` to be set to `true`.
  signal body_shape_entered(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int)

  ## Emitted when a `Shape3D` of the received `body` exits a shape of this area. `body` can be a `PhysicsBody3D`, `SoftBody3D` or `GridMap`. `GridMap`s are detected if their `MeshLibrary` has collision shapes configured. Requires `monitoring` to be set to `true`.
  signal body_shape_exited(body_rid: RID, body: Node3D, body_shape_index: int, local_shape_index: int)

  ## The rate at which objects stop spinning in this area. Represents the angular velocity lost per second.
  var angular_damp: float

  ## Override mode for angular damping calculations within this area.
  var angular_damp_space_override: int

  ## The name of the area's audio bus.
  var audio_bus_name: StringName

  ## If `true`, the area's audio bus overrides the default audio bus.
  var audio_bus_override: bool

  ## The area's gravity intensity (in meters per second squared). This value multiplies the gravity direction. This is useful to alter the force of gravity without altering its direction.
  var gravity: float

  ## The area's gravity vector (not normalized).
  var gravity_direction: Vector3

  ## If `true`, gravity is calculated from a point (set via `gravity_point_center`). See also `gravity_space_override`.
  var gravity_point: bool

  ## If gravity is a point (see `gravity_point`), this will be the point of attraction.
  var gravity_point_center: Vector3

  ## The distance at which the gravity strength is equal to `gravity`. For example, on a planet 100 meters in radius with a surface gravity of 4.0 m/s², set the `gravity` to 4.0 and the unit distance to 100.0. The gravity will have falloff according to the inverse square law, so in the example, at 200 meters from the center the gravity will be 1.0 m/s² (twice the distance, 1/4th the gravity), at 50 meters it will be 16.0 m/s² (half the distance, 4× the gravity), and so on.
  var gravity_point_unit_distance: float

  ## Override mode for gravity calculations within this area.
  var gravity_space_override: int

  ## The rate at which objects stop moving in this area. Represents the linear velocity lost per second.
  var linear_damp: float

  ## Override mode for linear damping calculations within this area.
  var linear_damp_space_override: int

  ## If `true`, other monitoring areas can detect this area.
  var monitorable: bool

  ## If `true`, the area detects bodies or areas entering and exiting it.
  var monitoring: bool

  ## The area's priority. Higher priority areas are processed first. The `World3D`'s physics is always processed last, after all areas.
  var priority: int

  ## The degree to which this area applies reverb to its associated audio. Ranges from `0` to `1` with `0.1` precision.
  var reverb_bus_amount: float

  ## If `true`, the area applies reverb to its associated audio.
  var reverb_bus_enabled: bool

  ## The name of the reverb bus to use for this area's associated audio.
  var reverb_bus_name: StringName

  ## The degree to which this area's reverb is a uniform effect. Ranges from `0` to `1` with `0.1` precision.
  var reverb_bus_uniformity: float

  ## The exponential rate at which wind force decreases with distance from its origin.
  var wind_attenuation_factor: float

  ## The magnitude of area-specific wind force.
  var wind_force_magnitude: float

  ## The `Node3D` which is used to specify the direction and origin of an area-specific wind force. The direction is opposite to the z-axis of the `Node3D`'s local transform, and its origin is the origin of the `Node3D`'s local transform.
  var wind_source_path: NodePath

  ## This area does not affect gravity/damping.
  const SPACE_OVERRIDE_DISABLED = 0

  ## This area adds its gravity/damping values to whatever has been calculated so far (in `priority` order).
  const SPACE_OVERRIDE_COMBINE = 1

  ## This area adds its gravity/damping values to whatever has been calculated so far (in `priority` order), ignoring any lower priority areas.
  const SPACE_OVERRIDE_COMBINE_REPLACE = 2

  ## This area replaces any gravity/damping, even the defaults, ignoring any lower priority areas.
  const SPACE_OVERRIDE_REPLACE = 3

  ## This area replaces any gravity/damping calculated so far (in `priority` order), but keeps calculating the rest of the areas.
  const SPACE_OVERRIDE_REPLACE_COMBINE = 4
