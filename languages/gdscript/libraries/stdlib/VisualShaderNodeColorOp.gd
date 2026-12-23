## A `Color` operator to be used within the visual shader graph.
class VisualShaderNodeColorOp extends VisualShaderNode:

  ## An operator to be applied to the inputs.
  var operator: int

  ## Produce a screen effect with the following formula:
  const OP_SCREEN = 0

  ## Produce a difference effect with the following formula:
  const OP_DIFFERENCE = 1

  ## Produce a darken effect with the following formula:
  const OP_DARKEN = 2

  ## Produce a lighten effect with the following formula:
  const OP_LIGHTEN = 3

  ## Produce an overlay effect with the following formula:
  const OP_OVERLAY = 4

  ## Produce a dodge effect with the following formula:
  const OP_DODGE = 5

  ## Produce a burn effect with the following formula:
  const OP_BURN = 6

  ## Produce a soft light effect with the following formula:
  const OP_SOFT_LIGHT = 7

  ## Produce a hard light effect with the following formula:
  const OP_HARD_LIGHT = 8

  ## Represents the size of the `Operator` enum.
  const OP_MAX = 9
