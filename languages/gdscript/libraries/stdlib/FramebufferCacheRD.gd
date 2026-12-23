## Framebuffer cache manager for Rendering Device based renderers.
class FramebufferCacheRD extends Object:

  ## Creates, or obtains a cached, framebuffer. `textures` lists textures accessed. `passes` defines the subpasses and texture allocation, if left empty a single pass is created and textures are allocated depending on their usage flags. `views` defines the number of views used when rendering.
  static func get_cache_multipass(textures: RID[], passes: RDFramebufferPass[], views: int) -> RID: pass
