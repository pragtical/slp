## Hit group (used by `RenderingDevice`).
class RDHitGroup extends RefCounted:

  ## Any-hit shader for this hit group. Executed for each potential intersection. Can be `null`.
  var any_hit_shader: RDPipelineShader

  ## Closest-hit shader for this hit group. Executed for the closest intersection. Can be `null`.
  var closest_hit_shader: RDPipelineShader

  ## Intersection shader for this hit group. Required for non-triangle geometry. Must be `null` when using for triangle geometry.
  var intersection_shader: RDPipelineShader
