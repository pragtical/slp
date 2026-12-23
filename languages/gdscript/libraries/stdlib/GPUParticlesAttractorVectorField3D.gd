## A box-shaped attractor with varying directions and strengths defined in it that influences particles from `GPUParticles3D` nodes.
class GPUParticlesAttractorVectorField3D extends GPUParticlesAttractor3D:

  ## The size of the vector field box in 3D units.
  var size: Vector3

  ## The 3D texture to be used. Values are linearly interpolated between the texture's pixels.
  var texture: Texture3D
