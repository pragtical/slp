## A 2D game object, inherited by all 2D-related nodes. Has a position, rotation, scale, and skew.
class Node2D extends CanvasItem:

  ## Multiplies the current scale by the `ratio` vector.
  func apply_scale(ratio: Vector2) -> void: pass

  ## Returns the angle between the node and the `point` in radians. See also `look_at`.
  func get_angle_to(point: Vector2) -> float: pass

  ## Returns the `Transform2D` relative to this node's parent.
  func get_relative_transform_to_parent(parent: Node) -> Transform2D: pass

  ## Adds the `offset` vector to the node's global position.
  func global_translate(offset: Vector2) -> void: pass

  ## Rotates the node so that its local +X axis points towards the `point`, which is expected to use global coordinates. This method is a combination of both `rotate` and `get_angle_to`.
  func look_at(point: Vector2) -> void: pass

  ## Applies a local translation on the node's X axis with the amount specified in `delta`. If `scaled` is `false`, normalizes the movement to occur independently of the node's `scale`.
  func move_local_x(delta: float, scaled: bool = false) -> void: pass

  ## Applies a local translation on the node's Y axis with the amount specified in `delta`. If `scaled` is `false`, normalizes the movement to occur independently of the node's `scale`.
  func move_local_y(delta: float, scaled: bool = false) -> void: pass

  ## Applies a rotation to the node, in radians, starting from its current rotation. This is equivalent to `rotation += radians`.
  func rotate(radians: float) -> void: pass

  ## Transforms the provided local position into a position in global coordinate space. The input is expected to be local relative to the `Node2D` it is called on. e.g. Applying this method to the positions of child nodes will correctly transform their positions into the global coordinate space, but applying it to a node's own position will give an incorrect result, as it will incorporate the node's own transformation into its global position.
  func to_global(local_point: Vector2) -> Vector2: pass

  ## Transforms the provided global position into a position in local coordinate space. The output will be local relative to the `Node2D` it is called on. e.g. It is appropriate for determining the positions of child nodes, but it is not appropriate for determining its own position relative to its parent.
  func to_local(global_point: Vector2) -> Vector2: pass

  ## Translates the node by the given `offset` in local coordinates. This is equivalent to `position += offset`.
  func translate(offset: Vector2) -> void: pass

  ## Global position. See also `position`.
  var global_position: Vector2

  ## Global rotation in radians. See also `rotation`.
  var global_rotation: float

  ## Helper property to access `global_rotation` in degrees instead of radians. See also `rotation_degrees`.
  var global_rotation_degrees: float

  ## Global scale. See also `scale`.
  var global_scale: Vector2

  ## Global skew in radians. See also `skew`.
  var global_skew: float

  ## Global `Transform2D`. See also `transform`.
  var global_transform: Transform2D

  ## Position, relative to the node's parent. See also `global_position`.
  var position: Vector2

  ## Rotation in radians, relative to the node's parent. See also `global_rotation`.
  var rotation: float

  ## Helper property to access `rotation` in degrees instead of radians. See also `global_rotation_degrees`.
  var rotation_degrees: float

  ## The node's scale, relative to the node's parent. Unscaled value: `(1, 1)`. See also `global_scale`.
  var scale: Vector2

  ## If set to a non-zero value, slants the node in one direction or another. This can be used for pseudo-3D effects. See also `global_skew`.
  var skew: float

  ## The node's `Transform2D`, relative to the node's parent. See also `global_transform`.
  var transform: Transform2D
