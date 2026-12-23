## Container for parsed source geometry data used in navigation mesh baking.
class NavigationMeshSourceGeometryData2D extends Resource:

  ## Adds the outline points of a shape as obstructed area.
  func add_obstruction_outline(shape_outline: PackedVector2Array) -> void: pass

  ## Adds a projected obstruction shape to the source geometry. If `carve` is `true` the carved shape will not be affected by additional offsets (e.g. agent radius) of the navigation mesh baking process.
  func add_projected_obstruction(vertices: PackedVector2Array, carve: bool) -> void: pass

  ## Adds the outline points of a shape as traversable area.
  func add_traversable_outline(shape_outline: PackedVector2Array) -> void: pass

  ## Appends another array of `obstruction_outlines` at the end of the existing obstruction outlines array.
  func append_obstruction_outlines(obstruction_outlines: PackedVector2Array[]) -> void: pass

  ## Appends another array of `traversable_outlines` at the end of the existing traversable outlines array.
  func append_traversable_outlines(traversable_outlines: PackedVector2Array[]) -> void: pass

  ## Clears the internal data.
  func clear() -> void: pass

  ## Clears all projected obstructions.
  func clear_projected_obstructions() -> void: pass

  ## Returns an axis-aligned bounding box that covers all the stored geometry data. The bounds are calculated when calling this function with the result cached until further geometry changes are made.
  func get_bounds() -> Rect2: pass

  ## Returns all the obstructed area outlines arrays.
  func get_obstruction_outlines() -> PackedVector2Array[]: pass

  ## Returns the projected obstructions as an `Array` of dictionaries. Each `Dictionary` contains the following entries:
  func get_projected_obstructions() -> Array: pass

  ## Returns all the traversable area outlines arrays.
  func get_traversable_outlines() -> PackedVector2Array[]: pass

  ## Returns `true` when parsed source geometry data exists.
  func has_data() -> bool: pass

  ## Adds the geometry data of another `NavigationMeshSourceGeometryData2D` to the navigation mesh baking data.
  func merge(other_geometry: NavigationMeshSourceGeometryData2D) -> void: pass

  ## Sets all the obstructed area outlines arrays.
  func set_obstruction_outlines(obstruction_outlines: PackedVector2Array[]) -> void: pass

  ## Sets the projected obstructions with an Array of Dictionaries with the following key value pairs:
  func set_projected_obstructions(projected_obstructions: Array) -> void: pass

  ## Sets all the traversable area outlines arrays.
  func set_traversable_outlines(traversable_outlines: PackedVector2Array[]) -> void: pass
