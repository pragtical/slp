## A `Cubemap` sampling node to be used within the visual shader graph.
class VisualShaderNodeCubemap extends VisualShaderNode:

  ## The `Cubemap` texture to sample when using `SOURCE_TEXTURE` as `source`.
  var cube_map: TextureLayered

  ## Defines which source should be used for the sampling.
  var source: int

  ## Defines the type of data provided by the source texture.
  var texture_type: int

  ## Use the `Cubemap` set via `cube_map`. If this is set to `source`, the `samplerCube` port is ignored.
  const SOURCE_TEXTURE = 0

  ## Use the `Cubemap` sampler reference passed via the `samplerCube` port. If this is set to `source`, the `cube_map` texture is ignored.
  const SOURCE_PORT = 1

  ## Represents the size of the `Source` enum.
  const SOURCE_MAX = 2

  ## No hints are added to the uniform declaration.
  const TYPE_DATA = 0

  ## Adds `source_color` as hint to the uniform declaration for proper conversion from nonlinear sRGB encoding to linear encoding.
  const TYPE_COLOR = 1

  ## Adds `hint_normal` as hint to the uniform declaration, which internally converts the texture for proper usage as normal map.
  const TYPE_NORMAL_MAP = 2

  ## Represents the size of the `TextureType` enum.
  const TYPE_MAX = 3
