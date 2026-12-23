## Container for parsed source geometry data used in navigation mesh baking.
class NavigationMeshSourceGeometryData3D extends Resource:

  ## Adds an array of vertex positions to the geometry data for navigation mesh baking to form triangulated faces. For each face the array must have three vertex positions in clockwise winding order. Since `NavigationMesh` resources have no transform, all vertex positions need to be offset by the node's transform using `xform`.
  func add_faces(faces: PackedVector3Array, xform: Transform3D) -> void: pass

  ## Adds the geometry data of a `Mesh` resource to the navigation mesh baking data. The mesh must have valid triangulated mesh data to be considered. Since `NavigationMesh` resources have no transform, all vertex positions need to be offset by the node's transform using `xform`.
  func add_mesh(mesh: Mesh, xform: Transform3D) -> void: pass

  ## Adds an `Array` the size of `Mesh.ARRAY_MAX` and with vertices at index `Mesh.ARRAY_VERTEX` and indices at index `Mesh.ARRAY_INDEX` to the navigation mesh baking data. The array must have valid triangulated mesh data to be considered. Since `NavigationMesh` resources have no transform, all vertex positions need to be offset by the node's transform using `xform`.
  func add_mesh_array(mesh_array: Array, xform: Transform3D) -> void: pass

  ## Adds a projected obstruction shape to the source geometry. The `vertices` are considered projected on an xz-axes plane, placed at the global y-axis `elevation` and extruded by `height`. If `carve` is `true` the carved shape will not be affected by additional offsets (e.g. agent radius) of the navigation mesh baking process.
  func add_projected_obstruction(vertices: PackedVector3Array, elevation: float, height: float, carve: bool) -> void: pass

  ## Appends arrays of `vertices` and `indices` at the end of the existing arrays. Adds the existing index as an offset to the appended indices.
  func append_arrays(vertices: PackedFloat32Array, indices: PackedInt32Array) -> void: pass

  ## Clears the internal data.
  func clear() -> void: pass

  ## Clears all projected obstructions.
  func clear_projected_obstructions() -> void: pass

  ## Returns an axis-aligned bounding box that covers all the stored geometry data. The bounds are calculated when calling this function with the result cached until further geometry changes are made.
  func get_bounds() -> AABB: pass

  ## Returns the parsed source geometry data indices array.
  func get_indices() -> PackedInt32Array: pass

  ## Returns the projected obstructions as an `Array` of dictionaries. Each `Dictionary` contains the following entries:
  func get_projected_obstructions() -> Array: pass

  ## Returns the parsed source geometry data vertices array.
  func get_vertices() -> PackedFloat32Array: pass

  ## Returns `true` when parsed source geometry data exists.
  func has_data() -> bool: pass

  ## Adds the geometry data of another `NavigationMeshSourceGeometryData3D` to the navigation mesh baking data.
  func merge(other_geometry: NavigationMeshSourceGeometryData3D) -> void: pass

  ## Sets the parsed source geometry data indices. The indices need to be matched with appropriated vertices.
  func set_indices(indices: PackedInt32Array) -> void: pass

  ## Sets the projected obstructions with an Array of Dictionaries with the following key value pairs:
  func set_projected_obstructions(projected_obstructions: Array) -> void: pass

  ## Sets the parsed source geometry data vertices. The vertices need to be matched with appropriated indices.
  func set_vertices(vertices: PackedFloat32Array) -> void: pass
