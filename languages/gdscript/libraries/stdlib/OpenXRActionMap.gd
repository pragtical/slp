## Collection of `OpenXRActionSet` and `OpenXRInteractionProfile` resources for the OpenXR module.
class OpenXRActionMap extends Resource:

  ## Add an action set.
  func add_action_set(action_set: OpenXRActionSet) -> void: pass

  ## Add an interaction profile.
  func add_interaction_profile(interaction_profile: OpenXRInteractionProfile) -> void: pass

  ## Setup this action set with our default actions.
  func create_default_action_sets() -> void: pass

  ## Retrieve an action set by name.
  func find_action_set(name: String) -> OpenXRActionSet: pass

  ## Find an interaction profile by its name (path).
  func find_interaction_profile(name: String) -> OpenXRInteractionProfile: pass

  ## Retrieve the action set at this index.
  func get_action_set(idx: int) -> OpenXRActionSet: pass

  ## Retrieve the number of actions sets in our action map.
  func get_action_set_count() -> int: pass

  ## Get the interaction profile at this index.
  func get_interaction_profile(idx: int) -> OpenXRInteractionProfile: pass

  ## Retrieve the number of interaction profiles in our action map.
  func get_interaction_profile_count() -> int: pass

  ## Remove an action set.
  func remove_action_set(action_set: OpenXRActionSet) -> void: pass

  ## Remove an interaction profile.
  func remove_interaction_profile(interaction_profile: OpenXRInteractionProfile) -> void: pass

  ## Collection of `OpenXRActionSet`s that are part of this action map.
  var action_sets: Array

  ## Collection of `OpenXRInteractionProfile`s that are part of this action map.
  var interaction_profiles: Array
