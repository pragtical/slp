## RemoteTransform2D pushes its own `Transform2D` to another `Node2D` derived node in the scene.
class RemoteTransform2D extends Node2D:

  ## `RemoteTransform2D` caches the remote node. It may not notice if the remote node disappears; `force_update_cache` forces it to update the cache again.
  func force_update_cache() -> void: pass

  ## The `NodePath` to the remote node, relative to the RemoteTransform2D's position in the scene.
  var remote_path: NodePath

  ## If `true`, the remote node's position is updated.
  var update_position: bool

  ## If `true`, the remote node's rotation is updated.
  var update_rotation: bool

  ## If `true`, the remote node's scale is updated.
  var update_scale: bool

  ## If `true`, global coordinates are used. If `false`, local coordinates are used.
  var use_global_coordinates: bool
