## A state machine with multiple `AnimationRootNode`s, used by `AnimationTree`.
class AnimationNodeStateMachine extends AnimationRootNode:

  ## Adds a new animation node to the graph. The `position` is used for display in the editor.
  func add_node(name: StringName, node: AnimationNode, position: Vector2 = Vector2(0, 0)) -> void: pass

  ## Adds a transition between the given animation nodes.
  func add_transition(from: StringName, to: StringName, transition: AnimationNodeStateMachineTransition) -> void: pass

  ## Returns the draw offset of the graph. Used for display in the editor.
  func get_graph_offset() -> Vector2: pass

  ## Returns the animation node with the given name.
  func get_node(name: StringName) -> AnimationNode: pass

  ## Returns a list containing the names of all animation nodes in this state machine.
  func get_node_list() -> StringName[]: pass

  ## Returns the given animation node's name.
  func get_node_name(node: AnimationNode) -> StringName: pass

  ## Returns the given animation node's coordinates. Used for display in the editor.
  func get_node_position(name: StringName) -> Vector2: pass

  ## Returns the given transition.
  func get_transition(idx: int) -> AnimationNodeStateMachineTransition: pass

  ## Returns the number of connections in the graph.
  func get_transition_count() -> int: pass

  ## Returns the given transition's start node.
  func get_transition_from(idx: int) -> StringName: pass

  ## Returns the given transition's end node.
  func get_transition_to(idx: int) -> StringName: pass

  ## Returns `true` if the graph contains the given animation node.
  func has_node(name: StringName) -> bool: pass

  ## Returns `true` if there is a transition between the given animation nodes.
  func has_transition(from: StringName, to: StringName) -> bool: pass

  ## Deletes the given animation node from the graph.
  func remove_node(name: StringName) -> void: pass

  ## Deletes the transition between the two specified animation nodes.
  func remove_transition(from: StringName, to: StringName) -> void: pass

  ## Deletes the given transition by index.
  func remove_transition_by_index(idx: int) -> void: pass

  ## Renames the given animation node.
  func rename_node(name: StringName, new_name: StringName) -> void: pass

  ## Replaces the given animation node with a new animation node.
  func replace_node(name: StringName, node: AnimationNode) -> void: pass

  ## Sets the draw offset of the graph. Used for display in the editor.
  func set_graph_offset(offset: Vector2) -> void: pass

  ## Sets the animation node's coordinates. Used for display in the editor.
  func set_node_position(name: StringName, position: Vector2) -> void: pass

  ## If `true`, allows teleport to the self state with `AnimationNodeStateMachinePlayback.travel`. When the reset option is enabled in `AnimationNodeStateMachinePlayback.travel`, the animation is restarted. If `false`, nothing happens on the teleportation to the self state.
  var allow_transition_to_self: bool

  ## If `true`, treat the cross-fade to the start and end nodes as a blend with the RESET animation.
  var reset_ends: bool

  ## This property can define the process of transitions for different use cases. See also `AnimationNodeStateMachine.StateMachineType`.
  var state_machine_type: int

  ## Seeking to the beginning is treated as playing from the start state. Transition to the end state is treated as exiting the state machine.
  const STATE_MACHINE_TYPE_ROOT = 0

  ## Seeking to the beginning is treated as seeking to the beginning of the animation in the current state. Transition to the end state, or the absence of transitions in each state, is treated as exiting the state machine.
  const STATE_MACHINE_TYPE_NESTED = 1

  ## This is a grouped state machine that can be controlled from a parent state machine. It does not work independently. There must be a state machine with `state_machine_type` of `STATE_MACHINE_TYPE_ROOT` or `STATE_MACHINE_TYPE_NESTED` in the parent or ancestor.
  const STATE_MACHINE_TYPE_GROUPED = 2
