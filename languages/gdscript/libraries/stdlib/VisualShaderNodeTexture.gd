## Performs a 2D texture lookup within the visual shader graph.
class VisualShaderNodeTexture extends VisualShaderNode:

  ## Determines the source for the lookup.
  var source: int

  ## The source texture, if needed for the selected `source`.
  var texture: Texture2D

  ## Specifies the type of the texture if `source` is set to `SOURCE_TEXTURE`.
  var texture_type: int

  ## Use the texture given as an argument for this function.
  const SOURCE_TEXTURE = 0

  ## Use the current viewport's texture as the source.
  const SOURCE_SCREEN = 1

  ## Use the texture from this shader's texture built-in (e.g. a texture of a `Sprite2D`).
  const SOURCE_2D_TEXTURE = 2

  ## Use the texture from this shader's normal map built-in.
  const SOURCE_2D_NORMAL = 3

  ## Use the depth texture captured during the depth prepass. Only available when the depth prepass is used (i.e. in spatial shaders and in the forward_plus or gl_compatibility renderers).
  const SOURCE_DEPTH = 4

  ## Use the texture provided in the input port for this function.
  const SOURCE_PORT = 5

  ## Use the normal buffer captured during the depth prepass. Only available when the normal-roughness buffer is available (i.e. in spatial shaders and in the forward_plus renderer).
  const SOURCE_3D_NORMAL = 6

  ## Use the roughness buffer captured during the depth prepass. Only available when the normal-roughness buffer is available (i.e. in spatial shaders and in the forward_plus renderer).
  const SOURCE_ROUGHNESS = 7

  ## Represents the size of the `Source` enum.
  const SOURCE_MAX = 8

  ## No hints are added to the uniform declaration.
  const TYPE_DATA = 0

  ## Adds `source_color` as hint to the uniform declaration for proper conversion from nonlinear sRGB encoding to linear encoding.
  const TYPE_COLOR = 1

  ## Adds `hint_normal` as hint to the uniform declaration, which internally converts the texture for proper usage as normal map.
  const TYPE_NORMAL_MAP = 2

  ## Represents the size of the `TextureType` enum.
  const TYPE_MAX = 3
