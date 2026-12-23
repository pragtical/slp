## Base class for audio effect resources.
class AudioEffect extends Resource:

  ## Override this method to customize the `AudioEffectInstance` created when this effect is applied on a bus in the editor's Audio panel, or through `AudioServer.add_bus_effect`.
  func _instantiate() -> AudioEffectInstance: pass
