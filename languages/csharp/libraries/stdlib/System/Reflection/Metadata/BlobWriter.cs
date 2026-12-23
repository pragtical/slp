using System.Reflection.Metadata;

/// <summary>Use `BlobWriter` from `System.Reflection.Metadata.BlobWriter`.</summary>
public struct BlobWriter {

  /// <summary>Access the `Blob` property `BlobWriter.Blob`.</summary>
  public Blob Blob { get; }

  /// <summary>Access the `int` property `BlobWriter.Length`.</summary>
  public int Length { get; }

  /// <summary>Access the `int` property `BlobWriter.Offset`.</summary>
  public int Offset { get; set; }

  /// <summary>Access the `int` property `BlobWriter.RemainingBytes`.</summary>
  public int RemainingBytes { get; }

  /// <summary>Call `new BlobWriter(buffer)`.</summary>
  public BlobWriter(byte[] buffer);

  /// <summary>Call `new BlobWriter(buffer, start, count)`.</summary>
  public BlobWriter(byte[] buffer, int start, int count);

  /// <summary>Call `new BlobWriter(size)`.</summary>
  public BlobWriter(int size);

  /// <summary>Call `new BlobWriter(blob)`.</summary>
  public BlobWriter(Blob blob);

  /// <summary>Call `Align(alignment)`.</summary>
  public void Align(int alignment);

  /// <summary>Call `Clear()`.</summary>
  public void Clear();

  /// <summary>Compares the current content of this writer with another one.</summary>
  public bool ContentEquals(BlobWriter other);

  /// <summary>Call `PadTo(offset)`.</summary>
  public void PadTo(int offset);

  /// <summary>Call `ToArray()` to obtain a `byte[]` value.</summary>
  public byte[] ToArray();

  /// <summary>Call `ToArray(start, byteCount)` to obtain a `byte[]` value.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The range specified by `start` and `byteCount` falls outside of the bounds of the buffer content.</exception>
  public byte[] ToArray(int start, int byteCount);

  /// <summary>Call `ToImmutableArray()` to obtain a `ImmutableArray&lt;byte&gt;` value.</summary>
  public ImmutableArray<byte> ToImmutableArray();

  /// <summary>Call `ToImmutableArray(start, byteCount)` to obtain a `ImmutableArray&lt;byte&gt;` value.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Range specified by `start` and `byteCount` falls outside of the bounds of the buffer content.</exception>
  public ImmutableArray<byte> ToImmutableArray(int start, int byteCount);

  /// <summary>Call `WriteBoolean(value)`.</summary>
  public void WriteBoolean(bool value);

  /// <summary>Call `WriteByte(value)`.</summary>
  public void WriteByte(byte value);

  /// <summary>Call `WriteBytes(buffer, byteCount)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is negative.</exception>
  public void WriteBytes(byte* buffer, int byteCount);

  /// <summary>Call `WriteBytes(value, byteCount)`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is negative.</exception>
  public void WriteBytes(byte value, int byteCount);

  /// <summary>Call `WriteBytes(buffer)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  public void WriteBytes(byte[] buffer);

  /// <summary>Call `WriteBytes(buffer, start, byteCount)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Range specified by `start` and `byteCount` falls outside of the bounds of the `buffer`.</exception>
  public void WriteBytes(byte[] buffer, int start, int byteCount);

  /// <summary>Call `WriteBytes(buffer)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  public void WriteBytes(ImmutableArray<byte> buffer);

  /// <summary>Call `WriteBytes(buffer, start, byteCount)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Range specified by `start` and `byteCount` falls outside of the bounds of the `buffer`.</exception>
  public void WriteBytes(ImmutableArray<byte> buffer, int start, int byteCount);

  /// <summary>Call `WriteBytes(source, byteCount)` to obtain a `int` value.</summary>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`byteCount` is negative.</exception>
  public int WriteBytes(Stream source, int byteCount);

  /// <summary>Call `WriteBytes(source)`.</summary>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public void WriteBytes(BlobBuilder source);

  /// <summary>Implements compressed unsigned integer encoding as defined by ECMA-335-II chapter 23.2: Blobs and signatures.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` can't be represented as a compressed unsigned integer.</exception>
  public void WriteCompressedInteger(int value);

  /// <summary>Implements compressed signed integer encoding as defined by ECMA-335-II chapter 23.2: Blobs and signatures.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` can't be represented as a compressed signed integer.</exception>
  public void WriteCompressedSignedInteger(int value);

  /// <summary>Writes a constant value (see ECMA-335 Partition II section 22.9) at the current position.</summary>
  /// <exception cref="T:System.ArgumentException">`value` is not of a constant type.</exception>
  public void WriteConstant(object value);

  /// <summary>Call `WriteDateTime(value)`.</summary>
  public void WriteDateTime(DateTime value);

  /// <summary>Call `WriteDecimal(value)`.</summary>
  public void WriteDecimal(decimal value);

  /// <summary>Call `WriteDouble(value)`.</summary>
  public void WriteDouble(double value);

  /// <summary>Call `WriteGuid(value)`.</summary>
  public void WriteGuid(Guid value);

  /// <summary>Call `WriteInt16(value)`.</summary>
  public void WriteInt16(short value);

  /// <summary>Call `WriteInt16BE(value)`.</summary>
  public void WriteInt16BE(short value);

  /// <summary>Call `WriteInt32(value)`.</summary>
  public void WriteInt32(int value);

  /// <summary>Call `WriteInt32BE(value)`.</summary>
  public void WriteInt32BE(int value);

  /// <summary>Call `WriteInt64(value)`.</summary>
  public void WriteInt64(long value);

  /// <summary>Writes a reference to a heap (heap offset) or a table (row number).</summary>
  /// <param name="reference">Heap offset or table row number.</param>
  /// <param name="isSmall">`true` to encode the reference as 16-bit integer, `false` to encode as 32-bit integer.</param>
  public void WriteReference(int reference, bool isSmall);

  /// <summary>Call `WriteSByte(value)`.</summary>
  public void WriteSByte(sbyte value);

  /// <summary>Writes a string in SerString format (see ECMA-335-II 23.3 Custom attributes).</summary>
  /// <exception cref="T:System.InvalidOperationException">The builder is not writable; it has been linked with another one.</exception>
  public void WriteSerializedString(string str);

  /// <summary>Call `WriteSingle(value)`.</summary>
  public void WriteSingle(float value);

  /// <summary>Call `WriteUInt16(value)`.</summary>
  public void WriteUInt16(ushort value);

  /// <summary>Call `WriteUInt16BE(value)`.</summary>
  public void WriteUInt16BE(ushort value);

  /// <summary>Call `WriteUInt32(value)`.</summary>
  public void WriteUInt32(uint value);

  /// <summary>Call `WriteUInt32BE(value)`.</summary>
  public void WriteUInt32BE(uint value);

  /// <summary>Call `WriteUInt64(value)`.</summary>
  public void WriteUInt64(ulong value);

  /// <summary>Writes a string in User String (#US) heap format (see ECMA-335-II 24.2.4 #US and #Blob heaps).</summary>
  /// <exception cref="T:System.InvalidOperationException">Builder is not writable, it has been linked with another one.</exception>
  public void WriteUserString(string value);

  /// <summary>Writes a UTF16 (little-endian) encoded string at the current position.</summary>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void WriteUTF16(char[] value);

  /// <summary>Writes a UTF16 (little-endian) encoded string at the current position.</summary>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void WriteUTF16(string value);

  /// <summary>Writes a UTF8 encoded string at the current position.</summary>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void WriteUTF8(string value, bool allowUnpairedSurrogates);
}
