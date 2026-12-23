## This class allows for a RenderSceneBuffer implementation to be made in GDExtension.
class RenderSceneBuffersExtension extends RenderSceneBuffers:

  ## Implement this in GDExtension to handle the (re)sizing of a viewport.
  func _configure(config: RenderSceneBuffersConfiguration) -> void: pass

  ## Implement this in GDExtension to change the anisotropic filtering level.
  func _set_anisotropic_filtering_level(anisotropic_filtering_level: int) -> void: pass

  ## Implement this in GDExtension to record a new FSR sharpness value.
  func _set_fsr_sharpness(fsr_sharpness: float) -> void: pass

  ## Implement this in GDExtension to change the texture mipmap bias.
  func _set_texture_mipmap_bias(texture_mipmap_bias: float) -> void: pass

  ## Implement this in GDExtension to react to the debanding flag changing.
  func _set_use_debanding(use_debanding: bool) -> void: pass
