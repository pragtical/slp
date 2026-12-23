## A 2D polygon.
class Polygon2D extends Node2D:

  ## Adds a bone with the specified `path` and `weights`.
  func add_bone(path: NodePath, weights: PackedFloat32Array) -> void: pass

  ## Removes all bones from this `Polygon2D`.
  func clear_bones() -> void: pass

  ## Removes the specified bone from this `Polygon2D`.
  func erase_bone(index: int) -> void: pass

  ## Returns the number of bones in this `Polygon2D`.
  func get_bone_count() -> int: pass

  ## Returns the path to the node associated with the specified bone.
  func get_bone_path(index: int) -> NodePath: pass

  ## Returns the weight values of the specified bone.
  func get_bone_weights(index: int) -> PackedFloat32Array: pass

  ## Sets the path to the node associated with the specified bone.
  func set_bone_path(index: int, path: NodePath) -> void: pass

  ## Sets the weight values for the specified bone.
  func set_bone_weights(index: int, weights: PackedFloat32Array) -> void: pass

  ## If `true`, polygon edges will be anti-aliased.
  var antialiased: bool

  ## The polygon's fill color. If `texture` is set, it will be multiplied by this color. It will also be the default color for vertices not set in `vertex_colors`.
  var color: Color

  ## Number of internal vertices, used for UV mapping.
  var internal_vertex_count: int

  ## Added padding applied to the bounding box when `invert_enabled` is set to `true`. Setting this value too small may result in a "Bad Polygon" error.
  var invert_border: float

  ## If `true`, the polygon will be inverted, containing the area outside the defined points and extending to the `invert_border`.
  var invert_enabled: bool

  ## The offset applied to each vertex.
  var offset: Vector2

  ## The polygon's list of vertices. The final point will be connected to the first.
  var polygon: PackedVector2Array

  ## The list of polygons, in case more than one is being represented. Every individual polygon is stored as a `PackedInt32Array` where each `int` is an index to a point in `polygon`. If empty, this property will be ignored, and the resulting single polygon will be composed of all points in `polygon`, using the order they are stored in.
  var polygons: Array

  ## Path to a `Skeleton2D` node used for skeleton-based deformations of this polygon. If empty or invalid, skeletal deformations will not be used.
  var skeleton: NodePath

  ## The polygon's fill texture. Use `uv` to set texture coordinates.
  var texture: Texture2D

  ## Amount to offset the polygon's `texture`. If set to `Vector2(0, 0)`, the texture's origin (its top-left corner) will be placed at the polygon's position.
  var texture_offset: Vector2

  ## The texture's rotation in radians.
  var texture_rotation: float

  ## Amount to multiply the `uv` coordinates when using `texture`. Larger values make the texture smaller, and vice versa.
  var texture_scale: Vector2

  ## Texture coordinates for each vertex of the polygon. There should be one UV value per polygon vertex. If there are fewer, undefined vertices will use `Vector2(0, 0)`.
  var uv: PackedVector2Array

  ## Color for each vertex. Colors are interpolated between vertices, resulting in smooth gradients. There should be one per polygon vertex. If there are fewer, undefined vertices will use `color`.
  var vertex_colors: PackedColorArray
