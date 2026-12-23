## Triangle geometry for efficient, physicsless intersection queries.
class TriangleMesh extends RefCounted:

  ## Creates the BVH tree from an array of faces. Each 3 vertices of the input `faces` array represent one triangle (face).
  func create_from_faces(faces: PackedVector3Array) -> bool: pass

  ## Returns a copy of the geometry faces. Each 3 vertices of the array represent one triangle (face).
  func get_faces() -> PackedVector3Array: pass

  ## Tests for intersection with a ray starting at `begin` and facing `dir` and extending toward infinity.
  func intersect_ray(begin: Vector3, dir: Vector3) -> Dictionary: pass

  ## Tests for intersection with a segment going from `begin` to `end`.
  func intersect_segment(begin: Vector3, end: Vector3) -> Dictionary: pass
