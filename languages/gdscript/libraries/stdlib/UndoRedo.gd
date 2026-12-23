## Provides a high-level interface for implementing undo and redo operations.
class UndoRedo extends Object:

  ## Register a `Callable` that will be called when the action is committed.
  func add_do_method(callable: Callable) -> void: pass

  ## Register a `property` that would change its value to `value` when the action is committed.
  func add_do_property(object: Object, property: StringName, value: Variant) -> void: pass

  ## Register a reference to an object that will be erased if the "do" history is deleted. This is useful for objects added by the "do" action and removed by the "undo" action.
  func add_do_reference(object: Object) -> void: pass

  ## Register a `Callable` that will be called when the action is undone.
  func add_undo_method(callable: Callable) -> void: pass

  ## Register a `property` that would change its value to `value` when the action is undone.
  func add_undo_property(object: Object, property: StringName, value: Variant) -> void: pass

  ## Register a reference to an object that will be erased if the "undo" history is deleted. This is useful for objects added by the "undo" action and removed by the "do" action.
  func add_undo_reference(object: Object) -> void: pass

  ## Clear the undo/redo history and associated references.
  func clear_history(increase_version: bool = true) -> void: pass

  ## Commit the action. If `execute` is `true` (which it is by default), all "do" methods/properties are called/set when this function is called.
  func commit_action(execute: bool = true) -> void: pass

  ## Create a new action. After this is called, do all your calls to `add_do_method`, `add_undo_method`, `add_do_property`, and `add_undo_property`, then commit the action with `commit_action`.
  func create_action(name: String, merge_mode: int = 0, backward_undo_ops: bool = false) -> void: pass

  ## Stops marking operations as to be processed even if the action gets merged with another in the `MERGE_ENDS` mode. See `start_force_keep_in_merge_ends`.
  func end_force_keep_in_merge_ends() -> void: pass

  ## Gets the action name from its index.
  func get_action_name(id: int) -> String: pass

  ## Gets the index of the current action.
  func get_current_action() -> int: pass

  ## Gets the name of the current action, equivalent to `get_action_name(get_current_action())`.
  func get_current_action_name() -> String: pass

  ## Returns how many elements are in the history.
  func get_history_count() -> int: pass

  ## Gets the version. Every time a new action is committed, the `UndoRedo`'s version number is increased automatically.
  func get_version() -> int: pass

  ## Returns `true` if a "redo" action is available.
  func has_redo() -> bool: pass

  ## Returns `true` if an "undo" action is available.
  func has_undo() -> bool: pass

  ## Returns `true` if the `UndoRedo` is currently committing the action, i.e. running its "do" method or property change (see `commit_action`).
  func is_committing_action() -> bool: pass

  ## Redo the last action. Returns `false` if there was no action to redo.
  func redo() -> bool: pass

  ## Marks the next "do" and "undo" operations to be processed even if the action gets merged with another in the `MERGE_ENDS` mode. Return to normal operation using `end_force_keep_in_merge_ends`.
  func start_force_keep_in_merge_ends() -> void: pass

  ## Undo the last action. Returns `false` if there was no action to undo.
  func undo() -> bool: pass

  ## Called when `undo` or `redo` was called.
  signal version_changed()

  ## The maximum number of steps that can be stored in the undo/redo history. If the number of stored steps exceeds this limit, older steps are removed from history and can no longer be reached by calling `undo`. A value of `0` or lower means no limit.
  var max_steps: int

  ## Makes "do"/"undo" operations stay in separate actions.
  const MERGE_DISABLE = 0

  ## Merges this action with the previous one if they have the same name. Keeps only the first action's "undo" operations and the last action's "do" operations. Useful for sequential changes to a single value.
  const MERGE_ENDS = 1

  ## Merges this action with the previous one if they have the same name.
  const MERGE_ALL = 2
