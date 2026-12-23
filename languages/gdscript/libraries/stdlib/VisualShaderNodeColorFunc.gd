## A `Color` function to be used within the visual shader graph.
class VisualShaderNodeColorFunc extends VisualShaderNode:

  ## A function to be applied to the input color.
  var function: int

  ## Converts the color to grayscale using the following formula:
  const FUNC_GRAYSCALE = 0

  ## Converts HSV vector to RGB equivalent.
  const FUNC_HSV2RGB = 1

  ## Converts RGB vector to HSV equivalent.
  const FUNC_RGB2HSV = 2

  ## Applies sepia tone effect using the following formula:
  const FUNC_SEPIA = 3

  ## Converts color from linear encoding to nonlinear sRGB encoding using the following formula:
  const FUNC_LINEAR_TO_SRGB = 4

  ## Converts color from nonlinear sRGB encoding to linear encoding using the following formula:
  const FUNC_SRGB_TO_LINEAR = 5

  ## Represents the size of the `Function` enum.
  const FUNC_MAX = 6
