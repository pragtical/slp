## A visual shader node that forces to emit a particle from a sub-emitter.
class VisualShaderNodeParticleEmit extends VisualShaderNode:

  ## Flags used to override the properties defined in the sub-emitter's process material.
  var flags: int

  ## If enabled, the particle starts with the position defined by this node.
  const EMIT_FLAG_POSITION = 1

  ## If enabled, the particle starts with the rotation and scale defined by this node.
  const EMIT_FLAG_ROT_SCALE = 2

  ## If enabled,the particle starts with the velocity defined by this node.
  const EMIT_FLAG_VELOCITY = 4

  ## If enabled, the particle starts with the color defined by this node.
  const EMIT_FLAG_COLOR = 8

  ## If enabled, the particle starts with the `CUSTOM` data defined by this node.
  const EMIT_FLAG_CUSTOM = 16
