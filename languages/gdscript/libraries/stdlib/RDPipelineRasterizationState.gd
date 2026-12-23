## Pipeline rasterization state (used by `RenderingDevice`).
class RDPipelineRasterizationState extends RefCounted:

  ## The cull mode to use when drawing polygons, which determines whether front faces or backfaces are hidden.
  var cull_mode: int

  ## A limit for how much each depth value can be offset. If negative, it serves as a minimum value, but if positive, it serves as a maximum value.
  var depth_bias_clamp: float

  ## A constant offset added to each depth value. Applied after `depth_bias_slope_factor`.
  var depth_bias_constant_factor: float

  ## If `true`, each generated depth value will by offset by some amount. The specific amount is generated per polygon based on the values of `depth_bias_slope_factor` and `depth_bias_constant_factor`.
  var depth_bias_enabled: bool

  ## A constant scale applied to the slope of each polygon's depth. Applied before `depth_bias_constant_factor`.
  var depth_bias_slope_factor: float

  ## If `true`, primitives are discarded immediately before the rasterization stage.
  var discard_primitives: bool

  ## If `true`, clamps depth values according to the minimum and maximum depth of the associated viewport.
  var enable_depth_clamp: bool

  ## The winding order to use to determine which face of a triangle is considered its front face.
  var front_face: int

  ## The line width to use when drawing lines (in pixels). Thick lines may not be supported on all hardware.
  var line_width: float

  ## The number of control points to use when drawing a patch with tessellation enabled. Higher values result in higher quality at the cost of performance.
  var patch_control_points: int

  ## If `true`, performs wireframe rendering for triangles instead of flat or textured rendering.
  var wireframe: bool
