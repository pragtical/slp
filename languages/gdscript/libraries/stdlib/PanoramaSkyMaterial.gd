## A material that provides a special texture to a `Sky`, usually an HDR panorama.
class PanoramaSkyMaterial extends Material:

  ## The sky's overall brightness multiplier. Higher values result in a brighter sky.
  var energy_multiplier: float

  ## A boolean value to determine if the background texture should be filtered or not.
  var filter: bool

  ## `Texture2D` to be applied to the `PanoramaSkyMaterial`.
  var panorama: Texture2D
