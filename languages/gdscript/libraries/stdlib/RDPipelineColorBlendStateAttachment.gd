## Pipeline color blend state attachment (used by `RenderingDevice`).
class RDPipelineColorBlendStateAttachment extends RefCounted:

  ## Convenience method to perform standard mix blending with straight (non-premultiplied) alpha. This sets `enable_blend` to `true`, `src_color_blend_factor` to `RenderingDevice.BLEND_FACTOR_SRC_ALPHA`, `dst_color_blend_factor` to `RenderingDevice.BLEND_FACTOR_ONE_MINUS_SRC_ALPHA`, `src_alpha_blend_factor` to `RenderingDevice.BLEND_FACTOR_SRC_ALPHA` and `dst_alpha_blend_factor` to `RenderingDevice.BLEND_FACTOR_ONE_MINUS_SRC_ALPHA`.
  func set_as_mix() -> void: pass

  ## The blend mode to use for the alpha channel.
  var alpha_blend_op: int

  ## The blend mode to use for the red/green/blue color channels.
  var color_blend_op: int

  ## Controls how the blend factor for the alpha channel is determined based on the destination's fragments.
  var dst_alpha_blend_factor: int

  ## Controls how the blend factor for the color channels is determined based on the destination's fragments.
  var dst_color_blend_factor: int

  ## If `true`, performs blending between the source and destination according to the factors defined in `src_color_blend_factor`, `dst_color_blend_factor`, `src_alpha_blend_factor` and `dst_alpha_blend_factor`. The blend modes `color_blend_op` and `alpha_blend_op` are also taken into account, with `write_r`, `write_g`, `write_b` and `write_a` controlling the output.
  var enable_blend: bool

  ## Controls how the blend factor for the alpha channel is determined based on the source's fragments.
  var src_alpha_blend_factor: int

  ## Controls how the blend factor for the color channels is determined based on the source's fragments.
  var src_color_blend_factor: int

  ## If `true`, writes the new alpha channel to the final result.
  var write_a: bool

  ## If `true`, writes the new blue color channel to the final result.
  var write_b: bool

  ## If `true`, writes the new green color channel to the final result.
  var write_g: bool

  ## If `true`, writes the new red color channel to the final result.
  var write_r: bool
