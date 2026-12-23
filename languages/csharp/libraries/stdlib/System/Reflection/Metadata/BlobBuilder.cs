using System.Reflection.Metadata;

/// <summary>Use `BlobBuilder` from `System.Reflection.Metadata.BlobBuilder`.</summary>
public class BlobBuilder {

  /// <summary>Access the `int` property `BlobBuilder.Count`.</summary>
  public int Count { get; }

  /// <summary>Call `new BlobBuilder(capacity)`.</summary>
  public BlobBuilder(int capacity = 256);

  /// <summary>Call `Align(alignment)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void Align(int alignment);

  /// <summary>Call `Clear()`.</summary>
  public void Clear();

  /// <summary>Compares the current content of this writer with another one.</summary>
  /// <param name="other">A `System.Reflection.Metadata.BlobBuilder` instance to compare with this one.</param>
  /// <exception cref="T:System.InvalidOperationException">Content is not available; the builder has been linked with another one.</exception>
  /// <returns>`true` if equal; otherwise, `false`.</returns>
  public bool ContentEquals(BlobBuilder other);

  /// <summary>Returns a sequence of all blobs that represent the content of the builder.</summary>
  /// <exception cref="T:System.InvalidOperationException">Content is not available; the builder has been linked with another one.</exception>
  /// <returns>A sequence of blobs.</returns>
  public Blobs GetBlobs();

  /// <summary>Call `LinkPrefix(prefix)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`prefix` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void LinkPrefix(BlobBuilder prefix);

  /// <summary>Call `LinkSuffix(suffix)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`suffix` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void LinkSuffix(BlobBuilder suffix);

  /// <summary>Call `PadTo(position)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void PadTo(int position);

  /// <summary>Reserves a contiguous block of bytes.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is negative.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public Blob ReserveBytes(int byteCount);

  /// <summary>Call `ToArray()` to obtain a `byte[]` value.</summary>
  /// <exception cref="T:System.InvalidOperationException">Content is not available; the builder has been linked with another one.</exception>
  public byte[] ToArray();

  /// <summary>Call `ToArray(start, byteCount)` to obtain a `byte[]` value.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The range specified by `start` and `byteCount` falls outside of the bounds of the buffer content.</exception>
  /// <exception cref="T:System.InvalidOperationException">Content is not available; the builder has been linked with another one.</exception>
  public byte[] ToArray(int start, int byteCount);

  /// <summary>Call `ToImmutableArray()` to obtain a `ImmutableArray&lt;byte&gt;` value.</summary>
  /// <exception cref="T:System.InvalidOperationException">Content is not available; the builder has been linked with another one.</exception>
  public ImmutableArray<byte> ToImmutableArray();

  /// <summary>Call `ToImmutableArray(start, byteCount)` to obtain a `ImmutableArray&lt;byte&gt;` value.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The range specified by `start` and `byteCount` falls outside of the bounds of the buffer content.</exception>
  /// <exception cref="T:System.InvalidOperationException">Content is not available; the builder has been linked with another one.</exception>
  public ImmutableArray<byte> ToImmutableArray(int start, int byteCount);

  /// <summary>Attempts to write a sequence of bytes to the builder. A return value indicates the number of bytes successfully written.</summary>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is negative.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  /// <returns>The number of bytes successfully written from `source`.</returns>
  public int TryWriteBytes(Stream source, int byteCount);

  /// <summary>Writes a `System.Boolean` value to the builder.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteBoolean(bool value);

  /// <summary>Writes a `System.Byte` value to the builder.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteByte(byte value);

  /// <summary>Writes a specified number of bytes from a buffer to the builder.</summary>
  /// <param name="byteCount">The number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is negative.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable, it has been linked with another one.</exception>
  public void WriteBytes(byte* buffer, int byteCount);

  /// <summary>Writes a specified number of occurrences of a byte value to the builder.</summary>
  /// <param name="byteCount">The number of occurences of `value` to write.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is negative.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable, it has been linked with another one.</exception>
  public void WriteBytes(byte value, int byteCount);

  /// <summary>Writes the contents of a byte array to the builder.</summary>
  /// <param name="buffer">The byte array to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteBytes(byte[] buffer);

  /// <summary>Writes a specified number of bytes starting at a specified index in a byte array to the builder.</summary>
  /// <param name="byteCount">The number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The range specified by `start` and `byteCount` falls outside of the bounds of `buffer`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteBytes(byte[] buffer, int start, int byteCount);

  /// <summary>Writes the contents of an immutable byte array to the builder.</summary>
  /// <param name="buffer">The array to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteBytes(ImmutableArray<byte> buffer);

  /// <summary>Writes a specified number of bytes starting at a specified index of an immutable array to the builder.</summary>
  /// <param name="byteCount">The number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The range specified by `start` and `byteCount` falls outside of the bounds of the `buffer`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteBytes(ImmutableArray<byte> buffer, int start, int byteCount);

  /// <summary>Implements compressed unsigned integer encoding as defined by ECMA-335-II chapter 23.2: Blobs and signatures.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` can't be represented as a compressed unsigned integer.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteCompressedInteger(int value);

  /// <summary>Implements compressed signed integer encoding as defined by ECMA-335-II chapter 23.2: Blobs and signatures.</summary>
  /// <param name="value">The value to write.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` can't be represented as a compressed signed integer.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteCompressedSignedInteger(int value);

  /// <summary>Writes a constant value (see ECMA-335 Partition II section 22.9) at the current position.</summary>
  /// <param name="value">The constant value to write.</param>
  /// <exception cref="T:System.ArgumentException">`value` is not of a constant type.</exception>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteConstant(object value);

  /// <summary>Call `WriteContentTo(destination)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">Content is not available, the builder has been linked with another one.</exception>
  public void WriteContentTo(Stream destination);

  /// <summary>Call `WriteContentTo(destination)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`destination` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">Content is not available, the builder has been linked with another one.</exception>
  public void WriteContentTo(BlobBuilder destination);

  /// <summary>Call `WriteContentTo(destination)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`destination` is default (`System.Reflection.Metadata.BlobWriter`).</exception>
  /// <exception cref="T:System.InvalidOperationException">Content is not available, the builder has been linked with another one.</exception>
  public void WriteContentTo(ref BlobWriter destination);

  /// <summary>Call `WriteDateTime(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteDateTime(DateTime value);

  /// <summary>Call `WriteDecimal(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteDecimal(decimal value);

  /// <summary>Call `WriteDouble(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteDouble(double value);

  /// <summary>Call `WriteGuid(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteGuid(Guid value);

  /// <summary>Call `WriteInt16(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteInt16(short value);

  /// <summary>Call `WriteInt16BE(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteInt16BE(short value);

  /// <summary>Call `WriteInt32(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteInt32(int value);

  /// <summary>Call `WriteInt32BE(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteInt32BE(int value);

  /// <summary>Call `WriteInt64(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteInt64(long value);

  /// <summary>Writes a reference to a heap (heap offset) or a table (row number).</summary>
  /// <param name="reference">Heap offset or table row number.</param>
  /// <param name="isSmall">`true` to encode the reference as a 16-bit integer; `false` to encode it as a 32-bit integer.</param>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteReference(int reference, bool isSmall);

  /// <summary>Call `WriteSByte(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteSByte(sbyte value);

  /// <summary>Writes a string in SerString format (see ECMA-335-II 23.3 Custom attributes).</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteSerializedString(string value);

  /// <summary>Call `WriteSingle(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteSingle(float value);

  /// <summary>Call `WriteUInt16(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUInt16(ushort value);

  /// <summary>Call `WriteUInt16BE(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUInt16BE(ushort value);

  /// <summary>Call `WriteUInt32(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUInt32(uint value);

  /// <summary>Call `WriteUInt32BE(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUInt32BE(uint value);

  /// <summary>Call `WriteUInt64(value)`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUInt64(ulong value);

  /// <summary>Writes a string in User String (#US) heap format (see ECMA-335-II 24.2.4 #US and #Blob heaps).</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUserString(string value);

  /// <summary>Writes a UTF16 (little-endian) encoded character array at the current position.</summary>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUTF16(char[] value);

  /// <summary>Writes UTF16 (little-endian) encoded string at the current position.</summary>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUTF16(string value);

  /// <summary>Writes a UTF8 encoded string at the current position.</summary>
  /// <param name="value">Constant value.</param>
  /// <param name="allowUnpairedSurrogates">`true` to encode unpaired surrogates as specified; `false` to replace them with a U+FFFD character.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUTF8(string value, bool allowUnpairedSurrogates = true);

  /// <summary>Use `Blobs` from `System.Reflection.Metadata.BlobBuilder.Blobs`.</summary>
  public struct Blobs {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public Blob Current { get; }

    /// <summary>Call `GetEnumerator()` to obtain a `Blobs` value.</summary>
    public Blobs GetEnumerator();

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the collection.</summary>
    public void Reset();
  }
}
