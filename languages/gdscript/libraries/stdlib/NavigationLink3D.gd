## A link between two positions on `NavigationRegion3D`s that agents can be routed through.
class NavigationLink3D extends Node3D:

  ## Returns the `end_position` that is relative to the link as a global position.
  func get_global_end_position() -> Vector3: pass

  ## Returns the `start_position` that is relative to the link as a global position.
  func get_global_start_position() -> Vector3: pass

  ## Returns whether or not the specified layer of the `navigation_layers` bitmask is enabled, given a `layer_number` between 1 and 32.
  func get_navigation_layer_value(layer_number: int) -> bool: pass

  ## Returns the current navigation map `RID` used by this link.
  func get_navigation_map() -> RID: pass

  ## Returns the `RID` of this link on the `NavigationServer3D`.
  func get_rid() -> RID: pass

  ## Sets the `end_position` that is relative to the link from a global `position`.
  func set_global_end_position(position: Vector3) -> void: pass

  ## Sets the `start_position` that is relative to the link from a global `position`.
  func set_global_start_position(position: Vector3) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `navigation_layers` bitmask, given a `layer_number` between 1 and 32.
  func set_navigation_layer_value(layer_number: int, value: bool) -> void: pass

  ## Sets the `RID` of the navigation map this link should use. By default the link will automatically join the `World3D` default navigation map so this function is only required to override the default map.
  func set_navigation_map(navigation_map: RID) -> void: pass

  ## Whether this link can be traveled in both directions or only from `start_position` to `end_position`.
  var bidirectional: bool

  ## Whether this link is currently active. If `false`, `NavigationServer3D.map_get_path` will ignore this link.
  var enabled: bool

  ## Ending position of the link.
  var end_position: Vector3

  ## When pathfinding enters this link from another region's navigation mesh the `enter_cost` value is added to the path distance for determining the shortest path.
  var enter_cost: float

  ## A bitfield determining all navigation layers the link belongs to. These navigation layers will be checked when requesting a path with `NavigationServer3D.map_get_path`.
  var navigation_layers: int

  ## Starting position of the link.
  var start_position: Vector3

  ## When pathfinding moves along the link the traveled distance is multiplied with `travel_cost` for determining the shortest path.
  var travel_cost: float
