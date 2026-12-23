## Base class to add support for specific image formats.
class ImageFormatLoader extends RefCounted:

  ## Default loading behavior. No processing is applied to the image.
  const FLAG_NONE = 0

  ## If set, the image is converted from sRGB to linear encoding.
  const FLAG_FORCE_LINEAR = 1

  ## If set, a predefined color map is applied to the image. Used when [member ResourceImporterTexture.editor/convert_colors_with_editor_theme] is `true`.
  const FLAG_CONVERT_COLORS = 2
