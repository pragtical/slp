/// HLSL resource type `Texture2DArray`. Access these operations on a bound resource.
class Texture2DArray {

  /// Use `Texture2DArray.CalculateLevelOfDetail(in SamplerState s, in float2 x)` to obtain `float`.
  float CalculateLevelOfDetail(in SamplerState s, in float2 x);

  /// Use `Texture2DArray.CalculateLevelOfDetailUnclamped(in SamplerState s, in float2 x)` to obtain `float`.
  float CalculateLevelOfDetailUnclamped(in SamplerState s, in float2 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 Gather(in sampler s, in float3 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 Gather(in sampler s, in float3 x, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherAlpha(in sampler s, in float3 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherAlpha(in sampler s, in float3 x, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherAlpha(in sampler s, in float3 x, in int2 o1, in int2 o2, in int2 o3, in int2 o4);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherBlue(in sampler s, in float3 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherBlue(in sampler s, in float3 x, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherBlue(in sampler s, in float3 x, in int2 o1, in int2 o2, in int2 o3, in int2 o4);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmp(in sampler_cmp s, in float3 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmp(in sampler_cmp s, in float3 x, in float compareValue, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpAlpha(in sampler_cmp s, in float3 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpAlpha(in sampler_cmp s, in float3 x, in float compareValue, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpAlpha(in sampler_cmp s, in float3 x, in float compareValue, in int2 o1, in int2 o2, in int2 o3, in int2 o4);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpBlue(in sampler_cmp s, in float3 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpBlue(in sampler_cmp s, in float3 x, in float compareValue, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpBlue(in sampler_cmp s, in float3 x, in float compareValue, in int2 o1, in int2 o2, in int2 o3, in int2 o4);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpGreen(in sampler_cmp s, in float3 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpGreen(in sampler_cmp s, in float3 x, in float compareValue, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpGreen(in sampler_cmp s, in float3 x, in float compareValue, in int2 o1, in int2 o2, in int2 o3, in int2 o4);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpRed(in sampler_cmp s, in float3 x, in float compareValue);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpRed(in sampler_cmp s, in float3 x, in float compareValue, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpRed(in sampler_cmp s, in float3 x, in float compareValue, in int2 o1, in int2 o2, in int2 o3, in int2 o4);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherGreen(in sampler s, in float3 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherGreen(in sampler s, in float3 x, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherGreen(in sampler s, in float3 x, in int2 o1, in int2 o2, in int2 o3, in int2 o4);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRed(in sampler s, in float3 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRed(in sampler s, in float3 x, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRed(in sampler s, in float3 x, in int2 o1, in int2 o2, in int2 o3, in int2 o4);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(in uint x, out uint width, out T2 height, out T2 elements, out T2 levels);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(in uint x, out float_like width, out T2 height, out T2 elements, out T2 levels);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint width, out T1 height, out T1 elements);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out float_like width, out T1 height, out T1 elements);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int4 x);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int4 x, in int2 o);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int4 x, in int2 o, out uint status);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float3 x);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float3 x, in int2 o);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float3 x, in float bias);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float3 x, in float bias, in int2 o);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in sampler_cmp s, in float3 x, in float compareValue);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in sampler_cmp s, in float3 x, in float compareValue, in int2 o);

  /// Use `Texture2DArray.SampleCmpBias(in sampler_cmp s, in float3 x, in float compareValue, in float bias)` to obtain `float_like`.
  float_like SampleCmpBias(in sampler_cmp s, in float3 x, in float compareValue, in float bias);

  /// Use `Texture2DArray.SampleCmpBias(in sampler_cmp s, in float3 x, in float compareValue, in float bias, in int2 o)` to obtain `float_like`.
  float_like SampleCmpBias(in sampler_cmp s, in float3 x, in float compareValue, in float bias, in int2 o);

  /// Use `Texture2DArray.SampleCmpGrad(in sampler_cmp s, in float3 x, in float compareValue, in float2 ddx, in float2 ddy)` to obtain `float_like`.
  float_like SampleCmpGrad(in sampler_cmp s, in float3 x, in float compareValue, in float2 ddx, in float2 ddy);

  /// Use `Texture2DArray.SampleCmpGrad(in sampler_cmp s, in float3 x, in float compareValue, in float2 ddx, in float2 ddy, in int2 o)` to obtain `float_like`.
  float_like SampleCmpGrad(in sampler_cmp s, in float3 x, in float compareValue, in float2 ddx, in float2 ddy, in int2 o);

  /// Use `Texture2DArray.SampleCmpLevel(in sampler_cmp s, in float3 x, in float compareValue, in float lod)` to obtain `float_like`.
  float_like SampleCmpLevel(in sampler_cmp s, in float3 x, in float compareValue, in float lod);

  /// Use `Texture2DArray.SampleCmpLevel(in sampler_cmp s, in float3 x, in float compareValue, in float lod, in int2 o)` to obtain `float_like`.
  float_like SampleCmpLevel(in sampler_cmp s, in float3 x, in float compareValue, in float lod, in int2 o);

  /// Use `Texture2DArray.SampleCmpLevelZero(in sampler_cmp s, in float3 x, in float compareValue)` to obtain `float_like`.
  float_like SampleCmpLevelZero(in sampler_cmp s, in float3 x, in float compareValue);

  /// Use `Texture2DArray.SampleCmpLevelZero(in sampler_cmp s, in float3 x, in float compareValue, in int2 o)` to obtain `float_like`.
  float_like SampleCmpLevelZero(in sampler_cmp s, in float3 x, in float compareValue, in int2 o);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float3 x, in float2 ddx, in float2 ddy);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float3 x, in float2 ddx, in float2 ddy, in int2 o);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in sampler s, in float3 x, in float lod);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in sampler s, in float3 x, in float lod, in int2 o);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float3 x, in int2 o, in float clamp);

  /// Filter the texture at normalized coordinates with the supplied sampler. Derivatives select the mip level.
  T Sample(in sampler s, in float3 x, in int2 o, in float clamp, out uint status);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in sampler_cmp s, in float3 x, in float compareValue, in int2 o, in float clamp);

  /// Compare the sampled values with a reference using the comparison sampler, then filter the results.
  float_like SampleCmp(in sampler_cmp s, in float3 x, in float compareValue, in int2 o, in float clamp, out uint status);

  /// Use `Texture2DArray.SampleCmpBias(in sampler_cmp s, in float3 x, in float compareValue, in float bias, in int2 o, in float clamp)` to obtain `float_like`.
  float_like SampleCmpBias(in sampler_cmp s, in float3 x, in float compareValue, in float bias, in int2 o, in float clamp);

  /// Use `Texture2DArray.SampleCmpBias(in sampler_cmp s, in float3 x, in float compareValue, in float bias, in int2 o, in float clamp, out uint status)` to obtain `float_like`.
  float_like SampleCmpBias(in sampler_cmp s, in float3 x, in float compareValue, in float bias, in int2 o, in float clamp, out uint status);

  /// Use `Texture2DArray.SampleCmpGrad(in sampler_cmp s, in float3 x, in float compareValue, in float2 ddx, in float2 ddy, in int2 o, in float clamp)` to obtain `float_like`.
  float_like SampleCmpGrad(in sampler_cmp s, in float3 x, in float compareValue, in float2 ddx, in float2 ddy, in int2 o, in float clamp);

  /// Use `Texture2DArray.SampleCmpGrad(in sampler_cmp s, in float3 x, in float compareValue, in float2 ddx, in float2 ddy, in int2 o, in float clamp, out uint status)` to obtain `float_like`.
  float_like SampleCmpGrad(in sampler_cmp s, in float3 x, in float compareValue, in float2 ddx, in float2 ddy, in int2 o, in float clamp, out uint status);

  /// Use `Texture2DArray.SampleCmpLevel(in sampler_cmp s, in float3 x, in float compareValue, in float lod, in int2 o, out uint status)` to obtain `float_like`.
  float_like SampleCmpLevel(in sampler_cmp s, in float3 x, in float compareValue, in float lod, in int2 o, out uint status);

  /// Use `Texture2DArray.SampleCmpLevelZero(in sampler_cmp s, in float3 x, in float compareValue, in int2 o, out uint status)` to obtain `float_like`.
  float_like SampleCmpLevelZero(in sampler_cmp s, in float3 x, in float compareValue, in int2 o, out uint status);

  /// Sample a texture at an explicit mip level. A fractional level interpolates between adjacent mip levels when enabled.
  T SampleLevel(in sampler s, in float3 x, in float lod, in int2 o, out uint status);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float3 x, in float bias, in int2 o, in float clamp);

  /// Add the supplied bias to the computed mip level before sampling.
  T SampleBias(in sampler s, in float3 x, in float bias, in int2 o, in float clamp, out uint status);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float3 x, in float2 ddx, in float2 ddy, in int2 o, in float clamp);

  /// Supply horizontal and vertical gradients for mip selection instead of relying on implicit derivatives.
  T SampleGrad(in sampler s, in float3 x, in float2 ddx, in float2 ddy, in int2 o, in float clamp, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 Gather(in sampler s, in float3 x, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRed(in sampler s, in float3 x, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRed(in sampler s, in float3 x, in int2 o1, in int2 o2, in int2 o3, in int2 o4, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherGreen(in sampler s, in float3 x, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherGreen(in sampler s, in float3 x, in int2 o1, in int2 o2, in int2 o3, in int2 o4, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherBlue(in sampler s, in float3 x, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherBlue(in sampler s, in float3 x, in int2 o1, in int2 o2, in int2 o3, in int2 o4, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherAlpha(in sampler s, in float3 x, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherAlpha(in sampler s, in float3 x, in int2 o1, in int2 o2, in int2 o3, in int2 o4, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmp(in sampler_cmp s, in float3 x, in float compareValue, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpRed(in sampler_cmp s, in float3 x, in float compareValue, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpGreen(in sampler_cmp s, in float3 x, in float compareValue, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpBlue(in sampler_cmp s, in float3 x, in float compareValue, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpAlpha(in sampler_cmp s, in float3 x, in float compareValue, in int2 o, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpRed(in sampler_cmp s, in float3 x, in float compareValue, in int2 o1, in int2 o2, in int2 o3, in int2 o4, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpGreen(in sampler_cmp s, in float3 x, in float compareValue, in int2 o1, in int2 o2, in int2 o3, in int2 o4, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpBlue(in sampler_cmp s, in float3 x, in float compareValue, in int2 o1, in int2 o2, in int2 o3, in int2 o4, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherCmpAlpha(in sampler_cmp s, in float3 x, in float compareValue, in int2 o1, in int2 o2, in int2 o3, in int2 o4, out uint status);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRaw(in sampler s, in float3 x);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRaw(in sampler s, in float3 x, in int2 o);

  /// Read the selected component from four neighboring texels in one operation. Returns four samples of the selected resource component.
  T4 GatherRaw(in sampler s, in float3 x, in int2 o, out uint status);

}
