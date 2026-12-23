## This resource allows for creating a custom rendering effect.
class CompositorEffect extends Resource:

  ## Implement this function with your custom rendering code. `effect_callback_type` should always match the effect callback type you've specified in `effect_callback_type`. `render_data` provides access to the rendering state, it is only valid during rendering and should not be stored.
  func _render_callback(effect_callback_type: int, render_data: RenderData) -> void: pass

  ## If `true` and MSAA is enabled, this will trigger a color buffer resolve before the effect is run.
  var access_resolved_color: bool

  ## If `true` and MSAA is enabled, this will trigger a depth buffer resolve before the effect is run.
  var access_resolved_depth: bool

  ## The type of effect that is implemented, determines at what stage of rendering the callback is called.
  var effect_callback_type: int

  ## If `true` this rendering effect is applied to any viewport it is added to.
  var enabled: bool

  ## If `true` this triggers motion vectors being calculated during the opaque render state.
  var needs_motion_vectors: bool

  ## If `true` this triggers normal and roughness data to be output during our depth pre-pass, only applicable for the Forward+ renderer.
  var needs_normal_roughness: bool

  ## If `true` this triggers specular data being rendered to a separate buffer and combined after effects have been applied, only applicable for the Forward+ renderer.
  var needs_separate_specular: bool

  ## The callback is called before our opaque rendering pass, but after depth prepass (if applicable).
  const EFFECT_CALLBACK_TYPE_PRE_OPAQUE = 0

  ## The callback is called after our opaque rendering pass, but before our sky is rendered.
  const EFFECT_CALLBACK_TYPE_POST_OPAQUE = 1

  ## The callback is called after our sky is rendered, but before our back buffers are created (and if enabled, before subsurface scattering and/or screen space reflections).
  const EFFECT_CALLBACK_TYPE_POST_SKY = 2

  ## The callback is called before our transparent rendering pass, but after our sky is rendered and we've created our back buffers.
  const EFFECT_CALLBACK_TYPE_PRE_TRANSPARENT = 3

  ## The callback is called after our transparent rendering pass, but before any built-in post-processing effects and output to our render target.
  const EFFECT_CALLBACK_TYPE_POST_TRANSPARENT = 4

  ## Represents the size of the `EffectCallbackType` enum.
  const EFFECT_CALLBACK_TYPE_MAX = 5
