## A scalar float parameter to be used within the visual shader graph.
class VisualShaderNodeFloatParameter extends VisualShaderNodeParameter:

  ## A default value to be assigned within the shader.
  var default_value: float

  ## Enables usage of the `default_value`.
  var default_value_enabled: bool

  ## A hint applied to the uniform, which controls the values it can take when set through the Inspector.
  var hint: int

  ## Minimum value for range hints. Used if `hint` is set to `HINT_RANGE` or `HINT_RANGE_STEP`.
  var max: float

  ## Maximum value for range hints. Used if `hint` is set to `HINT_RANGE` or `HINT_RANGE_STEP`.
  var min: float

  ## Step (increment) value for the range hint with step. Used if `hint` is set to `HINT_RANGE_STEP`.
  var step: float

  ## No hint used.
  const HINT_NONE = 0

  ## A range hint for scalar value, which limits possible input values between `min` and `max`. Translated to `hint_range(min, max)` in shader code.
  const HINT_RANGE = 1

  ## A range hint for scalar value with step, which limits possible input values between `min` and `max`, with a step (increment) of `step`). Translated to `hint_range(min, max, step)` in shader code.
  const HINT_RANGE_STEP = 2

  ## Represents the size of the `Hint` enum.
  const HINT_MAX = 3
