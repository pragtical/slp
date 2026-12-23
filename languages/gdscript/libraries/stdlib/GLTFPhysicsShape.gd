## Represents a glTF physics shape.
class GLTFPhysicsShape extends Resource:

  ## Creates a new GLTFPhysicsShape instance by parsing the given `Dictionary`.
  static func from_dictionary(dictionary: Dictionary) -> GLTFPhysicsShape: pass

  ## Creates a new GLTFPhysicsShape instance from the given Godot `CollisionShape3D` node.
  static func from_node(shape_node: CollisionShape3D) -> GLTFPhysicsShape: pass

  ## Creates a new GLTFPhysicsShape instance from the given Godot `Shape3D` resource.
  static func from_resource(shape_resource: Shape3D) -> GLTFPhysicsShape: pass

  ## Serializes this GLTFPhysicsShape instance into a `Dictionary` in the format defined by `OMI_physics_shape`.
  func to_dictionary() -> Dictionary: pass

  ## Converts this GLTFPhysicsShape instance into a Godot `CollisionShape3D` node.
  func to_node(cache_shapes: bool = false) -> CollisionShape3D: pass

  ## Converts this GLTFPhysicsShape instance into a Godot `Shape3D` resource.
  func to_resource(cache_shapes: bool = false) -> Shape3D: pass

  ## The height of the shape, in meters. This is only used when the shape type is `"capsule"` or `"cylinder"`. This value should not be negative, and for `"capsule"` it should be at least twice the radius.
  var height: float

  ## The `ImporterMesh` resource of the shape. This is only used when the shape type is `"convex"` (convex hull) or `"trimesh"` (concave trimesh).
  var importer_mesh: ImporterMesh

  ## If `true`, indicates that this shape is a trigger. For Godot, this means that the shape should be a child of an `Area3D` node.
  var is_trigger: bool

  ## The index of the shape's mesh in the glTF file. This is only used when the shape type is `"convex"` (convex hull) or `"trimesh"` (concave trimesh).
  var mesh_index: int

  ## The radius of the shape, in meters. This is only used when the shape type is `"capsule"`, `"cylinder"`, or `"sphere"`. This value should not be negative.
  var radius: float

  ## The type of shape this shape represents. Valid values are `"box"`, `"capsule"`, `"cylinder"`, `"sphere"`, `"convex"`, and `"trimesh"`.
  var shape_type: String

  ## The size of the shape, in meters. This is only used when the shape type is `"box"`, and it represents the `"diameter"` of the box. This value should not be negative.
  var size: Vector3
