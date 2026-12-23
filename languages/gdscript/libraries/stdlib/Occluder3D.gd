## Occluder shape resource for use with occlusion culling in `OccluderInstance3D`.
class Occluder3D extends Resource:

  ## Returns the occluder shape's vertex indices.
  func get_indices() -> PackedInt32Array: pass

  ## Returns the occluder shape's vertex positions.
  func get_vertices() -> PackedVector3Array: pass
