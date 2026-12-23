/// HLSL resource type `TextureCUBEArray`. Access these operations on a bound resource.
class TextureCUBEArray {

  /// Use `TextureCUBEArray.CalculateLevelOfDetail(in SamplerState s, in float3 x)` to obtain `float`.
  float CalculateLevelOfDetail(in SamplerState s, in float3 x);

  /// Use `TextureCUBEArray.CalculateLevelOfDetailUnclamped(in SamplerState s, in float3 x)` to obtain `float`.
  float CalculateLevelOfDetailUnclamped(in SamplerState s, in float3 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 Gather(in sampler s, in float4 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherAlpha(in sampler s, in float4 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherBlue(in sampler s, in float4 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmp(in sampler_cmp s, in float4 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpAlpha(in sampler_cmp s, in float4 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpBlue(in sampler_cmp s, in float4 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpGreen(in sampler_cmp s, in float4 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpRed(in sampler_cmp s, in float4 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherGreen(in sampler s, in float4 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRed(in sampler s, in float4 x);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(in uint x, out uint width, out T2 height, out T2 elements, out T2 levels);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(in uint x, out float_like width, out T2 height, out T2 elements, out T2 levels);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint width, out T1 height, out T1 elements);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out float_like width, out T1 height, out T1 elements);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float4 x);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float4 x, in float bias);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in sampler_cmp s, in float4 x, in float c);

  /// Use `TextureCUBEArray.SampleCmpBias(in sampler_cmp s, in float4 x, in float compareValue, in float bias)` to obtain `float_like`.
  float_like SampleCmpBias(in sampler_cmp s, in float4 x, in float compareValue, in float bias);

  /// Use `TextureCUBEArray.SampleCmpGrad(in sampler_cmp s, in float4 x, in float compareValue, in float3 ddx, in float3 ddy)` to obtain `float_like`.
  float_like SampleCmpGrad(in sampler_cmp s, in float4 x, in float compareValue, in float3 ddx, in float3 ddy);

  /// Use `TextureCUBEArray.SampleCmpLevel(in sampler_cmp s, in float4 x, in float c, in float lod)` to obtain `float_like`.
  float_like SampleCmpLevel(in sampler_cmp s, in float4 x, in float c, in float lod);

  /// Use `TextureCUBEArray.SampleCmpLevelZero(in sampler_cmp s, in float4 x, in float c)` to obtain `float_like`.
  float_like SampleCmpLevelZero(in sampler_cmp s, in float4 x, in float c);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float4 x, in float3 ddx, in float3 ddy);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in sampler s, in float4 x, in float lod);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float4 x, in float clamp);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float4 x, in float clamp, out uint status);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in sampler_cmp s, in float4 x, in float compareValue, in float clamp);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in sampler_cmp s, in float4 x, in float compareValue, in float clamp, out uint status);

  /// Use `TextureCUBEArray.SampleCmpBias(in sampler_cmp s, in float4 x, in float compareValue, in float bias, in float clamp)` to obtain `float_like`.
  float_like SampleCmpBias(in sampler_cmp s, in float4 x, in float compareValue, in float bias, in float clamp);

  /// Use `TextureCUBEArray.SampleCmpBias(in sampler_cmp s, in float4 x, in float compareValue, in float bias, in float clamp, out uint status)` to obtain `float_like`.
  float_like SampleCmpBias(in sampler_cmp s, in float4 x, in float compareValue, in float bias, in float clamp, out uint status);

  /// Use `TextureCUBEArray.SampleCmpGrad(in sampler_cmp s, in float4 x, in float compareValue, in float3 ddx, in float3 ddy, in float clamp)` to obtain `float_like`.
  float_like SampleCmpGrad(in sampler_cmp s, in float4 x, in float compareValue, in float3 ddx, in float3 ddy, in float clamp);

  /// Use `TextureCUBEArray.SampleCmpGrad(in sampler_cmp s, in float4 x, in float compareValue, in float3 ddx, in float3 ddy, in float clamp, out uint status)` to obtain `float_like`.
  float_like SampleCmpGrad(in sampler_cmp s, in float4 x, in float compareValue, in float3 ddx, in float3 ddy, in float clamp, out uint status);

  /// Use `TextureCUBEArray.SampleCmpLevel(in sampler_cmp s, in float4 x, in float compareValue, in float lod, out uint status)` to obtain `float_like`.
  float_like SampleCmpLevel(in sampler_cmp s, in float4 x, in float compareValue, in float lod, out uint status);

  /// Use `TextureCUBEArray.SampleCmpLevelZero(in sampler_cmp s, in float4 x, in float compareValue, out uint status)` to obtain `float_like`.
  float_like SampleCmpLevelZero(in sampler_cmp s, in float4 x, in float compareValue, out uint status);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in sampler s, in float4 x, in float lod, out uint status);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float4 x, in float bias, in float clamp);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float4 x, in float bias, in float clamp, out uint status);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float4 x, in float3 ddx, in float3 ddy, in float clamp);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float4 x, in float3 ddx, in float3 ddy, in float clamp, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 Gather(in sampler s, in float4 x, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRed(in sampler s, in float4 x, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherGreen(in sampler s, in float4 x, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherBlue(in sampler s, in float4 x, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherAlpha(in sampler s, in float4 x, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmp(in sampler_cmp s, in float4 x, in float compareValue, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpRed(in sampler_cmp s, in float4 x, in float compareValue, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpGreen(in sampler_cmp s, in float4 x, in float compareValue, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpBlue(in sampler_cmp s, in float4 x, in float compareValue, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpAlpha(in sampler_cmp s, in float4 x, in float compareValue, out uint status);

}
