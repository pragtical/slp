/// HLSL resource type `RWTexture3D`. Access these operations on a bound resource.
class RWTexture3D {

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint width, out T1 height, out T1 depth);

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out float_like width, out T1 height, out T1 depth);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int3 x);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int3 x, out uint status);

}
