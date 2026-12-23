## A region of 2D space that detects other `CollisionObject2D`s entering or exiting it.
class Area2D extends CollisionObject2D:

  ## Returns a list of intersecting `Area2D`s. The overlapping area's `CollisionObject2D.collision_layer` must be part of this area's `CollisionObject2D.collision_mask` in order to be detected.
  func get_overlapping_areas() -> Area2D[]: pass

  ## Returns a list of intersecting `PhysicsBody2D`s and `TileMap`s. The overlapping body's `CollisionObject2D.collision_layer` must be part of this area's `CollisionObject2D.collision_mask` in order to be detected.
  func get_overlapping_bodies() -> Node2D[]: pass

  ## Returns `true` if intersecting any `Area2D`s, otherwise returns `false`. The overlapping area's `CollisionObject2D.collision_layer` must be part of this area's `CollisionObject2D.collision_mask` in order to be detected.
  func has_overlapping_areas() -> bool: pass

  ## Returns `true` if intersecting any `PhysicsBody2D`s or `TileMap`s, otherwise returns `false`. The overlapping body's `CollisionObject2D.collision_layer` must be part of this area's `CollisionObject2D.collision_mask` in order to be detected.
  func has_overlapping_bodies() -> bool: pass

  ## Returns `true` if the given `Area2D` intersects or overlaps this `Area2D`, `false` otherwise.
  func overlaps_area(area: Node) -> bool: pass

  ## Returns `true` if the given physics body intersects or overlaps this `Area2D`, `false` otherwise.
  func overlaps_body(body: Node) -> bool: pass

  ## Emitted when the received `area` enters this area. Requires `monitoring` to be set to `true`.
  signal area_entered(area: Area2D)

  ## Emitted when the received `area` exits this area. Requires `monitoring` to be set to `true`.
  signal area_exited(area: Area2D)

  ## Emitted when a `Shape2D` of the received `area` enters a shape of this area. Requires `monitoring` to be set to `true`.
  signal area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int)

  ## Emitted when a `Shape2D` of the received `area` exits a shape of this area. Requires `monitoring` to be set to `true`.
  signal area_shape_exited(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int)

  ## Emitted when the received `body` enters this area. `body` can be a `PhysicsBody2D` or a `TileMap`. `TileMap`s are detected if their `TileSet` has collision shapes configured. Requires `monitoring` to be set to `true`.
  signal body_entered(body: Node2D)

  ## Emitted when the received `body` exits this area. `body` can be a `PhysicsBody2D` or a `TileMap`. `TileMap`s are detected if their `TileSet` has collision shapes configured. Requires `monitoring` to be set to `true`.
  signal body_exited(body: Node2D)

  ## Emitted when a `Shape2D` of the received `body` enters a shape of this area. `body` can be a `PhysicsBody2D` or a `TileMap`. `TileMap`s are detected if their `TileSet` has collision shapes configured. Requires `monitoring` to be set to `true`.
  signal body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int)

  ## Emitted when a `Shape2D` of the received `body` exits a shape of this area. `body` can be a `PhysicsBody2D` or a `TileMap`. `TileMap`s are detected if their `TileSet` has collision shapes configured. Requires `monitoring` to be set to `true`.
  signal body_shape_exited(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int)

  ## The rate at which objects stop spinning in this area. Represents the angular velocity lost per second.
  var angular_damp: float

  ## Override mode for angular damping calculations within this area.
  var angular_damp_space_override: int

  ## The name of the area's audio bus.
  var audio_bus_name: StringName

  ## If `true`, the area's audio bus overrides the default audio bus.
  var audio_bus_override: bool

  ## The area's gravity intensity (in pixels per second squared). This value multiplies the gravity direction. This is useful to alter the force of gravity without altering its direction.
  var gravity: float

  ## The area's gravity vector (not normalized).
  var gravity_direction: Vector2

  ## If `true`, gravity is calculated from a point (set via `gravity_point_center`). See also `gravity_space_override`.
  var gravity_point: bool

  ## If gravity is a point (see `gravity_point`), this will be the point of attraction.
  var gravity_point_center: Vector2

  ## The distance at which the gravity strength is equal to `gravity`. For example, on a planet 100 pixels in radius with a surface gravity of 4.0 px/s², set the `gravity` to 4.0 and the unit distance to 100.0. The gravity will have falloff according to the inverse square law, so in the example, at 200 pixels from the center the gravity will be 1.0 px/s² (twice the distance, 1/4th the gravity), at 50 pixels it will be 16.0 px/s² (half the distance, 4× the gravity), and so on.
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

  ## The area's priority. Higher priority areas are processed first. The `World2D`'s physics is always processed last, after all areas.
  var priority: int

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
