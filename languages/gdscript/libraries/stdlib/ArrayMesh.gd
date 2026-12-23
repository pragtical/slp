## `Mesh` type that provides utility for constructing a surface from arrays.
class ArrayMesh extends Mesh:

  ## Adds name for a blend shape that will be added with `add_surface_from_arrays`. Must be called before surface is added.
  func add_blend_shape(name: StringName) -> void: pass

  ## Creates a new surface. `Mesh.get_surface_count` will become the `surf_idx` for this new surface.
  func add_surface_from_arrays(primitive: int, arrays: Array, blend_shapes: Array[] = [], lods: Dictionary = {}, flags: int = 0) -> void: pass

  ## Removes all blend shapes from this `ArrayMesh`.
  func clear_blend_shapes() -> void: pass

  ## Removes all surfaces from this `ArrayMesh`.
  func clear_surfaces() -> void: pass

  ## Returns the number of blend shapes that the `ArrayMesh` holds.
  func get_blend_shape_count() -> int: pass

  ## Returns the name of the blend shape at this index.
  func get_blend_shape_name(index: int) -> StringName: pass

  ## Performs a UV unwrap on the `ArrayMesh` to prepare the mesh for lightmapping.
  func lightmap_unwrap(transform: Transform3D, texel_size: float) -> int: pass

  ## Regenerates tangents for each of the `ArrayMesh`'s surfaces.
  func regen_normal_maps() -> void: pass

  ## Sets the name of the blend shape at this index.
  func set_blend_shape_name(index: int, name: StringName) -> void: pass

  ## Returns the index of the first surface with this name held within this `ArrayMesh`. If none are found, -1 is returned.
  func surface_find_by_name(name: String) -> int: pass

  ## Returns the length in indices of the index array in the requested surface (see `add_surface_from_arrays`).
  func surface_get_array_index_len(surf_idx: int) -> int: pass

  ## Returns the length in vertices of the vertex array in the requested surface (see `add_surface_from_arrays`).
  func surface_get_array_len(surf_idx: int) -> int: pass

  ## Returns the format mask of the requested surface (see `add_surface_from_arrays`).
  func surface_get_format(surf_idx: int) -> int: pass

  ## Gets the name assigned to this surface.
  func surface_get_name(surf_idx: int) -> String: pass

  ## Returns the primitive type of the requested surface (see `add_surface_from_arrays`).
  func surface_get_primitive_type(surf_idx: int) -> int: pass

  ## Removes the surface at the given index from the Mesh, shifting surfaces with higher index down by one.
  func surface_remove(surf_idx: int) -> void: pass

  ## Sets a name for a given surface.
  func surface_set_name(surf_idx: int, name: String) -> void: pass

  ## Updates the attribute buffer of this mesh's surface with the given `data`. The expected data per attribute is 12 or 8 bytes (4 bytes per float, 2 floats per `Vector2`, and 3 floats per `Vector3`) depending on if the mesh is using `Vector3` or `Vector2` vertices. This value can be determined with `RenderingServer.mesh_surface_get_format_attribute_stride`.
  func surface_update_attribute_region(surf_idx: int, offset: int, data: PackedByteArray) -> void: pass

  ## Updates the skin buffer of this mesh's surface with the given `data`. The expected data per skin is 12 or 8 bytes (4 bytes per float, 2 floats per `Vector2`, and 3 floats per `Vector3`) depending on if the mesh is using `Vector3` or `Vector2` vertices. This value can be determined with `RenderingServer.mesh_surface_get_format_skin_stride`.
  func surface_update_skin_region(surf_idx: int, offset: int, data: PackedByteArray) -> void: pass

  ## Updates the vertex buffer of this mesh's surface with the given `data`. The expected data per vertex is 12 or 8 bytes (4 bytes per float, 2 floats per `Vector2`, and 3 floats per `Vector3`) depending on if the mesh is using `Vector3` or `Vector2` vertices. This value can be determined with `RenderingServer.mesh_surface_get_format_vertex_stride`.
  func surface_update_vertex_region(surf_idx: int, offset: int, data: PackedByteArray) -> void: pass

  ## The blend shape mode.
  var blend_shape_mode: int

  ## Overrides the `AABB` with one defined by user for use with frustum culling. Especially useful to avoid unexpected culling when using a shader to offset vertices.
  var custom_aabb: AABB

  ## An optional mesh which can be used for rendering shadows and the depth prepass. Can be used to increase performance by supplying a mesh with fused vertices and only vertex position data (without normals, UVs, colors, etc.).
  var shadow_mesh: ArrayMesh
