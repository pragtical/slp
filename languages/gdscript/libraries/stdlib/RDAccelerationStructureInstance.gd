## Acceleration structure instance (used by `RenderingDevice`).
class RDAccelerationStructureInstance extends RefCounted:

  ## The BLAS referenced by this instance. If `null`, the instance is treated as a placeholder but still contributes to `gl_InstanceIndex` in GLSL.
  var blas: RID

  ## Flags for the instance.
  var flags: int

  ## Hit shader binding table range used for this instance, allocated using the `RenderingDevice.hit_sbt_range_alloc` method.
  var hit_sbt_range: int

  ## Custom instance ID that can be accessed in GLSL using `gl_InstanceCustomIndexEXT`.
  var id: int

  ## Visibility mask used to control which rays can intersect this instance.
  var mask: int

  ## Transform applied to the referenced BLAS for this instance.
  var transform: Transform3D
