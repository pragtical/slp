## 3D polygon shape for use with occlusion culling in `OccluderInstance3D`.
class ArrayOccluder3D extends Occluder3D:

  ## Sets `indices` and `vertices`, while updating the final occluder only once after both values are set.
  func set_arrays(vertices: PackedVector3Array, indices: PackedInt32Array) -> void: pass

  ## The occluder's index position. Indices determine which points from the `vertices` array should be drawn, and in which order.
  var indices: PackedInt32Array

  ## The occluder's vertex positions in local 3D coordinates.
  var vertices: PackedVector3Array
