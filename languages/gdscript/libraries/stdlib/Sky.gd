## Defines a 3D environment's background by using a `Material`.
class Sky extends Resource:

  ## The method for generating the radiance map from the sky. The radiance map is a cubemap with increasingly blurry versions of the sky corresponding to different levels of roughness. Radiance maps can be expensive to calculate.
  var process_mode: int

  ## The `Sky`'s radiance map size. The higher the radiance map size, the more detailed the lighting from the `Sky` will be.
  var radiance_size: int

  ## `Material` used to draw the background. Can be `PanoramaSkyMaterial`, `ProceduralSkyMaterial`, `PhysicalSkyMaterial`, or even a `ShaderMaterial` if you want to use your own custom shader.
  var sky_material: Material

  ## Radiance texture size is 32×32 pixels.
  const RADIANCE_SIZE_32 = 0

  ## Radiance texture size is 64×64 pixels.
  const RADIANCE_SIZE_64 = 1

  ## Radiance texture size is 128×128 pixels.
  const RADIANCE_SIZE_128 = 2

  ## Radiance texture size is 256×256 pixels.
  const RADIANCE_SIZE_256 = 3

  ## Radiance texture size is 512×512 pixels.
  const RADIANCE_SIZE_512 = 4

  ## Radiance texture size is 1024×1024 pixels.
  const RADIANCE_SIZE_1024 = 5

  ## Radiance texture size is 2048×2048 pixels.
  const RADIANCE_SIZE_2048 = 6

  ## Represents the size of the `RadianceSize` enum.
  const RADIANCE_SIZE_MAX = 7

  ## Automatically selects the appropriate process mode based on your sky shader. If your shader uses `TIME` or `POSITION`, this will use `PROCESS_MODE_REALTIME`. If your shader uses any of the `LIGHT_*` variables or any custom uniforms, this uses `PROCESS_MODE_INCREMENTAL`. Otherwise, this defaults to `PROCESS_MODE_QUALITY`.
  const PROCESS_MODE_AUTOMATIC = 0

  ## Uses high quality importance sampling to process the radiance map. In general, this results in much higher quality than `PROCESS_MODE_REALTIME` but takes much longer to generate. This should not be used if you plan on changing the sky at runtime. If you are finding that the reflection is not blurry enough and is showing sparkles or fireflies, try increasing [member ProjectSettings.rendering/reflections/sky_reflections/ggx_samples].
  const PROCESS_MODE_QUALITY = 1

  ## Uses the same high quality importance sampling to process the radiance map as `PROCESS_MODE_QUALITY`, but updates over several frames. The number of frames is determined by [member ProjectSettings.rendering/reflections/sky_reflections/roughness_layers]. Use this when you need highest quality radiance maps, but have a sky that updates slowly.
  const PROCESS_MODE_INCREMENTAL = 2

  ## Uses the fast filtering algorithm to process the radiance map. In general this results in lower quality, but substantially faster run times. If you need better quality, but still need to update the sky every frame, consider turning on [member ProjectSettings.rendering/reflections/sky_reflections/fast_filter_high_quality].
  const PROCESS_MODE_REALTIME = 3
