## A vector operator to be used within the visual shader graph.
class VisualShaderNodeVectorOp extends VisualShaderNodeVectorBase:

  ## The operator to be used.
  var operator: int

  ## Adds two vectors.
  const OP_ADD = 0

  ## Subtracts a vector from a vector.
  const OP_SUB = 1

  ## Multiplies two vectors.
  const OP_MUL = 2

  ## Divides vector by vector.
  const OP_DIV = 3

  ## Returns the remainder of the two vectors.
  const OP_MOD = 4

  ## Returns the value of the first parameter raised to the power of the second, for each component of the vectors.
  const OP_POW = 5

  ## Returns the greater of two values, for each component of the vectors.
  const OP_MAX = 6

  ## Returns the lesser of two values, for each component of the vectors.
  const OP_MIN = 7

  ## Calculates the cross product of two vectors.
  const OP_CROSS = 8

  ## Returns the arc-tangent of the parameters.
  const OP_ATAN2 = 9

  ## Returns the vector that points in the direction of reflection. `a` is incident vector and `b` is the normal vector.
  const OP_REFLECT = 10

  ## Vector step operator. Returns `0.0` if `a` is smaller than `b` and `1.0` otherwise.
  const OP_STEP = 11

  ## Represents the size of the `Operator` enum.
  const OP_ENUM_SIZE = 12
