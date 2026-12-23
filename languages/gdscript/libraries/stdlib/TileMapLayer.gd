## Node for 2D tile-based maps.
class TileMapLayer extends Node2D:

  ## Called with a `TileData` object about to be used internally by the `TileMapLayer`, allowing its modification at runtime.
  func _tile_data_runtime_update(coords: Vector2i, tile_data: TileData) -> void: pass

  ## Called when this `TileMapLayer`'s cells need an internal update. This update may be caused from individual cells being modified or by a change in the `tile_set` (causing all cells to be queued for an update). The first call to this function is always for initializing all the `TileMapLayer`'s cells. `coords` contains the coordinates of all modified cells, roughly in the order they were modified. `forced_cleanup` is `true` when the `TileMapLayer`'s internals should be fully cleaned up. This is the case when:
  func _update_cells(coords: Vector2i[], forced_cleanup: bool) -> void: pass

  ## Should return `true` if the tile at coordinates `coords` requires a runtime update.
  func _use_tile_data_runtime_update(coords: Vector2i) -> bool: pass

  ## Clears all cells.
  func clear() -> void: pass

  ## Erases the cell at coordinates `coords`.
  func erase_cell(coords: Vector2i) -> void: pass

  ## Clears cells containing tiles that do not exist in the `tile_set`.
  func fix_invalid_tiles() -> void: pass

  ## Returns the tile alternative ID of the cell at coordinates `coords`.
  func get_cell_alternative_tile(coords: Vector2i) -> int: pass

  ## Returns the tile atlas coordinates ID of the cell at coordinates `coords`. Returns `Vector2i(-1, -1)` if the cell does not exist.
  func get_cell_atlas_coords(coords: Vector2i) -> Vector2i: pass

  ## Returns the tile source ID of the cell at coordinates `coords`. Returns `-1` if the cell does not exist.
  func get_cell_source_id(coords: Vector2i) -> int: pass

  ## Returns the `TileData` object associated with the given cell, or `null` if the cell does not exist or is not a `TileSetAtlasSource`.
  func get_cell_tile_data(coords: Vector2i) -> TileData: pass

  ## Returns the coordinates of the physics quadrant (see `physics_quadrant_size`) for given physics body `RID`. Such an `RID` can be retrieved from `KinematicCollision2D.get_collider_rid`, when colliding with a tile.
  func get_coords_for_body_rid(body: RID) -> Vector2i: pass

  ## Returns the `RID` of the `NavigationServer2D` navigation used by this `TileMapLayer`.
  func get_navigation_map() -> RID: pass

  ## Returns the neighboring cell to the one at coordinates `coords`, identified by the `neighbor` direction. This method takes into account the different layouts a TileMap can take.
  func get_neighbor_cell(coords: Vector2i, neighbor: int) -> Vector2i: pass

  ## Creates and returns a new `TileMapPattern` from the given array of cells. See also `set_pattern`.
  func get_pattern(coords_array: Vector2i[]) -> TileMapPattern: pass

  ## Returns the list of all neighboring cells to the one at `coords`. Any neighboring cell is one that is touching edges, so for a square cell 4 cells would be returned, for a hexagon 6 cells are returned.
  func get_surrounding_cells(coords: Vector2i) -> Vector2i[]: pass

  ## Returns a `Vector2i` array with the positions of all cells containing a tile. A cell is considered empty if its source identifier equals `-1`, its atlas coordinate identifier is `Vector2(-1, -1)` and its alternative identifier is `-1`.
  func get_used_cells() -> Vector2i[]: pass

  ## Returns a `Vector2i` array with the positions of all cells containing a tile. Tiles may be filtered according to their source (`source_id`), their atlas coordinates (`atlas_coords`), or alternative id (`alternative_tile`).
  func get_used_cells_by_id(source_id: int = -1, atlas_coords: Vector2i = Vector2i(-1, -1), alternative_tile: int = -1) -> Vector2i[]: pass

  ## Returns a rectangle enclosing the used (non-empty) tiles of the map.
  func get_used_rect() -> Rect2i: pass

  ## Returns whether the provided `body` `RID` belongs to one of this `TileMapLayer`'s cells.
  func has_body_rid(body: RID) -> bool: pass

  ## Returns `true` if the cell at coordinates `coords` is flipped horizontally. The result is valid only for atlas sources.
  func is_cell_flipped_h(coords: Vector2i) -> bool: pass

  ## Returns `true` if the cell at coordinates `coords` is flipped vertically. The result is valid only for atlas sources.
  func is_cell_flipped_v(coords: Vector2i) -> bool: pass

  ## Returns `true` if the cell at coordinates `coords` is transposed. The result is valid only for atlas sources.
  func is_cell_transposed(coords: Vector2i) -> bool: pass

  ## Returns the map coordinates of the cell containing the given `local_position`. If `local_position` is in global coordinates, consider using `Node2D.to_local` before passing it to this method. See also `map_to_local`.
  func local_to_map(local_position: Vector2) -> Vector2i: pass

  ## Returns for the given coordinates `coords_in_pattern` in a `TileMapPattern` the corresponding cell coordinates if the pattern was pasted at the `position_in_tilemap` coordinates (see `set_pattern`). This mapping is required as in half-offset tile shapes, the mapping might not work by calculating `position_in_tile_map + coords_in_pattern`.
  func map_pattern(position_in_tilemap: Vector2i, coords_in_pattern: Vector2i, pattern: TileMapPattern) -> Vector2i: pass

  ## Returns the centered position of a cell in the `TileMapLayer`'s local coordinate space. To convert the returned value into global coordinates, use `Node2D.to_global`. See also `local_to_map`.
  func map_to_local(map_position: Vector2i) -> Vector2: pass

  ## Notifies the `TileMapLayer` node that calls to `_use_tile_data_runtime_update` or `_tile_data_runtime_update` will lead to different results. This will thus trigger a `TileMapLayer` update.
  func notify_runtime_tile_data_update() -> void: pass

  ## Sets the tile identifiers for the cell at coordinates `coords`. Each tile of the `TileSet` is identified using three parts:
  func set_cell(coords: Vector2i, source_id: int = -1, atlas_coords: Vector2i = Vector2i(-1, -1), alternative_tile: int = 0) -> void: pass

  ## Update all the cells in the `cells` coordinates array so that they use the given `terrain` for the given `terrain_set`. If an updated cell has the same terrain as one of its neighboring cells, this function tries to join the two. This function might update neighboring tiles if needed to create correct terrain transitions.
  func set_cells_terrain_connect(cells: Vector2i[], terrain_set: int, terrain: int, ignore_empty_terrains: bool = true) -> void: pass

  ## Update all the cells in the `path` coordinates array so that they use the given `terrain` for the given `terrain_set`. The function will also connect two successive cell in the path with the same terrain. This function might update neighboring tiles if needed to create correct terrain transitions.
  func set_cells_terrain_path(path: Vector2i[], terrain_set: int, terrain: int, ignore_empty_terrains: bool = true) -> void: pass

  ## Sets a custom `map` as a `NavigationServer2D` navigation map. If not set, uses the default `World2D` navigation map instead.
  func set_navigation_map(map: RID) -> void: pass

  ## Pastes the `TileMapPattern` at the given `position` in the tile map. See also `get_pattern`.
  func set_pattern(position: Vector2i, pattern: TileMapPattern) -> void: pass

  ## Triggers a direct update of the `TileMapLayer`. Usually, calling this function is not needed, as `TileMapLayer` node updates automatically when one of its properties or cells is modified.
  func update_internals() -> void: pass

  ## Emitted when this `TileMapLayer`'s properties changes, including changes to its assigned `TileSet`.
  signal changed()

  ## Enable or disable collisions.
  var collision_enabled: bool

  ## Show or hide the `TileMapLayer`'s collision shapes. If set to `DEBUG_VISIBILITY_MODE_DEFAULT`, this depends on the show collision debug settings.
  var collision_visibility_mode: int

  ## If `false`, disables this `TileMapLayer` completely (rendering, collision, navigation, scene tiles, etc.)
  var enabled: bool

  ## If `true`, navigation regions are enabled.
  var navigation_enabled: bool

  ## Show or hide the `TileMapLayer`'s navigation meshes. If set to `DEBUG_VISIBILITY_MODE_DEFAULT`, this depends on the show navigation debug settings.
  var navigation_visibility_mode: int

  ## Enable or disable light occlusion.
  var occlusion_enabled: bool

  ## The `TileMapLayer`'s physics quadrant size. Within a physics quadrant, cells with similar physics properties are grouped together and their collision shapes get merged. `physics_quadrant_size` defines the length of a square's side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size groups together `16 * 16 = 256` tiles.
  var physics_quadrant_size: int

  ## The `TileMapLayer`'s rendering quadrant size. A quadrant is a group of tiles to be drawn together on a single canvas item, for optimization purposes. `rendering_quadrant_size` defines the length of a square's side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size groups together `16 * 16 = 256` tiles.
  var rendering_quadrant_size: int

  ## The raw tile map data as a byte array.
  var tile_map_data: PackedByteArray

  ## The `TileSet` used by this layer. The textures, collisions, and additional behavior of all available tiles are stored here.
  var tile_set: TileSet

  ## If `true`, this `TileMapLayer` collision shapes will be instantiated as kinematic bodies. This can be needed for moving `TileMapLayer` nodes (i.e. moving platforms).
  var use_kinematic_bodies: bool

  ## If `CanvasItem.y_sort_enabled` is enabled, setting this to `true` will reverse the order the tiles are drawn on the X-axis.
  var x_draw_order_reversed: bool

  ## This Y-sort origin value is added to each tile's Y-sort origin value. This allows, for example, to fake a different height level. This can be useful for top-down view games.
  var y_sort_origin: int

  ## Hide the collisions or navigation debug shapes in the editor, and use the debug settings to determine their visibility in game (i.e. `SceneTree.debug_collisions_hint` or `SceneTree.debug_navigation_hint`).
  const DEBUG_VISIBILITY_MODE_DEFAULT = 0

  ## Always hide the collisions or navigation debug shapes.
  const DEBUG_VISIBILITY_MODE_FORCE_HIDE = 2

  ## Always show the collisions or navigation debug shapes.
  const DEBUG_VISIBILITY_MODE_FORCE_SHOW = 1
