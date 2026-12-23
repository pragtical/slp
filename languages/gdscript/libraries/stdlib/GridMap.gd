## Node for 3D tile-based maps.
class GridMap extends Node3D:

  ## Clear all cells.
  func clear() -> void: pass

  ## Clears all baked meshes. See `make_baked_meshes`.
  func clear_baked_meshes() -> void: pass

  ## Returns `RID` of a baked mesh with the given `idx`.
  func get_bake_mesh_instance(idx: int) -> RID: pass

  ## Returns an array of `ArrayMesh`es and `Transform3D` references of all bake meshes that exist within the current GridMap. Even indices contain `ArrayMesh`es, while odd indices contain `Transform3D`s that are always equal to `Transform3D.IDENTITY`.
  func get_bake_meshes() -> Array: pass

  ## Returns one of 24 possible rotations that lie along the vectors (x,y,z) with each component being either -1, 0, or 1. For further details, refer to the Godot source code.
  func get_basis_with_orthogonal_index(index: int) -> Basis: pass

  ## The `MeshLibrary` item index located at the given grid coordinates. If the cell is empty, `INVALID_CELL_ITEM` will be returned.
  func get_cell_item(position: Vector3i) -> int: pass

  ## Returns the basis that gives the specified cell its orientation.
  func get_cell_item_basis(position: Vector3i) -> Basis: pass

  ## The orientation of the cell at the given grid coordinates. `-1` is returned if the cell is empty.
  func get_cell_item_orientation(position: Vector3i) -> int: pass

  ## Returns whether or not the specified layer of the `collision_layer` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_layer_value(layer_number: int) -> bool: pass

  ## Returns whether or not the specified layer of the `collision_mask` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_mask_value(layer_number: int) -> bool: pass

  ## Returns an array of `Transform3D` and `Mesh` references corresponding to the non-empty cells in the grid. The transforms are specified in local space. Even indices contain `Transform3D`s, while odd indices contain `Mesh`es related to the `Transform3D` in the index preceding it.
  func get_meshes() -> Array: pass

  ## Returns the `RID` of the navigation map this GridMap node uses for its cell baked navigation meshes.
  func get_navigation_map() -> RID: pass

  ## Returns the `Vector3i` octant coordinates of the octant that the cell at `cell_coords` belongs to.
  func get_octant_coords_from_cell_coords(cell_coords: Vector3i) -> Vector3i: pass

  ## Returns an array of `Vector3i` octant coordinates that are inside the given `bounds`, including octants that have no cells in use.
  func get_octants_in_bounds(bounds: AABB) -> Vector3i[]: pass

  ## This function considers a discretization of rotations into 24 points on unit sphere, lying along the vectors (x,y,z) with each component being either -1, 0, or 1, and returns the index (in the range from 0 to 23) of the point best representing the orientation of the object. For further details, refer to the Godot source code.
  func get_orthogonal_index_from_basis(basis: Basis) -> int: pass

  ## Returns an array of `Vector3` with the non-empty cell coordinates in the grid map.
  func get_used_cells() -> Vector3i[]: pass

  ## Returns an array of all cells with the given item index specified in `item`.
  func get_used_cells_by_item(item: int) -> Vector3i[]: pass

  ## Returns an array of `Vector3i`s with the cell coordinates of non-empty cells inside the octant at `octant_coords`.
  func get_used_cells_in_octant(octant_coords: Vector3i) -> Vector3i[]: pass

  ## Returns an array of `Vector3i`s with the cell coordinates of cells inside the octant at `octant_coords` that use the specified cell `item`.
  func get_used_cells_in_octant_by_item(octant_coords: Vector3i, item: int) -> Vector3i[]: pass

  ## Returns an array of `Vector3i`s with the octant coordinates of the non-empty octants in the grid map.
  func get_used_octants() -> Vector3i[]: pass

  ## Returns an array of `Vector3i`s with the octant coordinates of the octants that use the specified `item` in the grid map.
  func get_used_octants_by_item(item: int) -> Vector3i[]: pass

  ## Returns an array of `Vector3i`s with the octant coordinates of non-empty octants that are inside the local `bounds`.
  func get_used_octants_in_bounds(bounds: AABB) -> Vector3i[]: pass

  ## Returns the map coordinates of the cell containing the given `local_position`. If `local_position` is in global coordinates, consider using `Node3D.to_local` before passing it to this method. See also `map_to_local`.
  func local_to_map(local_position: Vector3) -> Vector3i: pass

  ## Generates a baked mesh that represents all meshes in the assigned `MeshLibrary` for use with `LightmapGI`. If `gen_lightmap_uv` is `true`, UV2 data will be generated for each mesh currently used in the `GridMap`. Otherwise, only meshes that already have UV2 data present will be able to use baked lightmaps. When generating UV2, `lightmap_uv_texel_size` controls the texel density for lightmaps, with lower values resulting in more detailed lightmaps. `lightmap_uv_texel_size` is ignored if `gen_lightmap_uv` is `false`. See also `get_bake_meshes`, which relies on the output of this method.
  func make_baked_meshes(gen_lightmap_uv: bool = false, lightmap_uv_texel_size: float = 0.1) -> void: pass

  ## Returns the position of a grid cell in the GridMap's local coordinate space. The returned position is centered according to the values of `cell_center_x`, `cell_center_y`, and `cell_center_z`. To convert the returned value into global coordinates, use `Node3D.to_global`. See also `local_to_map`.
  func map_to_local(map_position: Vector3i) -> Vector3: pass

  ## This method does nothing.
  func resource_changed(resource: Resource) -> void: pass

  ## Sets the mesh index for the cell referenced by its grid coordinates.
  func set_cell_item(position: Vector3i, item: int, orientation: int = 0) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_layer`, given a `layer_number` between 1 and 32.
  func set_collision_layer_value(layer_number: int, value: bool) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_mask`, given a `layer_number` between 1 and 32.
  func set_collision_mask_value(layer_number: int, value: bool) -> void: pass

  ## Sets the `RID` of the navigation map this GridMap node should use for its cell baked navigation meshes.
  func set_navigation_map(navigation_map: RID) -> void: pass

  ## Emitted when `cell_size` changes.
  signal cell_size_changed(cell_size: Vector3)

  ## Emitted when the `MeshLibrary` of this GridMap changes.
  signal changed()

  ## If `true`, this GridMap creates a navigation region for each cell that uses a `mesh_library` item with a navigation mesh. The created navigation region will use the navigation layers bitmask assigned to the `MeshLibrary`'s item.
  var bake_navigation: bool

  ## If `true`, grid items are centered on the X axis.
  var cell_center_x: bool

  ## If `true`, grid items are centered on the Y axis.
  var cell_center_y: bool

  ## If `true`, grid items are centered on the Z axis.
  var cell_center_z: bool

  ## The size of each octant measured in number of cells. This applies to all three axis.
  var cell_octant_size: int

  ## The scale of the cell items.
  var cell_scale: float

  ## The dimensions of the grid's cells.
  var cell_size: Vector3

  ## The physics layers this GridMap is in.
  var collision_layer: int

  ## The physics layers this GridMap detects collisions in. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## The priority used to solve colliding when occurring penetration. The higher the priority is, the lower the penetration into the object will be. This can for example be used to prevent the player from breaking through the boundaries of a level.
  var collision_priority: float

  ## Show or hide the `GridMap`'s collision shapes. If set to `DEBUG_VISIBILITY_MODE_DEFAULT`, this depends on the show collision debug settings.
  var collision_visibility_mode: int

  ## The `Color` used for rendering octant debug visuals when `debug_show_octants` is enabled.
  var debug_octant_color: Color

  ## If `true`, shows debug visuals for octants.
  var debug_show_octants: bool

  ## The assigned `MeshLibrary`.
  var mesh_library: MeshLibrary

  ## Overrides the default friction and bounce physics properties for the whole `GridMap`.
  var physics_material: PhysicsMaterial

  ## Invalid cell item that can be used in `set_cell_item` to clear cells (or represent an empty cell in `get_cell_item`).
  const INVALID_CELL_ITEM = -1

  ## Hide the collisions debug shapes in the editor, and use the debug settings to determine their visibility in game (i.e. `SceneTree.debug_collisions_hint` or `SceneTree.debug_navigation_hint`).
  const DEBUG_VISIBILITY_MODE_DEFAULT = 0

  ## Always show the collisions debug shapes.
  const DEBUG_VISIBILITY_MODE_FORCE_SHOW = 1

  ## Always hide the collisions debug shapes.
  const DEBUG_VISIBILITY_MODE_FORCE_HIDE = 2
