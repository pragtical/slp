## 2D obstacle used to affect navigation mesh baking or constrain velocities of avoidance controlled agents.
class NavigationObstacle2D extends Node2D:

  ## Returns whether or not the specified layer of the `avoidance_layers` bitmask is enabled, given a `layer_number` between 1 and 32.
  func get_avoidance_layer_value(layer_number: int) -> bool: pass

  ## Returns the `RID` of the navigation map for this NavigationObstacle node. This function returns always the map set on the NavigationObstacle node and not the map of the abstract obstacle on the NavigationServer. If the obstacle map is changed directly with the NavigationServer API the NavigationObstacle node will not be aware of the map change. Use `set_navigation_map` to change the navigation map for the NavigationObstacle and also update the obstacle on the NavigationServer.
  func get_navigation_map() -> RID: pass

  ## Returns the `RID` of this obstacle on the `NavigationServer2D`.
  func get_rid() -> RID: pass

  ## Based on `value`, enables or disables the specified layer in the `avoidance_layers` bitmask, given a `layer_number` between 1 and 32.
  func set_avoidance_layer_value(layer_number: int, value: bool) -> void: pass

  ## Sets the `RID` of the navigation map this NavigationObstacle node should use and also updates the `obstacle` on the NavigationServer.
  func set_navigation_map(navigation_map: RID) -> void: pass

  ## If enabled and parsed in a navigation mesh baking process the obstacle will discard source geometry inside its `vertices` defined shape.
  var affect_navigation_mesh: bool

  ## If `true` the obstacle affects avoidance using agents.
  var avoidance_enabled: bool

  ## A bitfield determining the avoidance layers for this obstacle. Agents with a matching bit on the their avoidance mask will avoid this obstacle.
  var avoidance_layers: int

  ## If enabled the obstacle vertices will carve into the baked navigation mesh with the shape unaffected by additional offsets (e.g. agent radius).
  var carve_navigation_mesh: bool

  ## Sets the avoidance radius for the obstacle.
  var radius: float

  ## The wanted velocity for the obstacle, used by other agents to better predict the obstacle if it is moved with a velocity regularly (every frame), instead of warped to a new position.
  var velocity: Vector2

  ## The outline vertices of the obstacle. If the vertices are winded in clockwise order, agents will be pushed in by the obstacle, otherwise they will be pushed out. Outlines cannot be crossed or overlap. If the obstacle is warped to a new position, agents cannot predict this movement and may get trapped inside the obstacle.
  var vertices: PackedVector2Array
