## Abstract base class for 3D particle attractors.
class GPUParticlesAttractor3D extends VisualInstance3D:

  ## The particle attractor's attenuation. Higher values result in more gradual pushing of particles as they come closer to the attractor's origin. Zero or negative values will cause particles to be pushed very fast as soon as the touch the attractor's edges.
  var attenuation: float

  ## The particle rendering layers (`VisualInstance3D.layers`) that will be affected by the attractor. By default, all particles are affected by an attractor.
  var cull_mask: int

  ## Adjusts how directional the attractor is. At `0.0`, the attractor is not directional at all: it will attract particles towards its center. At `1.0`, the attractor is fully directional: particles will always be pushed towards local -Z (or +Z if `strength` is negative).
  var directionality: float

  ## Adjusts the strength of the attractor. If `strength` is negative, particles will be pushed in the opposite direction. Particles will be pushed away from the attractor's origin if `directionality` is `0.0`, or towards local +Z if `directionality` is greater than `0.0`.
  var strength: float
