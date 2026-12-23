## An abstraction of a serialized scene.
class PackedScene extends Resource:

  ## Returns `true` if the scene file has nodes.
  func can_instantiate() -> bool: pass

  ## Returns the `SceneState` representing the scene file contents.
  func get_state() -> SceneState: pass

  ## Instantiates the scene's node hierarchy. Triggers child scene instantiation(s). Triggers a `Node.NOTIFICATION_SCENE_INSTANTIATED` notification on the root node.
  func instantiate(edit_state: int = 0) -> Node: pass

  ## Packs the `path` node, and all owned sub-nodes, into this `PackedScene`. Any existing data will be cleared. See `Node.owner`.
  func pack(path: Node) -> int: pass

  ## If passed to `instantiate`, blocks edits to the scene state.
  const GEN_EDIT_STATE_DISABLED = 0

  ## If passed to `instantiate`, provides local scene resources to the local scene.
  const GEN_EDIT_STATE_INSTANCE = 1

  ## If passed to `instantiate`, provides local scene resources to the local scene. Only the main scene should receive the main edit state.
  const GEN_EDIT_STATE_MAIN = 2

  ## It's similar to `GEN_EDIT_STATE_MAIN`, but for the case where the scene is being instantiated to be the base of another one.
  const GEN_EDIT_STATE_MAIN_INHERITED = 3
