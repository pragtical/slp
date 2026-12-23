## A material that defines a sky for a `Sky` resource by a set of physical properties.
class PhysicalSkyMaterial extends Material:

  ## The sky's overall brightness multiplier. Higher values result in a brighter sky.
  var energy_multiplier: float

  ## Modulates the `Color` on the bottom half of the sky to represent the ground.
  var ground_color: Color

  ## Controls the strength of [url=https://en.wikipedia.org/wiki/Mie_scattering]Mie scattering[/url] for the sky. Mie scattering results from light colliding with larger particles (like water). On earth, Mie scattering results in a whitish color around the sun and horizon.
  var mie_coefficient: float

  ## Controls the `Color` of the [url=https://en.wikipedia.org/wiki/Mie_scattering]Mie scattering[/url] effect. While not physically accurate, this allows for the creation of alien-looking planets.
  var mie_color: Color

  ## Controls the direction of the [url=https://en.wikipedia.org/wiki/Mie_scattering]Mie scattering[/url]. A value of `1` means that when light hits a particle it's passing through straight forward. A value of `-1` means that all light is scatter backwards.
  var mie_eccentricity: float

  ## `Texture2D` for the night sky. This is added to the sky, so if it is bright enough, it may be visible during the day.
  var night_sky: Texture2D

  ## Controls the strength of the [url=https://en.wikipedia.org/wiki/Rayleigh_scattering]Rayleigh scattering[/url]. Rayleigh scattering results from light colliding with small particles. It is responsible for the blue color of the sky.
  var rayleigh_coefficient: float

  ## Controls the `Color` of the [url=https://en.wikipedia.org/wiki/Rayleigh_scattering]Rayleigh scattering[/url]. While not physically accurate, this allows for the creation of alien-looking planets. For example, setting this to a red `Color` results in a Mars-looking atmosphere with a corresponding blue sunset.
  var rayleigh_color: Color

  ## Sets the size of the sun disk. Default value is based on Sol's perceived size from Earth.
  var sun_disk_scale: float

  ## Sets the thickness of the atmosphere. High turbidity creates a foggy-looking atmosphere, while a low turbidity results in a clearer atmosphere.
  var turbidity: float

  ## If `true`, enables debanding. Debanding adds a small amount of noise which helps reduce banding that appears from the smooth changes in color in the sky.
  var use_debanding: bool
