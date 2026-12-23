## Defines a binding between an `OpenXRAction` and an XR input or output.
class OpenXRIPBinding extends Resource:

  ## Add an input/output path to this binding.
  func add_path(path: String) -> void: pass

  ## Get the `OpenXRBindingModifier` at this index.
  func get_binding_modifier(index: int) -> OpenXRActionBindingModifier: pass

  ## Get the number of binding modifiers for this binding.
  func get_binding_modifier_count() -> int: pass

  ## Get the number of input/output paths in this binding.
  func get_path_count() -> int: pass

  ## Returns `true` if this input/output path is part of this binding.
  func has_path(path: String) -> bool: pass

  ## Removes this input/output path from this binding.
  func remove_path(path: String) -> void: pass

  ## `OpenXRAction` that is bound to `binding_path`.
  var action: OpenXRAction

  ## Binding modifiers for this binding.
  var binding_modifiers: Array

  ## Binding path that defines the input or output bound to `action`.
  var binding_path: String

  ## Paths that define the inputs or outputs bound on the device.
  var paths: PackedStringArray
