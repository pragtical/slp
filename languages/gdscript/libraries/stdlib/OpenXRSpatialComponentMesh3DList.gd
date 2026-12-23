## Object for storing the queries mesh3d result data.
class OpenXRSpatialComponentMesh3DList extends OpenXRSpatialComponentData:

  ## Returns the mesh for the entity at this `index`.
  func get_mesh(index: int) -> Mesh: pass

  ## Returns the transform for positioning our mesh for the entity at this `index`.
  func get_transform(index: int) -> Transform3D: pass
