## Texture with optional normal and specular maps for use in 2D rendering.
class CanvasTexture extends Texture2D:

  ## The diffuse (color) texture to use. This is the main texture you want to set in most cases.
  var diffuse_texture: Texture2D

  ## The normal map texture to use. Only has a visible effect if `Light2D`s are affecting this `CanvasTexture`.
  var normal_texture: Texture2D

  ## Overrides `Resource.resource_local_to_scene` on `CanvasTexture`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## The multiplier for specular reflection colors. The `Light2D`'s color is also taken into account when determining the reflection color. Only has a visible effect if `Light2D`s are affecting this `CanvasTexture`.
  var specular_color: Color

  ## The specular exponent for `Light2D` specular reflections. Higher values result in a more glossy/"wet" look, with reflections becoming more localized and less visible overall. The default value of `1.0` disables specular reflections entirely. Only has a visible effect if `Light2D`s are affecting this `CanvasTexture`.
  var specular_shininess: float

  ## The specular map to use for `Light2D` specular reflections. This should be a grayscale or colored texture, with brighter areas resulting in a higher `specular_shininess` value. Using a colored `specular_texture` allows controlling specular shininess on a per-channel basis. Only has a visible effect if `Light2D`s are affecting this `CanvasTexture`.
  var specular_texture: Texture2D

  ## The texture filtering mode to use when drawing this `CanvasTexture`.
  var texture_filter: int

  ## The texture repeat mode to use when drawing this `CanvasTexture`.
  var texture_repeat: int
