## Represents a glTF texture sampler
class GLTFTextureSampler extends Resource:

  ## Texture's magnification filter, used when texture appears larger on screen than the source image.
  var mag_filter: int

  ## Texture's minification filter, used when the texture appears smaller on screen than the source image.
  var min_filter: int

  ## Wrapping mode to use for S-axis (horizontal) texture coordinates.
  var wrap_s: int

  ## Wrapping mode to use for T-axis (vertical) texture coordinates.
  var wrap_t: int
