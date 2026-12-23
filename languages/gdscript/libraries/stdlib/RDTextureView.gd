## Texture view (used by `RenderingDevice`).
class RDTextureView extends RefCounted:

  ## Optional override for the data format to return sampled values in. The corresponding `RDTextureFormat` must have had this added as a shareable format. The default value of `RenderingDevice.DATA_FORMAT_MAX` does not override the format.
  var format_override: int

  ## The channel to sample when sampling the alpha channel.
  var swizzle_a: int

  ## The channel to sample when sampling the blue color channel.
  var swizzle_b: int

  ## The channel to sample when sampling the green color channel.
  var swizzle_g: int

  ## The channel to sample when sampling the red color channel.
  var swizzle_r: int
