/// HLSL resource type `RWStructuredBuffer`. Access these operations on a bound resource.
class RWStructuredBuffer {

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint count, out uint stride);

  /// Use `RWStructuredBuffer.IncrementCounter()` to obtain `uint`.
  uint IncrementCounter();

  /// Use `RWStructuredBuffer.DecrementCounter()` to obtain `uint`.
  uint DecrementCounter();

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int x);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in int x, out uint status);

}
