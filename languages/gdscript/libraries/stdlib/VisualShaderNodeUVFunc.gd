## Contains functions to modify texture coordinates (`uv`) to be used within the visual shader graph.
class VisualShaderNodeUVFunc extends VisualShaderNode:

  ## A function to be applied to the texture coordinates.
  var function: int

  ## Translates `uv` by using `scale` and `offset` values using the following formula: `uv = uv + offset * scale`. `uv` port is connected to `UV` built-in by default.
  const FUNC_PANNING = 0

  ## Scales `uv` by using `scale` and `pivot` values using the following formula: `uv = (uv - pivot) * scale + pivot`. `uv` port is connected to `UV` built-in by default.
  const FUNC_SCALING = 1

  ## Represents the size of the `Function` enum.
  const FUNC_MAX = 2
