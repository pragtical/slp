## Provides high-performance drawing of a mesh multiple times using GPU instancing.
class MultiMesh extends Resource:

  ## Returns the visibility axis-aligned bounding box in local space.
  func get_aabb() -> AABB: pass

  ## Gets a specific instance's color multiplier.
  func get_instance_color(instance: int) -> Color: pass

  ## Returns the custom data that has been set for a specific instance.
  func get_instance_custom_data(instance: int) -> Color: pass

  ## Returns the `Transform3D` of a specific instance.
  func get_instance_transform(instance: int) -> Transform3D: pass

  ## Returns the `Transform2D` of a specific instance.
  func get_instance_transform_2d(instance: int) -> Transform2D: pass

  ## When using physics interpolation, this function allows you to prevent interpolation on an instance in the current physics tick.
  func reset_instance_physics_interpolation(instance: int) -> void: pass

  ## When using physics interpolation, this function allows you to prevent interpolation for all instances in the current physics tick.
  func reset_instances_physics_interpolation() -> void: pass

  ## An alternative to setting the `buffer` property, which can be used with physics interpolation. This method takes two arrays, and can set the data for the current and previous tick in one go. The renderer will automatically interpolate the data at each frame.
  func set_buffer_interpolated(buffer_curr: PackedFloat32Array, buffer_prev: PackedFloat32Array) -> void: pass

  ## Sets the color of a specific instance by multiplying the mesh's existing vertex colors. This allows for different color tinting per instance.
  func set_instance_color(instance: int, color: Color) -> void: pass

  ## Sets custom data for a specific instance. `custom_data` is a `Color` type only to contain 4 floating-point numbers.
  func set_instance_custom_data(instance: int, custom_data: Color) -> void: pass

  ## Sets the `Transform3D` for a specific instance.
  func set_instance_transform(instance: int, transform: Transform3D) -> void: pass

  ## Sets the `Transform2D` for a specific instance.
  func set_instance_transform_2d(instance: int, transform: Transform2D) -> void: pass
  ## Buffer for `MultiMesh`. Defaults to `PackedFloat32Array()`. Change it with `set_buffer()`.
  var buffer: PackedFloat32Array

  ## Array containing each `Color` used by all instances of this mesh.
  var color_array: PackedColorArray

  ## Custom AABB for this MultiMesh resource. Setting this manually prevents costly runtime AABB recalculations.
  var custom_aabb: AABB

  ## Array containing each custom data value used by all instances of this mesh, as a `PackedColorArray`.
  var custom_data_array: PackedColorArray

  ## Number of instances that will get drawn. This clears and (re)sizes the buffers. Setting data format or flags afterwards will have no effect.
  var instance_count: int

  ## `Mesh` resource to be instanced.
  var mesh: Mesh

  ## Choose whether to use an interpolation method that favors speed or quality.
  var physics_interpolation_quality: int

  ## Array containing each `Transform2D` value used by all instances of this mesh, as a `PackedVector2Array`. Each transform is divided into 3 `Vector2` values corresponding to the transforms' `x`, `y`, and `origin`.
  var transform_2d_array: PackedVector2Array

  ## Array containing each `Transform3D` value used by all instances of this mesh, as a `PackedVector3Array`. Each transform is divided into 4 `Vector3` values corresponding to the transforms' `x`, `y`, `z`, and `origin`.
  var transform_array: PackedVector3Array

  ## Format of transform used to transform mesh, either 2D or 3D.
  var transform_format: int

  ## If `true`, the `MultiMesh` will use color data (see `set_instance_color`). Can only be set when `instance_count` is `0` or less. This means that you need to call this method before setting the instance count, or temporarily reset it to `0`.
  var use_colors: bool

  ## If `true`, the `MultiMesh` will use custom data (see `set_instance_custom_data`). Can only be set when `instance_count` is `0` or less. This means that you need to call this method before setting the instance count, or temporarily reset it to `0`.
  var use_custom_data: bool

  ## Limits the number of instances drawn, -1 draws all instances. Changing this does not change the sizes of the buffers.
  var visible_instance_count: int

  ## Use this when using 2D transforms.
  const TRANSFORM_2D = 0

  ## Use this when using 3D transforms.
  const TRANSFORM_3D = 1

  ## Always interpolate using Basis lerping, which can produce warping artifacts in some situations.
  const INTERP_QUALITY_FAST = 0

  ## Attempt to interpolate using Basis slerping (spherical linear interpolation) where possible, otherwise fall back to lerping.
  const INTERP_QUALITY_HIGH = 1
