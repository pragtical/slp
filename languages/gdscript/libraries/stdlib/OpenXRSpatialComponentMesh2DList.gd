## Object for storing the queries mesh2d result data.
class OpenXRSpatialComponentMesh2DList extends OpenXRSpatialComponentData:

  ## Returns the mesh indices for the entity at this `index`.
  func get_indices(snapshot: RID, index: int) -> PackedInt32Array: pass

  ## Returns the transform for positioning our mesh for the entity at this `index`.
  func get_transform(index: int) -> Transform3D: pass

  ## Returns the mesh vertices for the entity at this `index`.
  func get_vertices(snapshot: RID, index: int) -> PackedVector2Array: pass
