## Pipeline shader (used by `RenderingDevice`).
class RDPipelineShader extends RefCounted:

  ## Shader resource. The required stage is selected by the pipeline.
  var shader: RID

  ## Specialization constants applied to the selected shader stage at pipeline creation time.
  var specialization_constants: RDPipelineSpecializationConstant[]
