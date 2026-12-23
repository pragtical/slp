## A `Resource` that contains vertex array-based geometry during the import process.
class ImporterMesh extends Resource:

  ## Adds name for a blend shape that will be added with `add_surface`. Must be called before surface is added.
  func add_blend_shape(name: String) -> void: pass

  ## Creates a new surface. `Mesh.get_surface_count` will become the `surf_idx` for this new surface.
  func add_surface(primitive: int, arrays: Array, blend_shapes: Array[] = [], lods: Dictionary = {}, material: Material = null, name: String = "", flags: int = 0) -> void: pass

  ## Removes all surfaces and blend shapes from this `ImporterMesh`.
  func clear() -> void: pass

  ## Converts the given `Mesh` into an `ImporterMesh` by copying all its surfaces, blend shapes, materials, and metadata into a new `ImporterMesh` object.
  static func from_mesh(mesh: Mesh) -> ImporterMesh: pass

  ## Generates all lods for this ImporterMesh.
  func generate_lods(normal_merge_angle: float, normal_split_angle: float, bone_transform_array: Array) -> void: pass

  ## Returns the number of blend shapes that the mesh holds.
  func get_blend_shape_count() -> int: pass

  ## Returns the blend shape mode for this Mesh.
  func get_blend_shape_mode() -> int: pass

  ## Returns the name of the blend shape at this index.
  func get_blend_shape_name(blend_shape_idx: int) -> String: pass

  ## Returns the size hint of this mesh for lightmap-unwrapping in UV-space.
  func get_lightmap_size_hint() -> Vector2i: pass

  ## Returns the mesh data represented by this `ImporterMesh` as a usable `ArrayMesh`.
  func get_mesh(base_mesh: ArrayMesh = null) -> ArrayMesh: pass

  ## Returns the arrays for the vertices, normals, UVs, etc. that make up the requested surface. See `add_surface`.
  func get_surface_arrays(surface_idx: int) -> Array: pass

  ## Returns a single set of blend shape arrays for the requested blend shape index for a surface.
  func get_surface_blend_shape_arrays(surface_idx: int, blend_shape_idx: int) -> Array: pass

  ## Returns the number of surfaces that the mesh holds.
  func get_surface_count() -> int: pass

  ## Returns the format of the surface that the mesh holds.
  func get_surface_format(surface_idx: int) -> int: pass

  ## Returns the number of lods that the mesh holds on a given surface.
  func get_surface_lod_count(surface_idx: int) -> int: pass

  ## Returns the index buffer of a lod for a surface.
  func get_surface_lod_indices(surface_idx: int, lod_idx: int) -> PackedInt32Array: pass

  ## Returns the screen ratio which activates a lod for a surface.
  func get_surface_lod_size(surface_idx: int, lod_idx: int) -> float: pass

  ## Returns a `Material` in a given surface. Surface is rendered using this material.
  func get_surface_material(surface_idx: int) -> Material: pass

  ## Gets the name assigned to this surface.
  func get_surface_name(surface_idx: int) -> String: pass

  ## Returns the primitive type of the requested surface (see `add_surface`).
  func get_surface_primitive_type(surface_idx: int) -> int: pass

  ## Merges multiple `ImporterMesh`es into a single `ImporterMesh`. Each input mesh is transformed by the corresponding `Transform3D` in the `relative_transforms` array, which must be the same size as `importer_meshes`. Negative scales are supported, and the winding order in the mesh data will be corrected to account for this.
  static func merge_importer_meshes(importer_meshes: ImporterMesh[], relative_transforms: Transform3D[], deduplicate_surfaces: bool = true) -> ImporterMesh: pass

  ## Sets the blend shape mode.
  func set_blend_shape_mode(mode: int) -> void: pass

  ## Sets the size hint of this mesh for lightmap-unwrapping in UV-space.
  func set_lightmap_size_hint(size: Vector2i) -> void: pass

  ## Sets a `Material` for a given surface. Surface will be rendered using this material.
  func set_surface_material(surface_idx: int, material: Material) -> void: pass

  ## Sets a name for a given surface.
  func set_surface_name(surface_idx: int, name: String) -> void: pass
