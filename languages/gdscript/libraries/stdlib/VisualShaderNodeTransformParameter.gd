## A `Transform3D` parameter for use within the visual shader graph.
class VisualShaderNodeTransformParameter extends VisualShaderNodeParameter:

  ## A default value to be assigned within the shader.
  var default_value: Transform3D

  ## Enables usage of the `default_value`.
  var default_value_enabled: bool
