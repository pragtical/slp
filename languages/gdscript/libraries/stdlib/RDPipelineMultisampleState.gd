## Pipeline multisample state (used by `RenderingDevice`).
class RDPipelineMultisampleState extends RefCounted:

  ## If `true`, alpha to coverage is enabled. This generates a temporary coverage value based on the alpha component of the fragment's first color output. This allows alpha transparency to make use of multisample antialiasing.
  var enable_alpha_to_coverage: bool

  ## If `true`, alpha is forced to either `0.0` or `1.0`. This allows hardening the edges of antialiased alpha transparencies. Only relevant if `enable_alpha_to_coverage` is `true`.
  var enable_alpha_to_one: bool

  ## If `true`, enables per-sample shading which replaces MSAA by SSAA. This provides higher quality antialiasing that works with transparent (alpha scissor) edges. This has a very high performance cost. See also `min_sample_shading`. See the [url=https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#primsrast-sampleshading]per-sample shading Vulkan documentation[/url] for more details.
  var enable_sample_shading: bool

  ## The multiplier of `sample_count` that determines how many samples are performed for each fragment. Must be between `0.0` and `1.0` (inclusive). Only effective if `enable_sample_shading` is `true`. If `min_sample_shading` is `1.0`, fragment invocation must only read from the coverage index sample. Tile image access must not be used if `enable_sample_shading` is not `1.0`.
  var min_sample_shading: float

  ## The number of MSAA samples (or SSAA samples if `enable_sample_shading` is `true`) to perform. Higher values result in better antialiasing, at the cost of performance.
  var sample_count: int

  ## The sample mask array. See the [url=https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#fragops-samplemask]sample mask Vulkan documentation[/url] for more details.
  var sample_masks: int[]
