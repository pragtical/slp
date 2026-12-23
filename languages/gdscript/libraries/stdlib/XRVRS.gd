## Helper class for XR interfaces that generates VRS images.
class XRVRS extends Object:

  ## Generates the VRS texture based on a render `target_size` adjusted by our VRS tile size. For each eyes focal point passed in `eye_foci` a layer is created. Focal point should be in NDC.
  func make_vrs_texture(target_size: Vector2, eye_foci: PackedVector2Array) -> RID: pass

  ## The minimum radius around the focal point where full quality is guaranteed if VRS is used as a percentage of screen size.
  var vrs_min_radius: float

  ## The render region that the VRS texture will be scaled to when generated.
  var vrs_render_region: Rect2i

  ## The strength used to calculate the VRS density map. The greater this value, the more noticeable VRS is.
  var vrs_strength: float
