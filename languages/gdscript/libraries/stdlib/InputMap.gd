## A singleton that manages all `InputEventAction`s.
class InputMap extends Object:

  ## Adds an `InputEvent` to an action. This `InputEvent` will trigger the action.
  func action_add_event(action: StringName, event: InputEvent) -> void: pass

  ## Removes an `InputEvent` from an action.
  func action_erase_event(action: StringName, event: InputEvent) -> void: pass

  ## Removes all events from an action.
  func action_erase_events(action: StringName) -> void: pass

  ## Returns a deadzone value for the action.
  func action_get_deadzone(action: StringName) -> float: pass

  ## Returns an array of `InputEvent`s associated with a given action.
  func action_get_events(action: StringName) -> InputEvent[]: pass

  ## Returns `true` if the action has the given `InputEvent` associated with it.
  func action_has_event(action: StringName, event: InputEvent) -> bool: pass

  ## Sets a deadzone value for the action.
  func action_set_deadzone(action: StringName, deadzone: float) -> void: pass

  ## Adds an empty action to the `InputMap` with a configurable `deadzone`.
  func add_action(action: StringName, deadzone: float = 0.2) -> void: pass

  ## Removes an action from the `InputMap`.
  func erase_action(action: StringName) -> void: pass

  ## Returns `true` if the given event is part of an existing action. This method ignores keyboard modifiers if the given `InputEvent` is not pressed (for proper release detection). See `action_has_event` if you don't want this behavior.
  func event_is_action(event: InputEvent, action: StringName, exact_match: bool = false) -> bool: pass

  ## Returns the human-readable description of the given action.
  func get_action_description(action: StringName) -> String: pass

  ## Returns an array of all actions in the `InputMap`.
  func get_actions() -> StringName[]: pass

  ## Returns `true` if the `InputMap` has a registered action with the given name.
  func has_action(action: StringName) -> bool: pass

  ## Clears all `InputEventAction` in the `InputMap` and load it anew from `ProjectSettings`.
  func load_from_project_settings() -> void: pass

  ## Emitted when the `ProjectSettings` `InputMap` has been loaded.
  signal project_settings_loaded()
