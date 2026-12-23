/// HLSL resource type `VkSampledTexture1DArray`. Access these operations on a bound resource.
class VkSampledTexture1DArray {

  /// Use `VkSampledTexture1DArray.CalculateLevelOfDetail(in float1 x)` to obtain `float`.
  float CalculateLevelOfDetail(in float1 x);

  /// Use `VkSampledTexture1DArray.CalculateLevelOfDetailUnclamped(in float1 x)` to obtain `float`.
  float CalculateLevelOfDetailUnclamped(in float1 x);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(in uint x, out uint width, out T2 elements, out T2 levels);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(in uint x, out float_like width, out T2 elements, out T2 levels);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint width, out T1 elements);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out float_like width, out T1 elements);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int3 x);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int3 x, in int1 o);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int3 x, in int1 o, out uint status);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in float2 x);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in float2 x, in int1 o);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in float2 x, in float bias);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in float2 x, in float bias, in int1 o);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in float2 x, in float compareValue);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in float2 x, in float compareValue, in int1 o);

  /// Use `VkSampledTexture1DArray.SampleCmpBias(in float2 x, in float compareValue, in float bias)` to obtain `float_like`.
  float_like SampleCmpBias(in float2 x, in float compareValue, in float bias);

  /// Use `VkSampledTexture1DArray.SampleCmpBias(in float2 x, in float compareValue, in float bias, in int1 o)` to obtain `float_like`.
  float_like SampleCmpBias(in float2 x, in float compareValue, in float bias, in int1 o);

  /// Use `VkSampledTexture1DArray.SampleCmpGrad(in float2 x, in float compareValue, in float1 ddx, in float1 ddy)` to obtain `float_like`.
  float_like SampleCmpGrad(in float2 x, in float compareValue, in float1 ddx, in float1 ddy);

  /// Use `VkSampledTexture1DArray.SampleCmpGrad(in float2 x, in float compareValue, in float1 ddx, in float1 ddy, in int1 o)` to obtain `float_like`.
  float_like SampleCmpGrad(in float2 x, in float compareValue, in float1 ddx, in float1 ddy, in int1 o);

  /// Use `VkSampledTexture1DArray.SampleCmpLevel(in float2 x, in float compareValue, in float lod)` to obtain `float_like`.
  float_like SampleCmpLevel(in float2 x, in float compareValue, in float lod);

  /// Use `VkSampledTexture1DArray.SampleCmpLevel(in float2 x, in float compareValue, in float lod, in int1 o)` to obtain `float_like`.
  float_like SampleCmpLevel(in float2 x, in float compareValue, in float lod, in int1 o);

  /// Use `VkSampledTexture1DArray.SampleCmpLevelZero(in float2 x, in float compareValue)` to obtain `float_like`.
  float_like SampleCmpLevelZero(in float2 x, in float compareValue);

  /// Use `VkSampledTexture1DArray.SampleCmpLevelZero(in float2 x, in float compareValue, in int1 o)` to obtain `float_like`.
  float_like SampleCmpLevelZero(in float2 x, in float compareValue, in int1 o);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in float2 x, in float1 ddx, in float1 ddy);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in float2 x, in float1 ddx, in float1 ddy, in int1 o);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in float2 x, in float lod);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in float2 x, in float lod, in int1 o);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in float2 x, in int1 o, in float clamp);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in float2 x, in int1 o, in float clamp, out uint status);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in float2 x, in float compareValue, in int1 o, in float clamp);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in float2 x, in float compareValue, in int1 o, in float clamp, out uint status);

  /// Use `VkSampledTexture1DArray.SampleCmpBias(in float2 x, in float compareValue, in float bias, in int1 o, in float clamp)` to obtain `float_like`.
  float_like SampleCmpBias(in float2 x, in float compareValue, in float bias, in int1 o, in float clamp);

  /// Use `VkSampledTexture1DArray.SampleCmpBias(in float2 x, in float compareValue, in float bias, in int1 o, in float clamp, out uint status)` to obtain `float_like`.
  float_like SampleCmpBias(in float2 x, in float compareValue, in float bias, in int1 o, in float clamp, out uint status);

  /// Use `VkSampledTexture1DArray.SampleCmpGrad(in float2 x, in float compareValue, in float1 ddx, in float1 ddy, in int1 o, in float clamp)` to obtain `float_like`.
  float_like SampleCmpGrad(in float2 x, in float compareValue, in float1 ddx, in float1 ddy, in int1 o, in float clamp);

  /// Use `VkSampledTexture1DArray.SampleCmpGrad(in float2 x, in float compareValue, in float1 ddx, in float1 ddy, in int1 o, in float clamp, out uint status)` to obtain `float_like`.
  float_like SampleCmpGrad(in float2 x, in float compareValue, in float1 ddx, in float1 ddy, in int1 o, in float clamp, out uint status);

  /// Use `VkSampledTexture1DArray.SampleCmpLevel(in float2 x, in float compareValue, in float lod, in int1 o, out uint status)` to obtain `float_like`.
  float_like SampleCmpLevel(in float2 x, in float compareValue, in float lod, in int1 o, out uint status);

  /// Use `VkSampledTexture1DArray.SampleCmpLevelZero(in float2 x, in float compareValue, in int1 o, out uint status)` to obtain `float_like`.
  float_like SampleCmpLevelZero(in float2 x, in float compareValue, in int1 o, out uint status);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in float2 x, in float lod, in int1 o, out uint status);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in float2 x, in float bias, in int1 o, in float clamp);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in float2 x, in float bias, in int1 o, in float clamp, out uint status);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in float2 x, in float1 ddx, in float1 ddy, in int1 o, in float clamp);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in float2 x, in float1 ddx, in float1 ddy, in int1 o, in float clamp, out uint status);

}
