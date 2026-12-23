## A base node for nodes which samples 3D textures in the visual shader graph.
class VisualShaderNodeSample3D extends VisualShaderNode:

  ## An input source type.
  var source: int

  ## Creates internal uniform and provides a way to assign it within node.
  const SOURCE_TEXTURE = 0

  ## Use the uniform texture from sampler port.
  const SOURCE_PORT = 1

  ## Represents the size of the `Source` enum.
  const SOURCE_MAX = 2
