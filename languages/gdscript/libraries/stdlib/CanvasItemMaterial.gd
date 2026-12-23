## A material for `CanvasItem`s.
class CanvasItemMaterial extends Material:

  ## The manner in which a material's rendering is applied to underlying textures.
  var blend_mode: int

  ## The manner in which material reacts to lighting.
  var light_mode: int

  ## The number of columns in the spritesheet assigned as `Texture2D` for a `GPUParticles2D` or `CPUParticles2D`.
  var particles_anim_h_frames: int

  ## If `true`, the particles animation will loop.
  var particles_anim_loop: bool

  ## The number of rows in the spritesheet assigned as `Texture2D` for a `GPUParticles2D` or `CPUParticles2D`.
  var particles_anim_v_frames: int

  ## If `true`, enable spritesheet-based animation features when assigned to `GPUParticles2D` and `CPUParticles2D` nodes. The `ParticleProcessMaterial.anim_speed_max` or `CPUParticles2D.anim_speed_max` should also be set to a positive value for the animation to play.
  var particles_animation: bool

  ## Mix blending mode. Colors are assumed to be independent of the alpha (opacity) value.
  const BLEND_MODE_MIX = 0

  ## Additive blending mode.
  const BLEND_MODE_ADD = 1

  ## Subtractive blending mode.
  const BLEND_MODE_SUB = 2

  ## Multiplicative blending mode.
  const BLEND_MODE_MUL = 3

  ## Mix blending mode. Colors are assumed to be premultiplied by the alpha (opacity) value.
  const BLEND_MODE_PREMULT_ALPHA = 4

  ## Render the material using both light and non-light sensitive material properties.
  const LIGHT_MODE_NORMAL = 0

  ## Render the material as if there were no light.
  const LIGHT_MODE_UNSHADED = 1

  ## Render the material as if there were only light.
  const LIGHT_MODE_LIGHT_ONLY = 2
