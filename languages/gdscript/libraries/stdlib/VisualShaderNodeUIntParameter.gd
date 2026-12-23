## A visual shader node for shader parameter (uniform) of type unsigned `int`.
class VisualShaderNodeUIntParameter extends VisualShaderNodeParameter:

  ## Default value of this parameter, which will be used if not set externally. `default_value_enabled` must be enabled; defaults to `0` otherwise.
  var default_value: int

  ## If `true`, the node will have a custom default value.
  var default_value_enabled: bool
