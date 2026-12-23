## Collection of `OpenXRAction` resources that make up an action set.
class OpenXRActionSet extends Resource:

  ## Add an action to this action set.
  func add_action(action: OpenXRAction) -> void: pass

  ## Retrieve the number of actions in our action set.
  func get_action_count() -> int: pass

  ## Remove an action from this action set.
  func remove_action(action: OpenXRAction) -> void: pass

  ## Collection of actions for this action set.
  var actions: Array

  ## The localized name of this action set.
  var localized_name: String

  ## The priority for this action set.
  var priority: int
