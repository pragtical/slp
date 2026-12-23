## A visual shader node that makes particles emitted in a shape defined by a `Mesh`.
class VisualShaderNodeParticleMeshEmitter extends VisualShaderNodeParticleEmitter:

  ## The `Mesh` that defines emission shape.
  var mesh: Mesh

  ## Index of the surface that emits particles. `use_all_surfaces` must be `false` for this to take effect.
  var surface_index: int

  ## If `true`, the particles will emit from all surfaces of the mesh.
  var use_all_surfaces: bool
