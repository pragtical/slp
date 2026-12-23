## Abstract base class for 3D particle collision shapes affecting `GPUParticles3D` nodes.
class GPUParticlesCollision3D extends VisualInstance3D:

  ## The particle rendering layers (`VisualInstance3D.layers`) that will be affected by the collision shape. By default, all particles that have `ParticleProcessMaterial.collision_mode` set to `ParticleProcessMaterial.COLLISION_RIGID` or `ParticleProcessMaterial.COLLISION_HIDE_ON_CONTACT` will be affected by a collision shape.
  var cull_mask: int
