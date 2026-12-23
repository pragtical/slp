## A traversable 2D region that `NavigationAgent2D`s can use for pathfinding.
class NavigationRegion2D extends Node2D:

  ## Bakes the `NavigationPolygon`. If `on_thread` is set to `true` (default), the baking is done on a separate thread.
  func bake_navigation_polygon(on_thread: bool = true) -> void: pass

  ## Returns the axis-aligned rectangle for the region's transformed navigation mesh.
  func get_bounds() -> Rect2: pass

  ## Returns whether or not the specified layer of the `navigation_layers` bitmask is enabled, given a `layer_number` between 1 and 32.
  func get_navigation_layer_value(layer_number: int) -> bool: pass

  ## Returns the current navigation map `RID` used by this region.
  func get_navigation_map() -> RID: pass

  ## Returns the `RID` of this region on the `NavigationServer2D`.
  func get_region_rid() -> RID: pass

  ## Returns the `RID` of this region on the `NavigationServer2D`. Combined with `NavigationServer2D.map_get_closest_point_owner` can be used to identify the `NavigationRegion2D` closest to a point on the merged navigation map.
  func get_rid() -> RID: pass

  ## Returns `true` when the `NavigationPolygon` is being baked on a background thread.
  func is_baking() -> bool: pass

  ## Based on `value`, enables or disables the specified layer in the `navigation_layers` bitmask, given a `layer_number` between 1 and 32.
  func set_navigation_layer_value(layer_number: int, value: bool) -> void: pass

  ## Sets the `RID` of the navigation map this region should use. By default the region will automatically join the `World2D` default navigation map so this function is only required to override the default map.
  func set_navigation_map(navigation_map: RID) -> void: pass

  ## Emitted when a navigation polygon bake operation is completed.
  signal bake_finished()

  ## Emitted when the used navigation polygon is replaced or changes to the internals of the current navigation polygon are committed.
  signal navigation_polygon_changed()

  ## Determines if the `NavigationRegion2D` is enabled or disabled.
  var enabled: bool

  ## When pathfinding enters this region's navigation mesh from another region's navigation mesh, this property's value is added to the path distance used to determine the shortest path.
  var enter_cost: float

  ## A bitfield determining all navigation layers the region belongs to. These navigation layers can be checked upon when requesting a path with `NavigationServer2D.map_get_path`.
  var navigation_layers: int

  ## The `NavigationPolygon` resource to use.
  var navigation_polygon: NavigationPolygon

  ## When pathfinding moves inside this region's navigation mesh the traveled distances are multiplied with `travel_cost` for determining the shortest path.
  var travel_cost: float

  ## If enabled the navigation region will use edge connections to connect with other navigation regions within proximity of the navigation map edge connection margin.
  var use_edge_connections: bool
