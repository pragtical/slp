## Uniform set cache manager for Rendering Device based renderers.
class UniformSetCacheRD extends Object:

  ## Creates/returns a cached uniform set based on the provided uniforms for a given shader.
  static func get_cache(shader: RID, set: int, uniforms: RDUniform[]) -> RID: pass
