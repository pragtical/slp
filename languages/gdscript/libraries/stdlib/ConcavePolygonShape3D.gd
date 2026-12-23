## A 3D trimesh shape used for physics collision.
class ConcavePolygonShape3D extends Shape3D:

  ## Returns the faces of the trimesh shape as an array of vertices. The array (of length divisible by three) is naturally divided into triples; each triple of vertices defines a triangle.
  func get_faces() -> PackedVector3Array: pass

  ## Sets the faces of the trimesh shape from an array of vertices. The `faces` array should be composed of triples such that each triple of vertices defines a triangle.
  func set_faces(faces: PackedVector3Array) -> void: pass

  ## If set to `true`, collisions occur on both sides of the concave shape faces. Otherwise they occur only along the face normals.
  var backface_collision: bool
