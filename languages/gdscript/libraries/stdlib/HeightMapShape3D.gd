## A 3D heightmap shape used for physics collision.
class HeightMapShape3D extends Shape3D:

  ## Returns the largest height value found in `map_data`. Recalculates only when `map_data` changes.
  func get_max_height() -> float: pass

  ## Returns the smallest height value found in `map_data`. Recalculates only when `map_data` changes.
  func get_min_height() -> float: pass

  ## Updates `map_data` with data read from an `Image` reference. Automatically resizes heightmap `map_width` and `map_depth` to fit the full image width and height.
  func update_map_data_from_image(image: Image, height_min: float, height_max: float) -> void: pass

  ## Heightmap data. The array's size must be equal to `map_width` multiplied by `map_depth`.
  var map_data: PackedFloat32Array

  ## Number of vertices in the depth of the heightmap. Changing this will resize the `map_data`.
  var map_depth: int

  ## Number of vertices in the width of the heightmap. Changing this will resize the `map_data`.
  var map_width: int
