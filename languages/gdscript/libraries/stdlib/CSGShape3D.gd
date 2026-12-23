## The CSG base class.
class CSGShape3D extends GeometryInstance3D:

  ## Returns a baked physics `ConcavePolygonShape3D` of this node's CSG operation result. Returns an empty shape if the node is not a CSG root node or has no valid geometry.
  func bake_collision_shape() -> ConcavePolygonShape3D: pass

  ## Returns a baked static `ArrayMesh` of this node's CSG operation result. Materials from involved CSG nodes are added as extra mesh surfaces. Returns an empty mesh if the node is not a CSG root node or has no valid geometry.
  static func bake_static_mesh() -> ArrayMesh: pass

  ## Returns whether or not the specified layer of the `collision_layer` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_layer_value(layer_number: int) -> bool: pass

  ## Returns whether or not the specified layer of the `collision_mask` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_mask_value(layer_number: int) -> bool: pass

  ## Returns an `Array` with two elements, the first is the `Transform3D` of this node and the second is the root `Mesh` of this node. Only works when this node is the root shape.
  func get_meshes() -> Array: pass

  ## Returns `true` if this is a root shape and is thus the object that is rendered.
  func is_root_shape() -> bool: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_layer`, given a `layer_number` between 1 and 32.
  func set_collision_layer_value(layer_number: int, value: bool) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_mask`, given a `layer_number` between 1 and 32.
  func set_collision_mask_value(layer_number: int, value: bool) -> void: pass

  ## Enables automatic smoothing. This overrides any smoothing on the CSG node and instead uses `smoothing_angle` to calculate normals based on the angle between faces.
  var autosmooth: bool

  ## Calculate tangents for the CSG shape which allows the use of normal and height maps. This is only applied on the root shape, this setting is ignored on any child. Setting this to `false` can speed up shape generation slightly.
  var calculate_tangents: bool

  ## The physics layers this area is in.
  var collision_layer: int

  ## The physics layers this CSG shape scans for collisions. Only effective if `use_collision` is `true`. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## The priority used to solve colliding when occurring penetration. Only effective if `use_collision` is `true`. The higher the priority is, the lower the penetration into the object will be. This can for example be used to prevent the player from breaking through the boundaries of a level.
  var collision_priority: float

  ## The operation that is performed on this shape. This is ignored for the first CSG child node as the operation is between this node and the previous child of this nodes parent.
  var operation: int

  ## When autosmooth is enabled, faces with an angle between them greater than this will be smoothed, while faces with a smaller angle will remain sharp.
  var smoothing_angle: float

  ## This property does nothing.
  var snap: float

  ## Adds a collision shape to the physics engine for our CSG shape. This will always act like a static body. Note that the collision shape is still active even if the CSG shape itself is hidden. See also `collision_mask` and `collision_priority`.
  var use_collision: bool

  ## Geometry of both primitives is merged, intersecting geometry is removed.
  const OPERATION_UNION = 0

  ## Only intersecting geometry remains, the rest is removed.
  const OPERATION_INTERSECTION = 1

  ## The second shape is subtracted from the first, leaving a dent with its shape.
  const OPERATION_SUBTRACTION = 2
