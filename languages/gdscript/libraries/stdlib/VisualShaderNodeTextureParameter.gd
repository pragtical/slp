## Performs a uniform texture lookup within the visual shader graph.
class VisualShaderNodeTextureParameter extends VisualShaderNodeParameter:

  ## Sets the default color if no texture is assigned to the uniform.
  var color_default: int

  ## Sets the texture filtering mode.
  var texture_filter: int

  ## Sets the texture repeating mode.
  var texture_repeat: int

  ## Sets the texture source mode. Used for reading from the screen, depth, or normal_roughness texture.
  var texture_source: int

  ## Defines the type of data provided by the source texture.
  var texture_type: int

  ## No hints are added to the uniform declaration.
  const TYPE_DATA = 0

  ## Adds `source_color` as hint to the uniform declaration for proper conversion from nonlinear sRGB encoding to linear encoding.
  const TYPE_COLOR = 1

  ## Adds `hint_normal` as hint to the uniform declaration, which internally converts the texture for proper usage as normal map.
  const TYPE_NORMAL_MAP = 2

  ## Adds `hint_anisotropy` as hint to the uniform declaration to use for a flowmap.
  const TYPE_ANISOTROPY = 3

  ## Represents the size of the `TextureType` enum.
  const TYPE_MAX = 4

  ## Defaults to fully opaque white color.
  const COLOR_DEFAULT_WHITE = 0

  ## Defaults to fully opaque black color.
  const COLOR_DEFAULT_BLACK = 1

  ## Defaults to fully transparent black color.
  const COLOR_DEFAULT_TRANSPARENT = 2

  ## Represents the size of the `ColorDefault` enum.
  const COLOR_DEFAULT_MAX = 3

  ## Sample the texture using the filter determined by the node this shader is attached to.
  const FILTER_DEFAULT = 0

  ## The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up close, and grainy from a distance (due to mipmaps not being sampled).
  const FILTER_NEAREST = 1

  ## The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up close, and grainy from a distance (due to mipmaps not being sampled).
  const FILTER_LINEAR = 2

  ## The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`). This makes the texture look pixelated from up close, and smooth from a distance.
  const FILTER_NEAREST_MIPMAP = 3

  ## The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`). This makes the texture look smooth from up close, and smooth from a distance.
  const FILTER_LINEAR_MIPMAP = 4

  ## The texture filter reads from the nearest pixel and blends between 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`) based on the angle between the surface and the camera view. This makes the texture look pixelated from up close, and smooth from a distance. Anisotropic filtering improves texture quality on surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering level can be changed by adjusting [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const FILTER_NEAREST_MIPMAP_ANISOTROPIC = 5

  ## The texture filter blends between the nearest 4 pixels and blends between 2 mipmaps (or uses the nearest mipmap if [member ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter] is `true`) based on the angle between the surface and the camera view. This makes the texture look smooth from up close, and smooth from a distance. Anisotropic filtering improves texture quality on surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering level can be changed by adjusting [member ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level].
  const FILTER_LINEAR_MIPMAP_ANISOTROPIC = 6

  ## Represents the size of the `TextureFilter` enum.
  const FILTER_MAX = 7

  ## Sample the texture using the repeat mode determined by the node this shader is attached to.
  const REPEAT_DEFAULT = 0

  ## Texture will repeat normally.
  const REPEAT_ENABLED = 1

  ## Texture will not repeat.
  const REPEAT_DISABLED = 2

  ## Represents the size of the `TextureRepeat` enum.
  const REPEAT_MAX = 3

  ## The texture source is not specified in the shader.
  const SOURCE_NONE = 0

  ## The texture source is the screen texture which captures all opaque objects drawn this frame.
  const SOURCE_SCREEN = 1

  ## The texture source is the depth texture from the depth prepass.
  const SOURCE_DEPTH = 2

  ## The texture source is the normal-roughness buffer from the depth prepass.
  const SOURCE_NORMAL_ROUGHNESS = 3

  ## Represents the size of the `TextureSource` enum.
  const SOURCE_MAX = 4
