## A 4×4 matrix for 3D projective transformations.
class Projection:

  ## Creates a new `Projection` that projects positions from a depth range of `-1` to `1` to one that ranges from `0` to `1`, and flips the projected positions vertically, according to `flip_y`.
  static func create_depth_correction(flip_y: bool) -> Projection: pass

  ## Creates a new `Projection` that scales a given projection to fit around a given `AABB` in projection space.
  static func create_fit_aabb(aabb: AABB) -> Projection: pass

  ## Creates a new `Projection` for projecting positions onto a head-mounted display with the given X:Y aspect ratio, distance between eyes, display width, distance to lens, oversampling factor, and depth clipping planes.
  static func create_for_hmd(eye: int, aspect: float, intraocular_dist: float, display_width: float, display_to_lens: float, oversample: float, z_near: float, z_far: float) -> Projection: pass

  ## Creates a new `Projection` that projects positions in a frustum with the given clipping planes.
  static func create_frustum(left: float, right: float, bottom: float, top: float, z_near: float, z_far: float) -> Projection: pass

  ## Creates a new `Projection` that projects positions in a frustum with the given size, X:Y aspect ratio, offset, and clipping planes.
  static func create_frustum_aspect(size: float, aspect: float, offset: Vector2, z_near: float, z_far: float, flip_fov: bool = false) -> Projection: pass

  ## Creates a new `Projection` that projects positions into the given `Rect2`.
  static func create_light_atlas_rect(rect: Rect2) -> Projection: pass

  ## Creates a new `Projection` that projects positions using an orthogonal projection with the given clipping planes.
  static func create_orthogonal(left: float, right: float, bottom: float, top: float, z_near: float, z_far: float) -> Projection: pass

  ## Creates a new `Projection` that projects positions using an orthogonal projection with the given size, X:Y aspect ratio, and clipping planes.
  static func create_orthogonal_aspect(size: float, aspect: float, z_near: float, z_far: float, flip_fov: bool = false) -> Projection: pass

  ## Creates a new `Projection` that projects positions using a perspective projection with the given Y-axis field of view (in degrees), X:Y aspect ratio, and clipping planes.
  static func create_perspective(fovy: float, aspect: float, z_near: float, z_far: float, flip_fov: bool = false) -> Projection: pass

  ## Creates a new `Projection` that projects positions using a perspective projection with the given Y-axis field of view (in degrees), X:Y aspect ratio, and clipping distances. The projection is adjusted for a head-mounted display with the given distance between eyes and distance to a point that can be focused on.
  static func create_perspective_hmd(fovy: float, aspect: float, z_near: float, z_far: float, flip_fov: bool, eye: int, intraocular_dist: float, convergence_dist: float) -> Projection: pass

  ## Returns a scalar value that is the signed factor by which areas are scaled by this matrix. If the sign is negative, the matrix flips the orientation of the area.
  func determinant() -> float: pass

  ## Returns a copy of this `Projection` with the signs of the values of the Y column flipped.
  func flipped_y() -> Projection: pass

  ## Returns the X:Y aspect ratio of this `Projection`'s viewport.
  func get_aspect() -> float: pass

  ## Returns the dimensions of the far clipping plane of the projection, divided by two.
  func get_far_plane_half_extents() -> Vector2: pass

  ## Returns the horizontal field of view of the projection (in degrees).
  func get_fov() -> float: pass

  ## Returns the vertical field of view of the projection (in degrees) associated with the given horizontal field of view (in degrees) and aspect ratio.
  static func get_fovy(fovx: float, aspect: float) -> float: pass

  ## Returns the factor by which the visible level of detail is scaled by this `Projection`.
  func get_lod_multiplier() -> float: pass

  ## Returns `for_pixel_width` divided by the viewport's width measured in meters on the near plane, after this `Projection` is applied.
  func get_pixels_per_meter(for_pixel_width: int) -> int: pass

  ## Returns the clipping plane of this `Projection` whose index is given by `plane`.
  func get_projection_plane(plane: int) -> Plane: pass

  ## Returns the dimensions of the viewport plane that this `Projection` projects positions onto, divided by two.
  func get_viewport_half_extents() -> Vector2: pass

  ## Returns the distance for this `Projection` beyond which positions are clipped.
  func get_z_far() -> float: pass

  ## Returns the distance for this `Projection` before which positions are clipped.
  func get_z_near() -> float: pass

  ## Returns a `Projection` that performs the inverse of this `Projection`'s projective transformation.
  func inverse() -> Projection: pass

  ## Returns `true` if this `Projection` performs an orthogonal projection.
  func is_orthogonal() -> bool: pass

  ## Returns a `Projection` with the X and Y values from the given `Vector2` added to the first and second values of the final column respectively.
  func jitter_offseted(offset: Vector2) -> Projection: pass

  ## Returns a `Projection` with the near clipping distance adjusted to be `new_znear`.
  func perspective_znear_adjusted(new_znear: float) -> Projection: pass

  ## The projection matrix's W vector (column 3). Equivalent to array index `3`.
  var w: Vector4

  ## The projection matrix's X vector (column 0). Equivalent to array index `0`.
  var x: Vector4

  ## The projection matrix's Y vector (column 1). Equivalent to array index `1`.
  var y: Vector4

  ## The projection matrix's Z vector (column 2). Equivalent to array index `2`.
  var z: Vector4

  ## The index value of the projection's near clipping plane.
  const PLANE_NEAR = 0

  ## The index value of the projection's far clipping plane.
  const PLANE_FAR = 1

  ## The index value of the projection's left clipping plane.
  const PLANE_LEFT = 2

  ## The index value of the projection's top clipping plane.
  const PLANE_TOP = 3

  ## The index value of the projection's right clipping plane.
  const PLANE_RIGHT = 4

  ## The index value of the projection bottom clipping plane.
  const PLANE_BOTTOM = 5

  ## A `Projection` with no transformation defined. When applied to other data structures, no transformation is performed.
  const IDENTITY = Projection(1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1)

  ## A `Projection` with all values initialized to 0. When applied to other data structures, they will be zeroed.
  const ZERO = Projection(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
