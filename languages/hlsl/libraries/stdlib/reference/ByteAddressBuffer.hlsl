/// HLSL resource type `ByteAddressBuffer`. Access these operations on a bound resource.
class ByteAddressBuffer {

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint width);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in uint byteOffset);

  /// Use `ByteAddressBuffer.Load2(in uint byteOffset)` to obtain `uint2`.
  uint2 Load2(in uint byteOffset);

  /// Use `ByteAddressBuffer.Load3(in uint byteOffset)` to obtain `uint3`.
  uint3 Load3(in uint byteOffset);

  /// Use `ByteAddressBuffer.Load4(in uint byteOffset)` to obtain `uint4`.
  uint4 Load4(in uint byteOffset);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in uint byteOffset, out uint status);

  /// Use `ByteAddressBuffer.Load2(in uint byteOffset, out uint status)` to obtain `uint2`.
  uint2 Load2(in uint byteOffset, out uint status);

  /// Use `ByteAddressBuffer.Load3(in uint byteOffset, out uint status)` to obtain `uint3`.
  uint3 Load3(in uint byteOffset, out uint status);

  /// Use `ByteAddressBuffer.Load4(in uint byteOffset, out uint status)` to obtain `uint4`.
  uint4 Load4(in uint byteOffset, out uint status);

}
