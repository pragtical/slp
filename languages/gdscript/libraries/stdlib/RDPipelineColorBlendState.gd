## Pipeline color blend state (used by `RenderingDevice`).
class RDPipelineColorBlendState extends RefCounted:

  ## The attachments that are blended together.
  var attachments: RDPipelineColorBlendStateAttachment[]

  ## The constant color to blend with. See also `RenderingDevice.draw_list_set_blend_constants`.
  var blend_constant: Color

  ## If `true`, performs the logic operation defined in `logic_op`.
  var enable_logic_op: bool

  ## The logic operation to perform for blending. Only effective if `enable_logic_op` is `true`.
  var logic_op: int
