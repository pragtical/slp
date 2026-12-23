## Pipeline specialization constant (used by `RenderingDevice`).
class RDPipelineSpecializationConstant extends RefCounted:

  ## The identifier of the specialization constant. This is a value starting from `0` and that increments for every different specialization constant for a given shader.
  var constant_id: int

  ## The specialization constant's value. Only `bool`, `int` and `float` types are valid for specialization constants.
  var value: Variant
