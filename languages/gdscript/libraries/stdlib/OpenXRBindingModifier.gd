## Binding modifier base class.
class OpenXRBindingModifier extends Resource:

  ## Return the description of this class that is used for the title bar of the binding modifier editor.
  func _get_description() -> String: pass

  ## Returns the data that is sent to OpenXR when submitting the suggested interacting bindings this modifier is a part of.
  func _get_ip_modification() -> PackedByteArray: pass
