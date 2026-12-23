## Manages dynamic texture mipmap streaming to optimize VRAM usage.
class TextureStreaming extends Object:

  ## Forces all currently queued texture streaming operations to complete immediately, bypassing the normal gradual transition and I/O throttling. This immediately loads or unloads mipmap levels to reach the target resolution for all managed textures, then emits the `flush_completed` signal. Useful during loading screens or when teleporting the player to ensure all textures are at their optimal resolution without a visible transition.
  func flush_texture_streaming() -> void: pass

  ## Returns the current VRAM usage of streamed textures in bytes. This represents the total memory consumed by all streamed textures at their currently loaded mipmap levels.
  func get_memory_budget_bytes_used() -> int: pass

  ## Emitted when a texture streaming flush operation finishes, after `flush_texture_streaming` has been called and all managed textures have reached their target resolutions.
  signal flush_completed()

  ## Overrides the maximum LOD (mipmap level) that can be loaded for streamed textures at runtime. Lower values allow higher resolution textures. Valid values are `0` (full resolution) to `13` (lowest resolution). Values outside that range clear the override and use the default from [member ProjectSettings.rendering/textures/streaming/max_lod]; when no override is active this property returns `-1`.
  var max_lod_override: int

  ## Overrides the memory budget for streamed textures at runtime (in megabytes). When the budget is exceeded, the system reduces texture resolution to stay within the limit. A value of `UINT32_MAX` (`4294967295`, the maximum unsigned 32-bit integer) disables the override and uses the default from [member ProjectSettings.rendering/textures/streaming/memory_budget_mb].
  var memory_budget_mb_override: int

  ## Overrides the minimum LOD (mipmap level) that textures start at when loaded. Higher values result in lower initial resolution. Valid values are `0` (full resolution) to `13` (lowest resolution). Values outside that range clear the override and use the default from [member ProjectSettings.rendering/textures/streaming/min_lod]; when no override is active this property returns `-1`.
  var min_lod_override: int
