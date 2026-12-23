## A material that defines a simple sky for a `Sky` resource.
class ProceduralSkyMaterial extends Material:

  ## The sky's overall brightness multiplier. Higher values result in a brighter sky.
  var energy_multiplier: float

  ## Color of the ground at the bottom. Blends with `ground_horizon_color`.
  var ground_bottom_color: Color

  ## How quickly the `ground_horizon_color` fades into the `ground_bottom_color`.
  var ground_curve: float

  ## Multiplier for ground color. A higher value will make the ground brighter.
  var ground_energy_multiplier: float

  ## Color of the ground at the horizon. Blends with `ground_bottom_color`.
  var ground_horizon_color: Color

  ## The sky cover texture to use. This texture must use an equirectangular projection (similar to `PanoramaSkyMaterial`). The texture's colors will be added to the existing sky color, and will be multiplied by `sky_energy_multiplier` and `sky_cover_modulate`. This is mainly suited to displaying stars at night, but it can also be used to display clouds at day or night (with a non-physically-accurate look).
  var sky_cover: Texture2D

  ## The tint to apply to the `sky_cover` texture. This can be used to change the sky cover's colors or opacity independently of the sky energy, which is useful for day/night or weather transitions. Only effective if a texture is defined in `sky_cover`.
  var sky_cover_modulate: Color

  ## How quickly the `sky_horizon_color` fades into the `sky_top_color`.
  var sky_curve: float

  ## Multiplier for sky color. A higher value will make the sky brighter.
  var sky_energy_multiplier: float

  ## Color of the sky at the horizon. Blends with `sky_top_color`.
  var sky_horizon_color: Color

  ## Color of the sky at the top. Blends with `sky_horizon_color`.
  var sky_top_color: Color

  ## Distance from center of sun where it fades out completely.
  var sun_angle_max: float

  ## How quickly the sun fades away between the edge of the sun disk and `sun_angle_max`.
  var sun_curve: float

  ## If `true`, enables debanding. Debanding adds a small amount of noise which helps reduce banding that appears from the smooth changes in color in the sky.
  var use_debanding: bool
