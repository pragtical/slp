/// HLSL resource type `RWByteAddressBuffer`. Access these operations on a bound resource.
class RWByteAddressBuffer {

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint width);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in uint byteOffset);

  /// Use `RWByteAddressBuffer.Load2(in uint byteOffset)` to obtain `uint2`.
  uint2 Load2(in uint byteOffset);

  /// Use `RWByteAddressBuffer.Load3(in uint byteOffset)` to obtain `uint3`.
  uint3 Load3(in uint byteOffset);

  /// Use `RWByteAddressBuffer.Load4(in uint byteOffset)` to obtain `uint4`.
  uint4 Load4(in uint byteOffset);

  /// Read a resource at an integer location without filtering. Pass the mip level in the final coordinate where applicable.
  T Load(in uint byteOffset, out uint status);

  /// Use `RWByteAddressBuffer.Load2(in uint byteOffset, out uint status)` to obtain `uint2`.
  uint2 Load2(in uint byteOffset, out uint status);

  /// Use `RWByteAddressBuffer.Load3(in uint byteOffset, out uint status)` to obtain `uint3`.
  uint3 Load3(in uint byteOffset, out uint status);

  /// Use `RWByteAddressBuffer.Load4(in uint byteOffset, out uint status)` to obtain `uint4`.
  uint4 Load4(in uint byteOffset, out uint status);

  /// Write data to the specified resource address. Use the matching Load operation to retrieve it.
  void Store(in uint byteOffset, in T value);

  /// Use `RWByteAddressBuffer.Store2(in uint byteOffset, in uint2 value)` for its side effects.
  void Store2(in uint byteOffset, in uint2 value);

  /// Use `RWByteAddressBuffer.Store3(in uint byteOffset, in uint3 value)` for its side effects.
  void Store3(in uint byteOffset, in uint3 value);

  /// Use `RWByteAddressBuffer.Store4(in uint byteOffset, in uint4 value)` for its side effects.
  void Store4(in uint byteOffset, in uint4 value);

  /// Use `RWByteAddressBuffer.InterlockedAdd64(in uint byteOffset, in u64 value)` for its side effects.
  void InterlockedAdd64(in uint byteOffset, in u64 value);

  /// Use `RWByteAddressBuffer.InterlockedAdd64(in uint byteOffset, in u64 value, out any_int64 original)` for its side effects.
  void InterlockedAdd64(in uint byteOffset, in u64 value, out any_int64 original);

  /// Use `RWByteAddressBuffer.InterlockedMin64(in uint byteOffset, in any_int64 value)` for its side effects.
  void InterlockedMin64(in uint byteOffset, in any_int64 value);

  /// Use `RWByteAddressBuffer.InterlockedMin64(in uint byteOffset, in any_int64 value, out any_int64 original)` for its side effects.
  void InterlockedMin64(in uint byteOffset, in any_int64 value, out any_int64 original);

  /// Use `RWByteAddressBuffer.InterlockedMax64(in uint byteOffset, in any_int64 value)` for its side effects.
  void InterlockedMax64(in uint byteOffset, in any_int64 value);

  /// Use `RWByteAddressBuffer.InterlockedMax64(in uint byteOffset, in any_int64 value, out any_int64 original)` for its side effects.
  void InterlockedMax64(in uint byteOffset, in any_int64 value, out any_int64 original);

  /// Use `RWByteAddressBuffer.InterlockedAnd64(in uint byteOffset, in u64 value)` for its side effects.
  void InterlockedAnd64(in uint byteOffset, in u64 value);

  /// Use `RWByteAddressBuffer.InterlockedAnd64(in uint byteOffset, in u64 value, out any_int64 original)` for its side effects.
  void InterlockedAnd64(in uint byteOffset, in u64 value, out any_int64 original);

  /// Use `RWByteAddressBuffer.InterlockedOr64(in uint byteOffset, in u64 value)` for its side effects.
  void InterlockedOr64(in uint byteOffset, in u64 value);

  /// Use `RWByteAddressBuffer.InterlockedOr64(in uint byteOffset, in u64 value, out any_int64 original)` for its side effects.
  void InterlockedOr64(in uint byteOffset, in u64 value, out any_int64 original);

  /// Use `RWByteAddressBuffer.InterlockedXor64(in uint byteOffset, in u64 value)` for its side effects.
  void InterlockedXor64(in uint byteOffset, in u64 value);

  /// Use `RWByteAddressBuffer.InterlockedXor64(in uint byteOffset, in u64 value, out any_int64 original)` for its side effects.
  void InterlockedXor64(in uint byteOffset, in u64 value, out any_int64 original);

  /// Use `RWByteAddressBuffer.InterlockedCompareStore64(in uint byteOffset, in u64 compare, in u64 value)` for its side effects.
  void InterlockedCompareStore64(in uint byteOffset, in u64 compare, in u64 value);

  /// Use `RWByteAddressBuffer.InterlockedExchange64(in uint byteOffset, in any_int64 value, out any_int64 original)` for its side effects.
  void InterlockedExchange64(in uint byteOffset, in any_int64 value, out any_int64 original);

  /// Use `RWByteAddressBuffer.InterlockedCompareExchange64(in uint byteOffset, in u64 compare, in u64 value, out any_int64 original)` for its side effects.
  void InterlockedCompareExchange64(in uint byteOffset, in u64 compare, in u64 value, out any_int64 original);

  /// Use `RWByteAddressBuffer.InterlockedExchangeFloat(in uint byteOffest, in float value, out float original)` for its side effects.
  void InterlockedExchangeFloat(in uint byteOffest, in float value, out float original);

  /// Use `RWByteAddressBuffer.InterlockedCompareStoreFloatBitwise(in uint byteOffest, in float compare, in float value)` for its side effects.
  void InterlockedCompareStoreFloatBitwise(in uint byteOffest, in float compare, in float value);

  /// Use `RWByteAddressBuffer.InterlockedCompareExchangeFloatBitwise(in uint byteOffest, in float compare, in float value, out float original)` for its side effects.
  void InterlockedCompareExchangeFloatBitwise(in uint byteOffest, in float compare, in float value, out float original);

  /// Performs a guaranteed atomic add of value to the dest resource variable. Minimum shader model: 5.
  void InterlockedAdd(in uint byteOffset, in uint value);

  /// Performs a guaranteed atomic add of value to the dest resource variable. Minimum shader model: 5.
  void InterlockedAdd(in uint byteOffset, in uint value, out uint original);

  /// Performs a guaranteed atomic min. Minimum shader model: 5.
  void InterlockedMin(in uint byteOffset, in any_int32 value);

  /// Performs a guaranteed atomic min. Minimum shader model: 5.
  void InterlockedMin(in uint byteOffset, in any_int32 value, out uint original);

  /// Performs a guaranteed atomic max. Minimum shader model: 5.
  void InterlockedMax(in uint byteOffset, in any_int32 value);

  /// Performs a guaranteed atomic max. Minimum shader model: 5.
  void InterlockedMax(in uint byteOffset, in any_int32 value, out uint original);

  /// Performs a guaranteed atomic and. Minimum shader model: 5.
  void InterlockedAnd(in uint byteOffset, in uint value);

  /// Performs a guaranteed atomic and. Minimum shader model: 5.
  void InterlockedAnd(in uint byteOffset, in uint value, out uint original);

  /// Performs a guaranteed atomic or. Minimum shader model: 5.
  void InterlockedOr(in uint byteOffset, in uint value);

  /// Performs a guaranteed atomic or. Minimum shader model: 5.
  void InterlockedOr(in uint byteOffset, in uint value, out uint original);

  /// Performs a guaranteed atomic xor. Minimum shader model: 5.
  void InterlockedXor(in uint byteOffset, in uint value);

  /// Performs a guaranteed atomic xor. Minimum shader model: 5.
  void InterlockedXor(in uint byteOffset, in uint value, out uint original);

  /// Atomically compares the input to the comparison value. Minimum shader model: 5.
  void InterlockedCompareStore(in uint byteOffset, in uint compare, in uint value);

  /// Assigns value to dest and returns the original value. Minimum shader model: 5.
  void InterlockedExchange(in uint byteOffset, in uint value, out uint original);

  /// Atomically compares the input to the comparison value and exchanges the result. Minimum shader model: 5.
  void InterlockedCompareExchange(in uint byteOffset, in uint compare, in uint value, out uint original);

}
