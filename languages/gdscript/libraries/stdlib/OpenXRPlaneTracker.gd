## Spatial entity tracker for our spatial entity plane tracking extension.
class OpenXRPlaneTracker extends OpenXRSpatialEntityTracker:

  ## Clears the mesh data for this tracker. You should only call this if you are handling your own discovery logic.
  func clear_mesh_data() -> void: pass

  ## Gets the index data for the mesh.
  func get_indices() -> PackedInt32Array: pass

  ## Gets a mesh created from either the mesh data or from our bounding size for this plane. This mesh is cached and will return the same resource when called while vertex and index data remains unchanged.
  func get_mesh() -> Mesh: pass

  ## Gets the transform by which to offset the mesh and collision shape from our pose to display these correctly.
  func get_mesh_offset() -> Transform3D: pass

  ## Gets a collision shape built either from the mesh data or from our bounding size for this plane.
  func get_shape(thickness: float = 0.01) -> Shape3D: pass

  ## Gets the vertex data for the mesh.
  func get_vertices() -> PackedVector2Array: pass

  ## Sets the mesh data for this plane. You should only call this if you are handling your own discovery logic.
  func set_mesh_data(origin: Transform3D, vertices: PackedVector2Array, indices: PackedInt32Array = PackedInt32Array()) -> void: pass

  ## Emitted when our mesh data has changed the mesh instance and collision needs to be updated.
  signal mesh_changed()

  ## The bounding size of the plane. This is a 2D size.
  var bounds_size: Vector2

  ## The main alignment in space of this plane.
  var plane_alignment: int

  ## The semantic label for this plane.
  var plane_label: String
