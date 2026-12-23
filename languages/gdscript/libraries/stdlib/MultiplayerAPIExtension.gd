## Base class used for extending the `MultiplayerAPI`.
class MultiplayerAPIExtension extends MultiplayerAPI:

  ## Called when the `MultiplayerAPI.multiplayer_peer` is retrieved.
  func _get_multiplayer_peer() -> MultiplayerPeer: pass

  ## Callback for `MultiplayerAPI.get_peers`.
  func _get_peer_ids() -> PackedInt32Array: pass

  ## Callback for `MultiplayerAPI.get_remote_sender_id`.
  func _get_remote_sender_id() -> int: pass

  ## Callback for `MultiplayerAPI.get_unique_id`.
  func _get_unique_id() -> int: pass

  ## Callback for `MultiplayerAPI.object_configuration_add`.
  func _object_configuration_add(object: Object, configuration: Variant) -> int: pass

  ## Callback for `MultiplayerAPI.object_configuration_remove`.
  func _object_configuration_remove(object: Object, configuration: Variant) -> int: pass

  ## Callback for `MultiplayerAPI.poll`.
  func _poll() -> int: pass

  ## Callback for `MultiplayerAPI.rpc`.
  func _rpc(peer: int, object: Object, method: StringName, args: Array) -> int: pass

  ## Called when the `MultiplayerAPI.multiplayer_peer` is set.
  func _set_multiplayer_peer(multiplayer_peer: MultiplayerPeer) -> void: pass
