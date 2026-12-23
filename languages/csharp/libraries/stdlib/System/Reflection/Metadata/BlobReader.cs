using System.Reflection.Metadata;

/// <summary>Use `BlobReader` from `System.Reflection.Metadata.BlobReader`.</summary>
public struct BlobReader {

  /// <summary>Gets a pointer to the byte at the current position of the reader.</summary>
  public byte* CurrentPointer { get; }

  /// <summary>Gets the total length of the underlying memory block.</summary>
  public int Length { get; }

  /// <summary>Gets or sets the offset from the start of the blob to the current position.</summary>
  /// <exception cref="T:System.BadImageFormatException">The offset is set outside the bounds of the underlying reader.</exception>
  public int Offset { get; set; }

  /// <summary>Gets the number of bytes remaining from current position to the end of the underlying memory block.</summary>
  public int RemainingBytes { get; }

  /// <summary>Gets a pointer to the byte at the start of the underlying memory block.</summary>
  public byte* StartPointer { get; }

  /// <summary>Creates a reader of the specified memory block.</summary>
  /// <param name="buffer">A pointer to the start of the memory block.</param>
  /// <param name="length">Length in bytes of the memory block.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null` and `length` is greater than zero.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is negative.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform is not little-endian.</exception>
  public BlobReader(byte* buffer, int length);

  /// <summary>Repositions the reader forward by the number of bytes required to satisfy the given alignment.</summary>
  public void Align(byte alignment);

  /// <summary>Searches for a specified byte in the blob following the current position.</summary>
  /// <param name="value">The byte value to find.</param>
  /// <returns>The index relative to the current position, or -1 if the byte is not found in the blob following the current position.</returns>
  public int IndexOf(byte value);

  /// <summary>Reads a Blob heap handle encoded as a compressed integer.</summary>
  public BlobHandle ReadBlobHandle();

  /// <summary>Call `ReadBoolean()` to obtain a `bool` value.</summary>
  public bool ReadBoolean();

  /// <summary>Call `ReadByte()` to obtain a `byte` value.</summary>
  public byte ReadByte();

  /// <summary>Reads bytes starting at the current position.</summary>
  /// <param name="byteCount">The number of bytes to read.</param>
  /// <exception cref="T:System.BadImageFormatException">`byteCount` bytes not available.</exception>
  /// <returns>The byte array.</returns>
  public byte[] ReadBytes(int byteCount);

  /// <summary>Reads bytes starting at the current position and writes them to the specified buffer starting at the specified offset.</summary>
  /// <param name="byteCount">The number of bytes to read.</param>
  /// <param name="buffer">The destination buffer the bytes read will be written to.</param>
  /// <param name="bufferOffset">The offset in the destination buffer where the bytes read will be written.</param>
  /// <exception cref="T:System.BadImageFormatException">`byteCount` bytes not available.</exception>
  public void ReadBytes(int byteCount, byte[] buffer, int bufferOffset);

  /// <summary>Call `ReadChar()` to obtain a `char` value.</summary>
  public char ReadChar();

  /// <summary>Reads an unsigned compressed integer value. See Metadata Specification section II.23.2: Blobs and signatures.</summary>
  /// <exception cref="T:System.BadImageFormatException">The data at the current position was not a valid compressed integer.</exception>
  /// <returns>The value of the compressed integer that was read.</returns>
  public int ReadCompressedInteger();

  /// <summary>Reads a signed compressed integer value. See Metadata Specification section II.23.2: Blobs and signatures.</summary>
  /// <exception cref="T:System.BadImageFormatException">The data at the current position was not a valid compressed integer.</exception>
  /// <returns>The value of the compressed integer that was read.</returns>
  public int ReadCompressedSignedInteger();

  /// <summary>Reads a constant value (see ECMA-335 Partition II section 22.9) from the current position.</summary>
  /// <exception cref="T:System.BadImageFormatException">Error while reading from the blob.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`typeCode` is not a valid `System.Reflection.Metadata.ConstantTypeCode`.</exception>
  /// <returns>A boxed constant value. To avoid allocating the object use Read* methods directly.</returns>
  public object ReadConstant(ConstantTypeCode typeCode);

  /// <summary>Call `ReadDateTime()` to obtain a `DateTime` value.</summary>
  public DateTime ReadDateTime();

  /// <summary>Reads a `System.Decimal` number.</summary>
  /// <exception cref="T:System.BadImageFormatException">The data at the current position was not a valid `System.Decimal` number.</exception>
  public decimal ReadDecimal();

  /// <summary>Call `ReadDouble()` to obtain a `double` value.</summary>
  public double ReadDouble();

  /// <summary>Call `ReadGuid()` to obtain a `Guid` value.</summary>
  public Guid ReadGuid();

  /// <summary>Call `ReadInt16()` to obtain a `short` value.</summary>
  public short ReadInt16();

  /// <summary>Call `ReadInt32()` to obtain a `int` value.</summary>
  public int ReadInt32();

  /// <summary>Call `ReadInt64()` to obtain a `long` value.</summary>
  public long ReadInt64();

  /// <summary>Call `ReadSByte()` to obtain a `sbyte` value.</summary>
  public sbyte ReadSByte();

  /// <summary>Reads a type code encoded in a serialized custom attribute value.</summary>
  /// <returns>`System.Reflection.Metadata.SerializationTypeCode.Invalid` if the encoding is invalid.</returns>
  public SerializationTypeCode ReadSerializationTypeCode();

  /// <summary>Reads a string encoded as a compressed integer containing its length followed by its contents in UTF8. Null strings are encoded as a single 0xFF byte.</summary>
  /// <exception cref="T:System.BadImageFormatException">The encoding is invalid.</exception>
  /// <returns>A string value, or `null`.</returns>
  public string ReadSerializedString();

  /// <summary>Call `ReadSignatureHeader()` to obtain a `SignatureHeader` value.</summary>
  public SignatureHeader ReadSignatureHeader();

  /// <summary>Reads a type code encoded in a signature.</summary>
  /// <returns>The type code encoded in the serialized custom attribute value if the encoding is valid, or `System.Reflection.Metadata.SignatureTypeCode.Invalid` if the encoding is invalid.</returns>
  public SignatureTypeCode ReadSignatureTypeCode();

  /// <summary>Call `ReadSingle()` to obtain a `float` value.</summary>
  public float ReadSingle();

  /// <summary>Reads a type handle encoded in a signature as TypeDefOrRefOrSpecEncoded (see ECMA-335 II.23.2.8).</summary>
  /// <returns>The handle when the encoding is valid. Otherwise, a handle where the `System.Reflection.Metadata.EntityHandle.IsNil` property is `true`.</returns>
  public EntityHandle ReadTypeHandle();

  /// <summary>Call `ReadUInt16()` to obtain a `ushort` value.</summary>
  public ushort ReadUInt16();

  /// <summary>Call `ReadUInt32()` to obtain a `uint` value.</summary>
  public uint ReadUInt32();

  /// <summary>Call `ReadUInt64()` to obtain a `ulong` value.</summary>
  public ulong ReadUInt64();

  /// <summary>Reads a UTF16 (little-endian) encoded string starting at the current position.</summary>
  /// <param name="byteCount">The number of bytes to read.</param>
  /// <exception cref="T:System.BadImageFormatException">`byteCount` bytes not available.</exception>
  /// <returns>The string.</returns>
  public string ReadUTF16(int byteCount);

  /// <summary>Reads a UTF8 encoded string starting at the current position.</summary>
  /// <param name="byteCount">The number of bytes to read.</param>
  /// <exception cref="T:System.BadImageFormatException">`byteCount` bytes not available.</exception>
  /// <returns>The string.</returns>
  public string ReadUTF8(int byteCount);

  /// <summary>Repositions the reader to the start of the underlying memory block.</summary>
  public void Reset();

  /// <summary>Reads an unsigned compressed integer value. See Metadata Specification section II.23.2: Blobs and signatures.</summary>
  /// <param name="value">The value of the compressed integer that was read.</param>
  /// <returns>`true` if the value was read successfully. `false` if the data at the current position was not a valid compressed integer.</returns>
  public bool TryReadCompressedInteger(out int value);

  /// <summary>Reads a signed compressed integer value. See Metadata Specification section II.23.2: Blobs and signatures.</summary>
  /// <param name="value">The value of the compressed integer that was read.</param>
  /// <returns>`true` if the value was read successfully. `false` if the data at the current position was not a valid compressed integer.</returns>
  public bool TryReadCompressedSignedInteger(out int value);
}
