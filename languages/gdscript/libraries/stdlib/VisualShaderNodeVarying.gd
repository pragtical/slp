## A visual shader node that represents a "varying" shader value.
class VisualShaderNodeVarying extends VisualShaderNode:

  ## Name of the variable. Must be unique.
  var varying_name: String

  ## Type of the variable. Determines where the variable can be accessed.
  var varying_type: int
