## A visual shader node for shader parameter (uniform) of type `int`.
class VisualShaderNodeIntParameter extends VisualShaderNodeParameter:

  ## Default value of this parameter, which will be used if not set externally. `default_value_enabled` must be enabled; defaults to `0` otherwise.
  var default_value: int

  ## If `true`, the node will have a custom default value.
  var default_value_enabled: bool

  ## The names used for the enum select in the editor. `hint` must be `HINT_ENUM` for this to take effect.
  var enum_names: PackedStringArray

  ## Range hint of this node. Use it to customize valid parameter range.
  var hint: int

  ## The maximum value this parameter can take. `hint` must be either `HINT_RANGE` or `HINT_RANGE_STEP` for this to take effect.
  var max: int

  ## The minimum value this parameter can take. `hint` must be either `HINT_RANGE` or `HINT_RANGE_STEP` for this to take effect.
  var min: int

  ## The step between parameter's values. Forces the parameter to be a multiple of the given value. `hint` must be `HINT_RANGE_STEP` for this to take effect.
  var step: int

  ## The parameter will not constrain its value.
  const HINT_NONE = 0

  ## The parameter's value must be within the specified `min`/`max` range.
  const HINT_RANGE = 1

  ## The parameter's value must be within the specified range, with the given `step` between values.
  const HINT_RANGE_STEP = 2

  ## The parameter uses an enum to associate preset values to names in the editor.
  const HINT_ENUM = 3

  ## Represents the size of the `Hint` enum.
  const HINT_MAX = 4
