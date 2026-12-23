using System.Numerics;

/// <summary>Provides utility methods for intrinsic bit-twiddling operations. The methods use hardware intrinsics when available on the underlying platform; otherwise, they use optimized software fallbacks.</summary>
public class BitOperations {

  /// <summary>Accumulates the CRC (Cyclic redundancy check) checksum.</summary>
  /// <param name="crc">The base value to calculate checksum on.</param>
  /// <param name="data">The data for which to compute the checksum.</param>
  /// <returns>The CRC-checksum.</returns>
  public static uint Crc32C(uint crc, byte data);

  /// <summary>Accumulates the CRC (Cyclic redundancy check) checksum.</summary>
  /// <param name="crc">The base value to calculate checksum on.</param>
  /// <param name="data">The data for which to compute the checksum.</param>
  /// <returns>The CRC-checksum.</returns>
  public static uint Crc32C(uint crc, ushort data);

  /// <summary>Accumulates the CRC (Cyclic redundancy check) checksum.</summary>
  /// <param name="crc">The base value to calculate checksum on.</param>
  /// <param name="data">The data for which to compute the checksum.</param>
  /// <returns>The CRC-checksum.</returns>
  public static uint Crc32C(uint crc, uint data);

  /// <summary>Accumulates the CRC (Cyclic redundancy check) checksum.</summary>
  /// <param name="crc">The base value to calculate checksum on.</param>
  /// <param name="data">The data for which to compute the checksum.</param>
  /// <returns>The CRC-checksum.</returns>
  public static uint Crc32C(uint crc, ulong data);

  /// <summary>Evaluates whether the specified `System.Int32` value is a power of two.</summary>
  /// <param name="value">The value to evaluate as being a power of two.</param>
  /// <returns>`true` if the specified value is a power of two; `false` otherwise.</returns>
  public static bool IsPow2(int value);

  /// <summary>Evaluates whether the specified `System.Int64` value is a power of two.</summary>
  /// <param name="value">The value to evaluate as being a power of two.</param>
  /// <returns>`true` if the specified value is a power of two; `false` otherwise.</returns>
  public static bool IsPow2(long value);

  /// <summary>Determines whether the specified integral value is a power of 2.</summary>
  /// <param name="value">The value.</param>
  /// <returns>`true` if the value is a power of 2; `false` otherwise.</returns>
  public static bool IsPow2(IntPtr value);

  /// <summary>Evaluates whether the specified `System.UInt32` value is a power of two.</summary>
  /// <param name="value">The value to evaluate as being a power of two.</param>
  /// <returns>`true` if the specified value is a power of two; `false` otherwise.</returns>
  public static bool IsPow2(uint value);

  /// <summary>Evaluates whether the specified `System.UInt64` value is a power of two.</summary>
  /// <param name="value">The value to evaluate as being a power of two.</param>
  /// <returns>`true` if the specified value is a power of two; `false` otherwise.</returns>
  public static bool IsPow2(ulong value);

  /// <summary>Determines whether the specified integral value is a power of 2.</summary>
  /// <param name="value">The value.</param>
  /// <returns>`true` if the value is a power of 2; `false` otherwise.</returns>
  public static bool IsPow2(UIntPtr value);

  /// <summary>Counts the number of leading zero bits in an unsigned 32-bit integer mask.</summary>
  /// <param name="value">The mask.</param>
  /// <returns>The number of leading zero bits in a mask.</returns>
  public static int LeadingZeroCount(uint value);

  /// <summary>Counts the number of leading zero bits in an unsigned 64-bit integer mask.</summary>
  /// <param name="value">The mask.</param>
  /// <returns>The number of leading zero bits in a mask.</returns>
  public static int LeadingZeroCount(ulong value);

  /// <summary>Counts the number of leading zero bits in a mask. Similar in behavior to the x86 instruction LZCNT.</summary>
  /// <param name="value">The value.</param>
  /// <returns>The count of leading zeros bits in a mask.</returns>
  public static int LeadingZeroCount(UIntPtr value);

  /// <summary>Returns the integer (floor) log of the specified value, base 2.</summary>
  /// <param name="value">The number from which to obtain the logarithm.</param>
  /// <returns>The log of the specified value, base 2.</returns>
  public static int Log2(uint value);

  /// <summary>Returns the integer (floor) log of the specified value, base 2.</summary>
  /// <param name="value">The number from which to obtain the logarithm.</param>
  /// <returns>The log of the specified value, base 2.</returns>
  public static int Log2(ulong value);

  /// <summary>Returns the integer (floor) log of the specified value, base 2.</summary>
  /// <param name="value">The value.</param>
  /// <returns>The logarithm value.</returns>
  public static int Log2(UIntPtr value);

  /// <summary>Returns the population count (number of bits set) of a mask.</summary>
  /// <param name="value">The mask.</param>
  /// <returns>The population count of a mask.</returns>
  public static int PopCount(uint value);

  /// <summary>Returns the population count (number of bits set) of an unsigned 64-bit integer mask.</summary>
  /// <param name="value">The mask.</param>
  /// <returns>The population count of the mask.</returns>
  public static int PopCount(ulong value);

  /// <summary>Returns the population count (number of bits set) of a mask. Similar in behavior to the x86 instruction POPCNT.</summary>
  /// <param name="value">The value.</param>
  /// <returns>The population count.</returns>
  public static int PopCount(UIntPtr value);

  /// <summary>Rotates the specified value left by the specified number of bits.</summary>
  /// <param name="value">The value to rotate.</param>
  /// <param name="offset">The number of bits to rotate by. Any value outside the range [0..31] is treated as congruent mod 32.</param>
  /// <returns>The rotated value.</returns>
  public static uint RotateLeft(uint value, int offset);

  /// <summary>Rotates the specified value left by the specified number of bits.</summary>
  /// <param name="value">The value to rotate.</param>
  /// <param name="offset">The number of bits to rotate by. Any value outside the range [0..63] is treated as congruent mod 64.</param>
  /// <returns>The rotated value.</returns>
  public static ulong RotateLeft(ulong value, int offset);

  /// <summary>Rotates the specified value left by the specified number of bits. Similar in behavior to the x86 instruction ROL.</summary>
  /// <param name="value">The value to rotate.</param>
  /// <param name="offset">The number of bits to rotate by. Any value outside the range [0..31] is treated as congruent mod 32 on a 32-bit process, and any value outside the range [0..63] is treated as congruent mod 64 on a 64-bit process.</param>
  /// <returns>The rotated value.</returns>
  public static UIntPtr RotateLeft(UIntPtr value, int offset);

  /// <summary>Rotates the specified value right by the specified number of bits.</summary>
  /// <param name="value">The value to rotate.</param>
  /// <param name="offset">The number of bits to rotate by. Any value outside the range [0..31] is treated as congruent mod 32.</param>
  /// <returns>The rotated value.</returns>
  public static uint RotateRight(uint value, int offset);

  /// <summary>Rotates the specified value right by the specified number of bits.</summary>
  /// <param name="value">The value to rotate.</param>
  /// <param name="offset">The number of bits to rotate by. Any value outside the range [0..63] is treated as congruent mod 64.</param>
  /// <returns>The rotated value.</returns>
  public static ulong RotateRight(ulong value, int offset);

  /// <summary>Rotates the specified value right by the specified number of bits. Similar in behavior to the x86 instruction ROR.</summary>
  /// <param name="value">The value to rotate.</param>
  /// <param name="offset">The number of bits to rotate by. Any value outside the range [0..31] is treated as congruent mod 32 on a 32-bit process, and any value outside the range [0..63] is treated as congruent mod 64 on a 64-bit process.</param>
  /// <returns>The rotated value.</returns>
  public static UIntPtr RotateRight(UIntPtr value, int offset);

  /// <summary>Rounds the specified `System.UInt32` value up to a power of two.</summary>
  /// <param name="value">The value to round up to a power of two.</param>
  /// <returns>The smallest power of two that's greater than or equal to `value`. If `value` is 0 or the result overflows, returns 0.</returns>
  public static uint RoundUpToPowerOf2(uint value);

  /// <summary>Rounds the specified `System.UInt64` value up to a power of two.</summary>
  /// <param name="value">The value to round up to a power of two.</param>
  /// <returns>The smallest power of two that's greater than or equal to `value`. If `value` is 0 or the result overflows, returns 0.</returns>
  public static ulong RoundUpToPowerOf2(ulong value);

  /// <summary>Rounds the given integral value up to a power of 2.</summary>
  /// <param name="value">The value.</param>
  /// <returns>The smallest power of 2 that is greater than or equal to `value`. If `value` is 0 or the result overflows, returns 0.</returns>
  public static UIntPtr RoundUpToPowerOf2(UIntPtr value);

  /// <summary>Counts the number of trailing zero bits in an 32-bit integer value mask.</summary>
  /// <param name="value">The mask.</param>
  /// <returns>The number of trailing zero bits in the integer value.</returns>
  public static int TrailingZeroCount(int value);

  /// <summary>Counts the number of trailing zero bits in a 64-bit integer value mask.</summary>
  /// <param name="value">The mask.</param>
  /// <returns>The number of trailing zero bits in the mask.</returns>
  public static int TrailingZeroCount(long value);

  /// <summary>Counts the number of trailing zero bits in a mask. Similar in behavior to the x86 instruction TZCNT.</summary>
  /// <param name="value">The value.</param>
  /// <returns>The count of trailing zero bits in a mask.</returns>
  public static int TrailingZeroCount(IntPtr value);

  /// <summary>Counts the number of trailing zero bits in an unsigned 32-bit integer value mask.</summary>
  /// <param name="value">The mask.</param>
  /// <returns>The number of trailing zero bits in the mask.</returns>
  public static int TrailingZeroCount(uint value);

  /// <summary>Count the number of trailing zero bits in an unsigned 64-bit integer value mask.</summary>
  /// <param name="value">The mask.</param>
  /// <returns>The number of trailing zero bits in the mask.</returns>
  public static int TrailingZeroCount(ulong value);

  /// <summary>Counts the number of trailing zero bits in a mask. Similar in behavior to the x86 instruction TZCNT.</summary>
  /// <param name="value">The value.</param>
  /// <returns>The count of trailing zero bits in a mask.</returns>
  public static int TrailingZeroCount(UIntPtr value);
}
