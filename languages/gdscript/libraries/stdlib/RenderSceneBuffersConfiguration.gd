## Configuration object used to setup a `RenderSceneBuffers` object.
class RenderSceneBuffersConfiguration extends RefCounted:

  ## Level of the anisotropic filter.
  var anisotropic_filtering_level: int

  ## FSR Sharpness applicable if FSR upscaling is used.
  var fsr_sharpness: float

  ## The size of the 3D render buffer used for rendering.
  var internal_size: Vector2i

  ## The MSAA mode we're using for 3D rendering.
  var msaa_3d: int

  ## The render target associated with these buffer.
  var render_target: RID

  ## The requested scaling mode with which we upscale/downscale if `internal_size` and `target_size` are not equal.
  var scaling_3d_mode: int

  ## The requested screen space AA applied in post processing.
  var screen_space_aa: int

  ## The target (upscale) size if scaling is used.
  var target_size: Vector2i

  ## Bias applied to mipmaps.
  var texture_mipmap_bias: float

  ## The number of views we're rendering.
  var view_count: int
