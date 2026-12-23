## Automatically replicates spawnable nodes from the authority to other multiplayer peers.
class MultiplayerSpawner extends Node:

  ## Adds a scene path to spawnable scenes, making it automatically replicated from the multiplayer authority to other peers when added as children of the node pointed by `spawn_path`.
  func add_spawnable_scene(path: String) -> void: pass

  ## Clears all spawnable scenes. Does not despawn existing instances on remote peers.
  func clear_spawnable_scenes() -> void: pass

  ## Returns the spawnable scene path by index.
  func get_spawnable_scene(index: int) -> String: pass

  ## Returns the count of spawnable scene paths.
  func get_spawnable_scene_count() -> int: pass

  ## Requests a custom spawn, with `data` passed to `spawn_function` on all peers. Returns the locally spawned node instance already inside the scene tree, and added as a child of the node pointed by `spawn_path`.
  func spawn(data: Variant = null) -> Node: pass

  ## Emitted when a spawnable scene or custom spawn was despawned by the multiplayer authority. Only called on remote peers.
  signal despawned(node: Node)

  ## Emitted when a spawnable scene or custom spawn was spawned by the multiplayer authority. Only called on remote peers.
  signal spawned(node: Node)

  ## Method called on all peers when a custom `spawn` is requested by the authority. Will receive the `data` parameter, and should return a `Node` that is not in the scene tree.
  var spawn_function: Callable

  ## Maximum number of nodes allowed to be spawned by this spawner. Includes both spawnable scenes and custom spawns.
  var spawn_limit: int

  ## Path to the spawn root. Spawnable scenes that are added as direct children are replicated to other peers.
  var spawn_path: NodePath
