## A material that processes blit calls to a DrawableTexture.
class BlitMaterial extends Material:

  ## The manner in which the newly blitted texture is blended with the original DrawableTexture.
  var blend_mode: int

  ## Mix blending mode. Colors are assumed to be independent of the alpha (opacity) value.
  const BLEND_MODE_MIX = 0

  ## Additive blending mode.
  const BLEND_MODE_ADD = 1

  ## Subtractive blending mode.
  const BLEND_MODE_SUB = 2

  ## Multiplicative blending mode.
  const BLEND_MODE_MUL = 3

  ## No blending mode, direct color copy.
  const BLEND_MODE_DISABLED = 4

  ## Mix blending mode. Colors are assumed to be premultiplied by the alpha (opacity) value.
  const BLEND_MODE_PREMULTIPLIED_ALPHA = 5
