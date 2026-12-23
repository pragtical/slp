/// HLSL resource type `Texture3D`. Access these operations on a bound resource.
class Texture3D {

  /// Use `Texture3D.CalculateLevelOfDetail(in sampler s, in float3 x)` to obtain `float`.
  float CalculateLevelOfDetail(in sampler s, in float3 x);

  /// Use `Texture3D.CalculateLevelOfDetailUnclamped(in sampler s, in float3 x)` to obtain `float`.
  float CalculateLevelOfDetailUnclamped(in sampler s, in float3 x);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(in uint x, out uint width, out T2 height, out T2 depth, out T2 levels);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(in uint x, out float_like width, out T2 height, out T2 depth, out T2 levels);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint width, out T1 height, out T1 depth);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out float_like width, out T1 height, out T1 depth);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int4 x);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int4 x, in int3 o);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int4 x, in int3 o, out uint status);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float3 x);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float3 x, in int3 o);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float3 x, in float bias);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float3 x, in float bias, in int3 o);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float3 x, in T2 ddx, in T2 ddy);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float3 x, in T2 ddx, in T2 ddy, in int3 o);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in sampler s, in float3 x, in float lod);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in sampler s, in float3 x, in float lod, in int3 o);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float3 x, in int3 o, in float clamp);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float3 x, in int3 o, in float clamp, out uint status);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in sampler s, in float3 x, in float lod, in int3 o, out uint status);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float3 x, in float bias, in int3 o, in float clamp);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float3 x, in float bias, in int3 o, in float clamp, out uint status);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float3 x, in T2 ddx, in T2 ddy, in int3 o, in float clamp);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float3 x, in T2 ddx, in T2 ddy, in int3 o, in float clamp, out uint status);

}
