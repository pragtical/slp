/// HLSL resource type `VkSampledTexture2DMSArray`. Access these operations on a bound resource.
class VkSampledTexture2DMSArray {

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint width, out T1 height, out T1 elements, out T1 samples);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out float_like width, out T1 height, out T1 elements, out T1 samples);

  /// Use `VkSampledTexture2DMSArray.GetSamplePosition(in int s)` to obtain `float_like2`.
  float_like2 GetSamplePosition(in int s);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int3 x, in int s);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int3 x, in int s, in int2 o);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int3 x, in int s, in int2 o, out uint status);

}
