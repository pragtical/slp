## Generic mobile VR implementation.
class MobileVRInterface extends XRInterface:

  ## The distance between the display and the lenses inside of the device in centimeters.
  var display_to_lens: float

  ## The width of the display in centimeters.
  var display_width: float

  ## The height at which the camera is placed in relation to the ground (i.e. `XROrigin3D` node).
  var eye_height: float

  ## The interocular distance, also known as the interpupillary distance. The distance between the pupils of the left and right eye.
  var iod: float

  ## The k1 lens factor is one of the two constants that define the strength of the lens used and directly influences the lens distortion effect.
  var k1: float

  ## The k2 lens factor, see k1.
  var k2: float

  ## Set the offset rect relative to the area being rendered. A length of 1 represents the whole rendering area on that axis.
  var offset_rect: Rect2

  ## The oversample setting. Because of the lens distortion we have to render our buffers at a higher resolution then the screen can natively handle. A value between 1.5 and 2.0 often provides good results but at the cost of performance.
  var oversample: float

  ## The minimum radius around the focal point where full quality is guaranteed if VRS is used as a percentage of screen size.
  var vrs_min_radius: float

  ## The strength used to calculate the VRS density map. The greater this value, the more noticeable VRS is. This improves performance at the cost of quality.
  var vrs_strength: float

  ## Overrides `XRInterface.xr_play_area_mode` on `MobileVRInterface`. Defaults to `1`.
  var xr_play_area_mode: int
