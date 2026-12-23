## A base type for the nodes that perform vector operations within the visual shader graph.
class VisualShaderNodeVectorBase extends VisualShaderNode:

  ## A vector type that this operation is performed on.
  var op_type: int

  ## A 2D vector type.
  const OP_TYPE_VECTOR_2D = 0

  ## A 3D vector type.
  const OP_TYPE_VECTOR_3D = 1

  ## A 4D vector type.
  const OP_TYPE_VECTOR_4D = 2

  ## Represents the size of the `OpType` enum.
  const OP_TYPE_MAX = 3
