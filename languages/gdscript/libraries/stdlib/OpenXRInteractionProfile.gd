## Suggested bindings object for OpenXR.
class OpenXRInteractionProfile extends Resource:

  ## Retrieve the binding at this index.
  func get_binding(index: int) -> OpenXRIPBinding: pass

  ## Get the number of bindings in this interaction profile.
  func get_binding_count() -> int: pass

  ## Get the `OpenXRBindingModifier` at this index.
  func get_binding_modifier(index: int) -> OpenXRIPBindingModifier: pass

  ## Get the number of binding modifiers in this interaction profile.
  func get_binding_modifier_count() -> int: pass

  ## Binding modifiers for this interaction profile.
  var binding_modifiers: Array

  ## Action bindings for this interaction profile.
  var bindings: Array

  ## The interaction profile path identifying the XR device.
  var interaction_profile_path: String
