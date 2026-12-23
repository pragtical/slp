/// HLSL resource type `StructuredBuffer`. Access these operations on a bound resource.
class StructuredBuffer {

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint count, out uint stride);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int x);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int x, out uint status);

}
