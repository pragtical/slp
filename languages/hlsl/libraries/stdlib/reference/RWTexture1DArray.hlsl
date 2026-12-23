/// HLSL resource type `RWTexture1DArray`. Access these operations on a bound resource.
class RWTexture1DArray {

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint width, out T1 elements);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out float_like width, out T1 elements);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int2 x);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int2 x, out uint status);

}
