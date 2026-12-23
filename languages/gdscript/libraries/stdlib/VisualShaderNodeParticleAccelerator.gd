## A visual shader node that accelerates particles.
class VisualShaderNodeParticleAccelerator extends VisualShaderNode:

  ## Defines in what manner the particles will be accelerated.
  var mode: int

  ## The particles will be accelerated based on their velocity.
  const MODE_LINEAR = 0

  ## The particles will be accelerated towards or away from the center.
  const MODE_RADIAL = 1

  ## The particles will be accelerated tangentially to the radius vector from center to their position.
  const MODE_TANGENTIAL = 2

  ## Represents the size of the `Mode` enum.
  const MODE_MAX = 3
