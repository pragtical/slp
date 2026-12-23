## Camera node, displays from a point of view.
class Camera3D extends Node3D:

  ## If this is the current camera, remove it from being current. If `enable_next` is `true`, request to make the next camera current, if any.
  func clear_current(enable_next: bool = true) -> void: pass

  ## Returns the projection matrix that this camera uses to render to its associated viewport. The camera must be part of the scene tree to function.
  func get_camera_projection() -> Projection: pass

  ## Returns the camera's RID from the `RenderingServer`.
  func get_camera_rid() -> RID: pass

  ## Returns the transform of the camera plus the vertical (`v_offset`) and horizontal (`h_offset`) offsets; and any other adjustments made to the position and orientation of the camera by subclassed cameras such as `XRCamera3D`.
  func get_camera_transform() -> Transform3D: pass

  ## Returns whether or not the specified layer of the `cull_mask` is enabled, given a `layer_number` between 1 and 20.
  func get_cull_mask_value(layer_number: int) -> bool: pass

  ## Returns the camera's frustum planes in world space units as an array of `Plane`s in the following order: near, far, left, top, right, bottom. Not to be confused with `frustum_offset`.
  func get_frustum() -> Plane[]: pass

  ## Returns the RID of a pyramid shape encompassing the camera's view frustum, ignoring the camera's near plane. The tip of the pyramid represents the position of the camera.
  func get_pyramid_shape_rid() -> RID: pass

  ## Returns `true` if the given position is behind the camera (the blue part of the linked diagram). [url=https://raw.githubusercontent.com/godotengine/godot-docs/master/img/camera3d_position_frustum.png]See this diagram[/url] for an overview of position query methods.
  func is_position_behind(world_point: Vector3) -> bool: pass

  ## Returns `true` if the given position is inside the camera's frustum (the green part of the linked diagram). [url=https://raw.githubusercontent.com/godotengine/godot-docs/master/img/camera3d_position_frustum.png]See this diagram[/url] for an overview of position query methods.
  func is_position_in_frustum(world_point: Vector3) -> bool: pass

  ## Makes this camera the current camera for the `Viewport` (see class description). If the camera node is outside the scene tree, it will attempt to become current once it's added.
  func make_current() -> void: pass

  ## Returns a normal vector from the screen point location directed along the camera. Orthogonal cameras are normalized. Perspective cameras account for perspective, screen width/height, etc.
  func project_local_ray_normal(screen_point: Vector2) -> Vector3: pass

  ## Returns the 3D point in world space that maps to the given 2D coordinate in the `Viewport` rectangle on a plane that is the given `z_depth` distance into the scene away from the camera.
  func project_position(screen_point: Vector2, z_depth: float) -> Vector3: pass

  ## Returns a normal vector in world space, that is the result of projecting a point on the `Viewport` rectangle by the inverse camera projection. This is useful for casting rays in the form of (origin, normal) for object intersection or picking.
  func project_ray_normal(screen_point: Vector2) -> Vector3: pass

  ## Returns a 3D position in world space, that is the result of projecting a point on the `Viewport` rectangle by the inverse camera projection. This is useful for casting rays in the form of (origin, normal) for object intersection or picking.
  func project_ray_origin(screen_point: Vector2) -> Vector3: pass

  ## Based on `value`, enables or disables the specified layer in the `cull_mask`, given a `layer_number` between 1 and 20.
  func set_cull_mask_value(layer_number: int, value: bool) -> void: pass

  ## Sets the camera projection to frustum mode (see `PROJECTION_FRUSTUM`), by specifying a `size`, an `offset`, and the `z_near` and `z_far` clip planes in world space units. The `size` parameter represents the size of the near plane, either its width or height depending on the value of `keep_aspect`. See also `frustum_offset`.
  func set_frustum(size: float, offset: Vector2, z_near: float, z_far: float) -> void: pass

  ## Sets the camera projection to orthogonal mode (see `PROJECTION_ORTHOGONAL`), by specifying a `size`, and the `z_near` and `z_far` clip planes in world space units.
  func set_orthogonal(size: float, z_near: float, z_far: float) -> void: pass

  ## Sets the camera projection to perspective mode (see `PROJECTION_PERSPECTIVE`), by specifying a `fov` (field of view) angle in degrees, and the `z_near` and `z_far` clip planes in world space units.
  func set_perspective(fov: float, z_near: float, z_far: float) -> void: pass

  ## Returns the 2D coordinate in the `Viewport` rectangle that maps to the given 3D point in world space.
  func unproject_position(world_point: Vector3) -> Vector2: pass

  ## The `CameraAttributes` to use for this camera.
  var attributes: CameraAttributes

  ## The `Compositor` to use for this camera.
  var compositor: Compositor

  ## The culling mask that describes which `VisualInstance3D.layers` are rendered by this camera. By default, all 20 user-visible layers are rendered.
  var cull_mask: int

  ## If `true`, the ancestor `Viewport` is currently using this camera.
  var current: bool

  ## If not `DOPPLER_TRACKING_DISABLED`, this camera will simulate the [url=https://en.wikipedia.org/wiki/Doppler_effect]Doppler effect[/url] for objects changed in particular `_process` methods.
  var doppler_tracking: int

  ## The `Environment` to use for this camera.
  var environment: Environment

  ## The distance to the far culling boundary for this camera relative to its local Z axis. Higher values allow the camera to see further away, while decreasing `far` can improve performance if it results in objects being partially or fully culled.
  var far: float

  ## The camera's field of view (also known as FOV), as an angle in degrees. Only applicable in perspective mode. Since `keep_aspect` locks one axis, this property sets the field of view on the other axis.
  var fov: float

  ## The camera's frustum offset. This can be changed from the default to create "tilted frustum" effects such as [url=https://zdoom.org/wiki/Y-shearing]Y-shearing[/url].
  var frustum_offset: Vector2

  ## The horizontal (X) offset of the camera viewport.
  var h_offset: float

  ## The axis to lock during `fov`/`size` adjustments. Can be either `KEEP_WIDTH` or `KEEP_HEIGHT`.
  var keep_aspect: int

  ## The distance to the near culling boundary for this camera relative to its local Z axis. Lower values allow the camera to see objects more up close to its origin, at the cost of lower precision across the entire range. Values lower than the default can lead to increased Z-fighting.
  var near: float

  ## The camera's projection mode. In `PROJECTION_PERSPECTIVE` mode, objects' Z distance from the camera's local space scales their perceived size.
  var projection: int

  ## The camera's size in meters measured as the diameter of the width or height, depending on `keep_aspect`. Only applicable in orthogonal and frustum modes.
  var size: float

  ## The vertical (Y) offset of the camera viewport.
  var v_offset: float

  ## Perspective projection. Objects on the screen becomes smaller when they are far away.
  const PROJECTION_PERSPECTIVE = 0

  ## Orthogonal projection, also known as orthographic projection. Objects remain the same size on the screen no matter how far away they are.
  const PROJECTION_ORTHOGONAL = 1

  ## Frustum projection. This mode allows adjusting `frustum_offset` to create "tilted frustum" effects.
  const PROJECTION_FRUSTUM = 2

  ## Preserves the horizontal aspect ratio; also known as Vert- scaling. This is usually the best option for projects running in portrait mode, as taller aspect ratios will benefit from a wider vertical FOV.
  const KEEP_WIDTH = 0

  ## Preserves the vertical aspect ratio; also known as Hor+ scaling. This is usually the best option for projects running in landscape mode, as wider aspect ratios will automatically benefit from a wider horizontal FOV.
  const KEEP_HEIGHT = 1

  ## Disables [url=https://en.wikipedia.org/wiki/Doppler_effect]Doppler effect[/url] simulation (default).
  const DOPPLER_TRACKING_DISABLED = 0

  ## Simulate [url=https://en.wikipedia.org/wiki/Doppler_effect]Doppler effect[/url] by tracking positions of objects that are changed in `_process`. Changes in the relative velocity of this camera compared to those objects affect how audio is perceived (changing the audio's `AudioStreamPlayer3D.pitch_scale`).
  const DOPPLER_TRACKING_IDLE_STEP = 1

  ## Simulate [url=https://en.wikipedia.org/wiki/Doppler_effect]Doppler effect[/url] by tracking positions of objects that are changed in `_physics_process`. Changes in the relative velocity of this camera compared to those objects affect how audio is perceived (changing the audio's `AudioStreamPlayer3D.pitch_scale`).
  const DOPPLER_TRACKING_PHYSICS_STEP = 2
