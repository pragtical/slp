using System.Buffers.Binary;

/// <summary>Reads bytes as primitives with specific endianness.</summary>
public class BinaryPrimitives {

  /// <summary>Call `BinaryPrimitives.ReadBFloat16BigEndian(source)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 ReadBFloat16BigEndian(ReadOnlySpan<byte> source);

  /// <summary>Call `BinaryPrimitives.ReadBFloat16LittleEndian(source)` to obtain a `BFloat16` value.</summary>
  public static BFloat16 ReadBFloat16LittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.Double` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.Double`.</exception>
  /// <returns>The big endian value.</returns>
  public static double ReadDoubleBigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.Double` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.Double`.</exception>
  /// <returns>The little endian value.</returns>
  public static double ReadDoubleLittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.Half` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.Half`.</exception>
  /// <returns>The big endian value.</returns>
  public static Half ReadHalfBigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.Half` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.Half`.</exception>
  /// <returns>The little endian value.</returns>
  public static Half ReadHalfLittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads an `System.Int16` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain an `System.Int16`.</exception>
  /// <returns>The big endian value.</returns>
  public static short ReadInt16BigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads an `System.Int16` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain an `System.Int16`.</exception>
  /// <returns>The little endian value.</returns>
  public static short ReadInt16LittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads an `System.Int32` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain an `System.Int32`.</exception>
  /// <returns>The big endian value.</returns>
  public static int ReadInt32BigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads an `System.Int32` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain an `System.Int32`.</exception>
  /// <returns>The little endian value.</returns>
  public static int ReadInt32LittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads an `System.Int64` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain an `System.Int64`.</exception>
  /// <returns>The big endian value.</returns>
  public static long ReadInt64BigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads an `System.Int64` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain an `System.Int64`.</exception>
  /// <returns>The little endian value.</returns>
  public static long ReadInt64LittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.Int128` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.Int128`.</exception>
  /// <returns>The big endian value.</returns>
  public static Int128 ReadInt128BigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.Int128` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.Int128`.</exception>
  /// <returns>The little endian value.</returns>
  public static Int128 ReadInt128LittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.IntPtr` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.IntPtr`.</exception>
  /// <returns>The big endian value.</returns>
  public static IntPtr ReadIntPtrBigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.IntPtr` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.IntPtr`.</exception>
  /// <returns>The little endian value.</returns>
  public static IntPtr ReadIntPtrLittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.Single` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.Single`.</exception>
  /// <returns>The big endian value.</returns>
  public static float ReadSingleBigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.Single` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.Single`.</exception>
  /// <returns>The little endian value.</returns>
  public static float ReadSingleLittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UInt16` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UInt16`.</exception>
  /// <returns>The big endian value.</returns>
  public static ushort ReadUInt16BigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UInt16` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UInt16`.</exception>
  /// <returns>The little endian value.</returns>
  public static ushort ReadUInt16LittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UInt32` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UInt32`.</exception>
  /// <returns>The big endian value.</returns>
  public static uint ReadUInt32BigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UInt32` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UInt32`.</exception>
  /// <returns>The little endian value.</returns>
  public static uint ReadUInt32LittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UInt64` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UInt64`.</exception>
  /// <returns>The big endian value.</returns>
  public static ulong ReadUInt64BigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UInt64` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UInt64`.</exception>
  /// <returns>The little endian value.</returns>
  public static ulong ReadUInt64LittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UInt128` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UInt128`.</exception>
  /// <returns>The big endian value.</returns>
  public static UInt128 ReadUInt128BigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UInt128` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UInt128`.</exception>
  /// <returns>The little endian value.</returns>
  public static UInt128 ReadUInt128LittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UIntPtr` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UIntPtr`.</exception>
  /// <returns>The big endian value.</returns>
  public static UIntPtr ReadUIntPtrBigEndian(ReadOnlySpan<byte> source);

  /// <summary>Reads a `System.UIntPtr` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span to read.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`source` is too small to contain a `System.UIntPtr`.</exception>
  /// <returns>The little endian value.</returns>
  public static UIntPtr ReadUIntPtrLittleEndian(ReadOnlySpan<byte> source);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.Byte` value, which effectively does nothing for a `System.Byte`.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The passed-in value, unmodified.</returns>
  public static byte ReverseEndianness(byte value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.Int16` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static short ReverseEndianness(short value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.Int32` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static int ReverseEndianness(int value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.Int64` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static long ReverseEndianness(long value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.SByte` value, which effectively does nothing for an `System.SByte`.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The passed-in value, unmodified.</returns>
  public static sbyte ReverseEndianness(sbyte value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.UInt16` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static ushort ReverseEndianness(ushort value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.UInt32` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static uint ReverseEndianness(uint value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.UInt64` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static ulong ReverseEndianness(ulong value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.IntPtr` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static IntPtr ReverseEndianness(IntPtr value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.UIntPtr` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static UIntPtr ReverseEndianness(UIntPtr value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.Int128` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static Int128 ReverseEndianness(Int128 value);

  /// <summary>Reverses a primitive value by performing an endianness swap of the specified `System.UInt128` value.</summary>
  /// <param name="value">The value to reverse.</param>
  /// <returns>The reversed value.</returns>
  public static UInt128 ReverseEndianness(UInt128 value);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  public static void ReverseEndianness(ReadOnlySpan<int> source, Span<int> destination);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  public static void ReverseEndianness(ReadOnlySpan<Int128> source, Span<Int128> destination);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  public static void ReverseEndianness(ReadOnlySpan<long> source, Span<long> destination);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  public static void ReverseEndianness(ReadOnlySpan<IntPtr> source, Span<IntPtr> destination);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  public static void ReverseEndianness(ReadOnlySpan<short> source, Span<short> destination);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  public static void ReverseEndianness(ReadOnlySpan<UIntPtr> source, Span<UIntPtr> destination);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  public static void ReverseEndianness(ReadOnlySpan<uint> source, Span<uint> destination);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  public static void ReverseEndianness(ReadOnlySpan<UInt128> source, Span<UInt128> destination);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  public static void ReverseEndianness(ReadOnlySpan<ulong> source, Span<ulong> destination);

  /// <summary>Copies every primitive value from `source` to `destination`, reversing each primitive by performing an endianness swap as part of writing each.</summary>
  /// <param name="source">The source span to copy.</param>
  /// <param name="destination">The destination to which the source elements should be copied.</param>
  /// <exception cref="T:System.ArgumentException">The `destination`'s length is smaller than that of the `source`.</exception>
  public static void ReverseEndianness(ReadOnlySpan<ushort> source, Span<ushort> destination);

  /// <summary>Call `BinaryPrimitives.TryReadBFloat16BigEndian(source, value)` to obtain a `bool` value.</summary>
  public static bool TryReadBFloat16BigEndian(ReadOnlySpan<byte> source, out BFloat16 value);

  /// <summary>Call `BinaryPrimitives.TryReadBFloat16LittleEndian(source, value)` to obtain a `bool` value.</summary>
  public static bool TryReadBFloat16LittleEndian(ReadOnlySpan<byte> source, out BFloat16 value);

  /// <summary>Reads a `System.Double` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Double`; otherwise, `false`.</returns>
  public static bool TryReadDoubleBigEndian(ReadOnlySpan<byte> source, out double value);

  /// <summary>Reads a `System.Double` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Double`; otherwise, `false`.</returns>
  public static bool TryReadDoubleLittleEndian(ReadOnlySpan<byte> source, out double value);

  /// <summary>Reads a `System.Half` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Half`; otherwise, `false`.</returns>
  public static bool TryReadHalfBigEndian(ReadOnlySpan<byte> source, out Half value);

  /// <summary>Reads a `System.Half` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Half`; otherwise, `false`.</returns>
  public static bool TryReadHalfLittleEndian(ReadOnlySpan<byte> source, out Half value);

  /// <summary>Reads an `System.Int16` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int16`; otherwise, `false`.</returns>
  public static bool TryReadInt16BigEndian(ReadOnlySpan<byte> source, out short value);

  /// <summary>Reads an `System.Int16` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int16`; otherwise, `false`.</returns>
  public static bool TryReadInt16LittleEndian(ReadOnlySpan<byte> source, out short value);

  /// <summary>Reads an `System.Int32` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int32`; otherwise, `false`.</returns>
  public static bool TryReadInt32BigEndian(ReadOnlySpan<byte> source, out int value);

  /// <summary>Reads an `System.Int32` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int32`; otherwise, `false`.</returns>
  public static bool TryReadInt32LittleEndian(ReadOnlySpan<byte> source, out int value);

  /// <summary>Reads an `System.Int64` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int64`; otherwise, `false`.</returns>
  public static bool TryReadInt64BigEndian(ReadOnlySpan<byte> source, out long value);

  /// <summary>Reads an `System.Int64` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int64`; otherwise, `false`.</returns>
  public static bool TryReadInt64LittleEndian(ReadOnlySpan<byte> source, out long value);

  /// <summary>Reads a `System.Int128` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`false` if the span is too small to contain a `System.Int128`; otherwise, `true`.</returns>
  public static bool TryReadInt128BigEndian(ReadOnlySpan<byte> source, out Int128 value);

  /// <summary>Reads a `System.Int128` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`false` if the span is too small to contain a `System.Int128`; otherwise, `true`</returns>
  public static bool TryReadInt128LittleEndian(ReadOnlySpan<byte> source, out Int128 value);

  /// <summary>Reads a `System.IntPtr` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`false` if the span is too small to contain a `System.IntPtr`; otherwise, `true`.</returns>
  public static bool TryReadIntPtrBigEndian(ReadOnlySpan<byte> source, out IntPtr value);

  /// <summary>Reads a `System.IntPtr` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`false` if the span is too small to contain a `System.IntPtr`; otherwise, `true`.</returns>
  public static bool TryReadIntPtrLittleEndian(ReadOnlySpan<byte> source, out IntPtr value);

  /// <summary>Reads a `System.Single` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Single`; otherwise, `false`.</returns>
  public static bool TryReadSingleBigEndian(ReadOnlySpan<byte> source, out float value);

  /// <summary>Reads a `System.Single` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Single`; otherwise, `false`.</returns>
  public static bool TryReadSingleLittleEndian(ReadOnlySpan<byte> source, out float value);

  /// <summary>Reads a `System.UInt16` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt16`; otherwise, `false`.</returns>
  public static bool TryReadUInt16BigEndian(ReadOnlySpan<byte> source, out ushort value);

  /// <summary>Reads a `System.UInt16` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt16`; otherwise, `false`.</returns>
  public static bool TryReadUInt16LittleEndian(ReadOnlySpan<byte> source, out ushort value);

  /// <summary>Reads a `System.UInt32` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt32`; otherwise, `false`.</returns>
  public static bool TryReadUInt32BigEndian(ReadOnlySpan<byte> source, out uint value);

  /// <summary>Reads a `System.UInt32` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt32`; otherwise, `false`.</returns>
  public static bool TryReadUInt32LittleEndian(ReadOnlySpan<byte> source, out uint value);

  /// <summary>Reads a `System.UInt64` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt64`; otherwise, `false`.</returns>
  public static bool TryReadUInt64BigEndian(ReadOnlySpan<byte> source, out ulong value);

  /// <summary>Reads a `System.UInt64` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt64`; otherwise, `false`.</returns>
  public static bool TryReadUInt64LittleEndian(ReadOnlySpan<byte> source, out ulong value);

  /// <summary>Reads a `System.UInt128` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`false` if the span is too small to contain a `System.UInt128`; otherwise, `true`.</returns>
  public static bool TryReadUInt128BigEndian(ReadOnlySpan<byte> source, out UInt128 value);

  /// <summary>Reads a `System.UInt128` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`false` if the span is too small to contain a `System.UInt128`; otherwise, `true`.</returns>
  public static bool TryReadUInt128LittleEndian(ReadOnlySpan<byte> source, out UInt128 value);

  /// <summary>Reads a `System.UIntPtr` from the beginning of a read-only span of bytes, as big endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as big endian.</param>
  /// <returns>`false` if the span is too small to contain a `System.UIntPtr`; otherwise, `true`.</returns>
  public static bool TryReadUIntPtrBigEndian(ReadOnlySpan<byte> source, out UIntPtr value);

  /// <summary>Reads a `System.UIntPtr` from the beginning of a read-only span of bytes, as little endian.</summary>
  /// <param name="source">The read-only span of bytes to read.</param>
  /// <param name="value">When this method returns, contains the value read out of the read-only span of bytes, as little endian.</param>
  /// <returns>`false` if the span is too small to contain a `System.UIntPtr`; otherwise, `true`.</returns>
  public static bool TryReadUIntPtrLittleEndian(ReadOnlySpan<byte> source, out UIntPtr value);

  /// <summary>Call `BinaryPrimitives.TryWriteBFloat16BigEndian(destination, value)` to obtain a `bool` value.</summary>
  public static bool TryWriteBFloat16BigEndian(Span<byte> destination, BFloat16 value);

  /// <summary>Call `BinaryPrimitives.TryWriteBFloat16LittleEndian(destination, value)` to obtain a `bool` value.</summary>
  public static bool TryWriteBFloat16LittleEndian(Span<byte> destination, BFloat16 value);

  /// <summary>Writes a `System.Double` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Double`; otherwise, `false`.</returns>
  public static bool TryWriteDoubleBigEndian(Span<byte> destination, double value);

  /// <summary>Writes a `System.Double` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Double`; otherwise, `false`.</returns>
  public static bool TryWriteDoubleLittleEndian(Span<byte> destination, double value);

  /// <summary>Writes a `System.Half` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Half`; otherwise, `false`.</returns>
  public static bool TryWriteHalfBigEndian(Span<byte> destination, Half value);

  /// <summary>Writes a `System.Half` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Half`; otherwise, `false`.</returns>
  public static bool TryWriteHalfLittleEndian(Span<byte> destination, Half value);

  /// <summary>Writes an `System.Int16` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int16`; otherwise, `false`.</returns>
  public static bool TryWriteInt16BigEndian(Span<byte> destination, short value);

  /// <summary>Writes an `System.Int16` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int16`; otherwise, `false`.</returns>
  public static bool TryWriteInt16LittleEndian(Span<byte> destination, short value);

  /// <summary>Writes an `System.Int32` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int32`; otherwise, `false`.</returns>
  public static bool TryWriteInt32BigEndian(Span<byte> destination, int value);

  /// <summary>Writes an `System.Int32` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int32`; otherwise, `false`.</returns>
  public static bool TryWriteInt32LittleEndian(Span<byte> destination, int value);

  /// <summary>Writes an `System.Int64` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int64`; otherwise, `false`.</returns>
  public static bool TryWriteInt64BigEndian(Span<byte> destination, long value);

  /// <summary>Writes an `System.Int64` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain an `System.Int64`; otherwise, `false`.</returns>
  public static bool TryWriteInt64LittleEndian(Span<byte> destination, long value);

  /// <summary>Writes a `System.Int128` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`false` if the span is too small to contain the value; otherwise, `true`.</returns>
  public static bool TryWriteInt128BigEndian(Span<byte> destination, Int128 value);

  /// <summary>Writes a `System.Int128` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`false` if the span is too small to contain the value; otherwise, `true`.</returns>
  public static bool TryWriteInt128LittleEndian(Span<byte> destination, Int128 value);

  /// <summary>Writes a `System.IntPtr` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`false` if the span is too small to contain the value; otherwise, `true`.</returns>
  public static bool TryWriteIntPtrBigEndian(Span<byte> destination, IntPtr value);

  /// <summary>Writes a `System.IntPtr` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`false` if the span is too small to contain the value; otherwise, `true`.</returns>
  public static bool TryWriteIntPtrLittleEndian(Span<byte> destination, IntPtr value);

  /// <summary>Writes a `System.Single` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Single`; otherwise, `false`.</returns>
  public static bool TryWriteSingleBigEndian(Span<byte> destination, float value);

  /// <summary>Writes a `System.Single` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.Single`; otherwise, `false`.</returns>
  public static bool TryWriteSingleLittleEndian(Span<byte> destination, float value);

  /// <summary>Writes a `System.UInt16` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt16`; otherwise, `false`.</returns>
  public static bool TryWriteUInt16BigEndian(Span<byte> destination, ushort value);

  /// <summary>Writes a `System.UInt16` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt16`; otherwise, `false`.</returns>
  public static bool TryWriteUInt16LittleEndian(Span<byte> destination, ushort value);

  /// <summary>Writes a `System.UInt32` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt32`; otherwise, `false`.</returns>
  public static bool TryWriteUInt32BigEndian(Span<byte> destination, uint value);

  /// <summary>Writes a `System.UInt32` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt32`; otherwise, `false`.</returns>
  public static bool TryWriteUInt32LittleEndian(Span<byte> destination, uint value);

  /// <summary>Writes a `System.UInt64` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt64`; otherwise, `false`.</returns>
  public static bool TryWriteUInt64BigEndian(Span<byte> destination, ulong value);

  /// <summary>Writes a `System.UInt64` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`true` if the span is large enough to contain a `System.UInt64`; otherwise, `false`.</returns>
  public static bool TryWriteUInt64LittleEndian(Span<byte> destination, ulong value);

  /// <summary>Writes a `System.UInt128` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`false` if the span is too small to contain the value; otherwise, `true`.</returns>
  public static bool TryWriteUInt128BigEndian(Span<byte> destination, UInt128 value);

  /// <summary>Writes a `System.UInt128` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`false` if the span is too small to contain the value; otherwise, `true`.</returns>
  public static bool TryWriteUInt128LittleEndian(Span<byte> destination, UInt128 value);

  /// <summary>Writes a `System.UIntPtr` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`false` if the span is too small to contain the value; otherwise, `true`.</returns>
  public static bool TryWriteUIntPtrBigEndian(Span<byte> destination, UIntPtr value);

  /// <summary>Writes a `System.UIntPtr` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <returns>`false` if the span is too small to contain the value; otherwise, `true`.</returns>
  public static bool TryWriteUIntPtrLittleEndian(Span<byte> destination, UIntPtr value);

  /// <summary>Call `BinaryPrimitives.WriteBFloat16BigEndian(destination, value)`.</summary>
  public static void WriteBFloat16BigEndian(Span<byte> destination, BFloat16 value);

  /// <summary>Call `BinaryPrimitives.WriteBFloat16LittleEndian(destination, value)`.</summary>
  public static void WriteBFloat16LittleEndian(Span<byte> destination, BFloat16 value);

  /// <summary>Writes a `System.Double` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.Double`.</exception>
  public static void WriteDoubleBigEndian(Span<byte> destination, double value);

  /// <summary>Writes a `System.Double` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.Double`.</exception>
  public static void WriteDoubleLittleEndian(Span<byte> destination, double value);

  /// <summary>Writes a `System.Half` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.Half`.</exception>
  public static void WriteHalfBigEndian(Span<byte> destination, Half value);

  /// <summary>Writes a `System.Half` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.Half`.</exception>
  public static void WriteHalfLittleEndian(Span<byte> destination, Half value);

  /// <summary>Writes an `System.Int16` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain an `System.Int16`.</exception>
  public static void WriteInt16BigEndian(Span<byte> destination, short value);

  /// <summary>Writes an `System.Int16` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain an `System.Int16`.</exception>
  public static void WriteInt16LittleEndian(Span<byte> destination, short value);

  /// <summary>Writes an `System.Int32` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain an `System.Int32`.</exception>
  public static void WriteInt32BigEndian(Span<byte> destination, int value);

  /// <summary>Writes an `System.Int32` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain an `System.Int32`.</exception>
  public static void WriteInt32LittleEndian(Span<byte> destination, int value);

  /// <summary>Writes an `System.Int64` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain an `System.Int64`.</exception>
  public static void WriteInt64BigEndian(Span<byte> destination, long value);

  /// <summary>Writes an `System.Int64` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain an `System.Int64`.</exception>
  public static void WriteInt64LittleEndian(Span<byte> destination, long value);

  /// <summary>Writes a `System.Int128` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.Int128`.</exception>
  public static void WriteInt128BigEndian(Span<byte> destination, Int128 value);

  /// <summary>Writes a `System.Int128` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.Int128`.</exception>
  public static void WriteInt128LittleEndian(Span<byte> destination, Int128 value);

  /// <summary>Writes a `System.IntPtr` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.IntPtr`.</exception>
  public static void WriteIntPtrBigEndian(Span<byte> destination, IntPtr value);

  /// <summary>Writes a `System.IntPtr` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.IntPtr`.</exception>
  public static void WriteIntPtrLittleEndian(Span<byte> destination, IntPtr value);

  /// <summary>Writes a `System.Single` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.Single`.</exception>
  public static void WriteSingleBigEndian(Span<byte> destination, float value);

  /// <summary>Writes a `System.Single` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.Single`.</exception>
  public static void WriteSingleLittleEndian(Span<byte> destination, float value);

  /// <summary>Writes a `System.UInt16` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UInt16`.</exception>
  public static void WriteUInt16BigEndian(Span<byte> destination, ushort value);

  /// <summary>Writes a `System.UInt16` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UInt16`.</exception>
  public static void WriteUInt16LittleEndian(Span<byte> destination, ushort value);

  /// <summary>Writes a `System.UInt32` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UInt32`.</exception>
  public static void WriteUInt32BigEndian(Span<byte> destination, uint value);

  /// <summary>Writes a `System.UInt32` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UInt32`.</exception>
  public static void WriteUInt32LittleEndian(Span<byte> destination, uint value);

  /// <summary>Writes a `System.UInt64` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UInt64`.</exception>
  public static void WriteUInt64BigEndian(Span<byte> destination, ulong value);

  /// <summary>Writes a `System.UInt64` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UInt64`.</exception>
  public static void WriteUInt64LittleEndian(Span<byte> destination, ulong value);

  /// <summary>Writes a `System.UInt128` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UInt128`.</exception>
  public static void WriteUInt128BigEndian(Span<byte> destination, UInt128 value);

  /// <summary>Writes a `System.UInt128` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UInt128`.</exception>
  public static void WriteUInt128LittleEndian(Span<byte> destination, UInt128 value);

  /// <summary>Writes a `System.UIntPtr` into a span of bytes, as big endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as big endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UIntPtr`.</exception>
  public static void WriteUIntPtrBigEndian(Span<byte> destination, UIntPtr value);

  /// <summary>Writes a `System.UIntPtr` into a span of bytes, as little endian.</summary>
  /// <param name="destination">The span of bytes where the value is to be written, as little endian.</param>
  /// <param name="value">The value to write into the span of bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`destination` is too small to contain a `System.UIntPtr`.</exception>
  public static void WriteUIntPtrLittleEndian(Span<byte> destination, UIntPtr value);
}
