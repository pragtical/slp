## A comparison function for common types within the visual shader graph.
class VisualShaderNodeCompare extends VisualShaderNode:

  ## Extra condition which is applied if `type` is set to `CTYPE_VECTOR_3D`.
  var condition: int

  ## A comparison function.
  var function: int

  ## The type to be used in the comparison.
  var type: int

  ## A floating-point scalar.
  const CTYPE_SCALAR = 0

  ## An integer scalar.
  const CTYPE_SCALAR_INT = 1

  ## An unsigned integer scalar.
  const CTYPE_SCALAR_UINT = 2

  ## A 2D vector type.
  const CTYPE_VECTOR_2D = 3

  ## A 3D vector type.
  const CTYPE_VECTOR_3D = 4

  ## A 4D vector type.
  const CTYPE_VECTOR_4D = 5

  ## A boolean type.
  const CTYPE_BOOLEAN = 6

  ## A transform (`mat4`) type.
  const CTYPE_TRANSFORM = 7

  ## Represents the size of the `ComparisonType` enum.
  const CTYPE_MAX = 8

  ## Comparison for equality (`a == b`).
  const FUNC_EQUAL = 0

  ## Comparison for inequality (`a != b`).
  const FUNC_NOT_EQUAL = 1

  ## Comparison for greater than (`a > b`). Cannot be used if `type` set to `CTYPE_BOOLEAN` or `CTYPE_TRANSFORM`.
  const FUNC_GREATER_THAN = 2

  ## Comparison for greater than or equal (`a >= b`). Cannot be used if `type` set to `CTYPE_BOOLEAN` or `CTYPE_TRANSFORM`.
  const FUNC_GREATER_THAN_EQUAL = 3

  ## Comparison for less than (`a < b`). Cannot be used if `type` set to `CTYPE_BOOLEAN` or `CTYPE_TRANSFORM`.
  const FUNC_LESS_THAN = 4

  ## Comparison for less than or equal (`a <= b`). Cannot be used if `type` set to `CTYPE_BOOLEAN` or `CTYPE_TRANSFORM`.
  const FUNC_LESS_THAN_EQUAL = 5

  ## Represents the size of the `Function` enum.
  const FUNC_MAX = 6

  ## The result will be `true` if all components in the vector satisfy the comparison condition.
  const COND_ALL = 0

  ## The result will be `true` if any component in the vector satisfies the comparison condition.
  const COND_ANY = 1

  ## Represents the size of the `Condition` enum.
  const COND_MAX = 2
