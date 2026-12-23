## Holds a pattern to be copied from or pasted into `TileMap`s.
class TileMapPattern extends Resource:

  ## Returns the tile alternative ID of the cell at `coords`.
  func get_cell_alternative_tile(coords: Vector2i) -> int: pass

  ## Returns the tile atlas coordinates ID of the cell at `coords`.
  func get_cell_atlas_coords(coords: Vector2i) -> Vector2i: pass

  ## Returns the tile source ID of the cell at `coords`.
  func get_cell_source_id(coords: Vector2i) -> int: pass

  ## Returns the size, in cells, of the pattern.
  func get_size() -> Vector2i: pass

  ## Returns the list of used cell coordinates in the pattern.
  func get_used_cells() -> Vector2i[]: pass

  ## Returns whether the pattern has a tile at the given coordinates.
  func has_cell(coords: Vector2i) -> bool: pass

  ## Returns whether the pattern is empty or not.
  func is_empty() -> bool: pass

  ## Remove the cell at the given coordinates.
  func remove_cell(coords: Vector2i, update_size: bool) -> void: pass

  ## Sets the tile identifiers for the cell at coordinates `coords`. See `TileMap.set_cell`.
  func set_cell(coords: Vector2i, source_id: int = -1, atlas_coords: Vector2i = Vector2i(-1, -1), alternative_tile: int = -1) -> void: pass

  ## Sets the size of the pattern.
  func set_size(size: Vector2i) -> void: pass
