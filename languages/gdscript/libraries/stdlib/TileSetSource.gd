## Exposes a set of tiles for a `TileSet` resource.
class TileSetSource extends Resource:

  ## Returns the alternative ID for the tile with coordinates ID `atlas_coords` at index `index`.
  func get_alternative_tile_id(atlas_coords: Vector2i, index: int) -> int: pass

  ## Returns the number of alternatives tiles for the coordinates ID `atlas_coords`.
  func get_alternative_tiles_count(atlas_coords: Vector2i) -> int: pass

  ## Returns the tile coordinates ID of the tile with index `index`.
  func get_tile_id(index: int) -> Vector2i: pass

  ## Returns how many tiles this atlas source defines (not including alternative tiles).
  func get_tiles_count() -> int: pass

  ## Returns if the base tile at coordinates `atlas_coords` has an alternative with ID `alternative_tile`.
  func has_alternative_tile(atlas_coords: Vector2i, alternative_tile: int) -> bool: pass

  ## Returns if this atlas has a tile with coordinates ID `atlas_coords`.
  func has_tile(atlas_coords: Vector2i) -> bool: pass
