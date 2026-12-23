## Casts light in a 2D environment.
class Light2D extends Node2D:

  ## Returns the light's height, which is used in 2D normal mapping. See `PointLight2D.height` and `DirectionalLight2D.height`.
  func get_height() -> float: pass

  ## Sets the light's height, which is used in 2D normal mapping. See `PointLight2D.height` and `DirectionalLight2D.height`.
  func set_height(height: float) -> void: pass

  ## The Light2D's blend mode.
  var blend_mode: int

  ## The Light2D's `Color`.
  var color: Color

  ## If `true`, Light2D will only appear when editing the scene.
  var editor_only: bool

  ## If `true`, Light2D will emit light.
  var enabled: bool

  ## The Light2D's energy value. The larger the value, the stronger the light.
  var energy: float

  ## The layer mask. Only objects with a matching `CanvasItem.light_mask` will be affected by the Light2D. See also `shadow_item_cull_mask`, which affects which objects can cast shadows.
  var range_item_cull_mask: int

  ## Maximum layer value of objects that are affected by the Light2D.
  var range_layer_max: int

  ## Minimum layer value of objects that are affected by the Light2D.
  var range_layer_min: int

  ## Maximum `z` value of objects that are affected by the Light2D.
  var range_z_max: int

  ## Minimum `z` value of objects that are affected by the Light2D.
  var range_z_min: int

  ## `Color` of shadows cast by the Light2D.
  var shadow_color: Color

  ## If `true`, the Light2D will cast shadows.
  var shadow_enabled: bool

  ## Shadow filter type.
  var shadow_filter: int

  ## Smoothing value for shadows. Higher values will result in softer shadows, at the cost of visible streaks that can appear in shadow rendering. `shadow_filter_smooth` only has an effect if `shadow_filter` is `SHADOW_FILTER_PCF5` or `SHADOW_FILTER_PCF13`.
  var shadow_filter_smooth: float

  ## The shadow mask. Used with `LightOccluder2D` to cast shadows. Only occluders with a matching `CanvasItem.light_mask` will cast shadows. See also `range_item_cull_mask`, which affects which objects can receive the light.
  var shadow_item_cull_mask: int

  ## No filter applies to the shadow map. This provides hard shadow edges and is the fastest to render. See `shadow_filter`.
  const SHADOW_FILTER_NONE = 0

  ## Percentage closer filtering (5 samples) applies to the shadow map. This is slower compared to hard shadow rendering. See `shadow_filter`.
  const SHADOW_FILTER_PCF5 = 1

  ## Percentage closer filtering (13 samples) applies to the shadow map. This is the slowest shadow filtering mode, and should be used sparingly. See `shadow_filter`.
  const SHADOW_FILTER_PCF13 = 2

  ## Adds the value of pixels corresponding to the Light2D to the values of pixels under it. This is the common behavior of a light.
  const BLEND_MODE_ADD = 0

  ## Subtracts the value of pixels corresponding to the Light2D to the values of pixels under it, resulting in inversed light effect.
  const BLEND_MODE_SUB = 1

  ## Mix the value of pixels corresponding to the Light2D to the values of pixels under it by linear interpolation.
  const BLEND_MODE_MIX = 2
