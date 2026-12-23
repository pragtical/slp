using System.Data.SqlTypes;

/// <summary>Represents a mutable reference type that wraps either a `System.Data.SqlTypes.SqlBytes.Buffer` or a `System.Data.SqlTypes.SqlBytes.Stream`.</summary>
public class SqlBytes {

  /// <summary>Returns a reference to the internal buffer.</summary>
  /// <returns>A reference to the internal buffer. For `System.Data.SqlTypes.SqlBytes` instances created on top of unmanaged pointers, it returns a managed copy of the internal buffer.</returns>
  public byte[] Buffer { get; }

  /// <summary>Gets a Boolean value that indicates whether this `System.Data.SqlTypes.SqlBytes` is null.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlBytes` is null, `false` otherwise.</returns>
  public bool IsNull { get; }

  /// <summary>Gets or sets the `System.Data.SqlTypes.SqlBytes` instance at the specified index.</summary>
  /// <param name="offset">A `System.Int64` value.</param>
  /// <returns>A `System.Byte` value.</returns>
  public byte Item { get; set; }

  /// <summary>Gets the length of the value that is contained in the `System.Data.SqlTypes.SqlBytes` instance.</summary>
  /// <returns>A `System.Int64` value representing the length of the value that is contained in the `System.Data.SqlTypes.SqlBytes` instance. Returns -1 if no buffer is available to the instance or if the value is null. Returns a `System.IO.Stream.Length` for a stream-wrapped instance.</returns>
  public long Length { get; }

  /// <summary>Gets the maximum length of the value of the internal buffer of this `System.Data.SqlTypes.SqlBytes`.</summary>
  /// <returns>A long representing the maximum length of the value of the internal buffer. Returns -1 for a stream-wrapped `System.Data.SqlTypes.SqlBytes`.</returns>
  public long MaxLength { get; }

  /// <summary>Gets a null instance of this `System.Data.SqlTypes.SqlBytes`.</summary>
  /// <returns>An instance whose `System.Data.SqlTypes.SqlBytes.IsNull` property returns `true`.</returns>
  public static SqlBytes Null { get; }

  /// <summary>Returns information about the storage state of this `System.Data.SqlTypes.SqlBytes` instance.</summary>
  /// <returns>A `System.Data.SqlTypes.StorageState` enumeration.</returns>
  public StorageState Storage { get; }

  /// <summary>Gets or sets the data of this `System.Data.SqlTypes.SqlBytes` as a stream.</summary>
  /// <returns>The stream that contains the SqlBytes data.</returns>
  public Stream Stream { get; set; }

  /// <summary>Returns a managed copy of the value held by this `System.Data.SqlTypes.SqlBytes`.</summary>
  /// <returns>The value of this `System.Data.SqlTypes.SqlBytes` as an array of bytes.</returns>
  public byte[] Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlBytes` class.</summary>
  public SqlBytes();

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlBytes` class based on the specified byte array.</summary>
  /// <param name="buffer">The array of unsigned bytes.</param>
  public SqlBytes(byte[] buffer);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlBytes` class based on the specified `System.Data.SqlTypes.SqlBinary` value.</summary>
  /// <param name="value">A `System.Data.SqlTypes.SqlBinary` value.</param>
  public SqlBytes(SqlBinary value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlBytes` class based on the specified `System.IO.Stream` value.</summary>
  /// <param name="s">A `System.IO.Stream`.</param>
  public SqlBytes(Stream s);

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">A `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` that indicates the XSD of the specified `XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Copies bytes from this `System.Data.SqlTypes.SqlBytes` instance to the passed-in buffer and returns the number of copied bytes.</summary>
  /// <param name="offset">An `System.Int64` long value offset into the value that is contained in the `System.Data.SqlTypes.SqlBytes` instance.</param>
  /// <param name="buffer">The byte array buffer to copy into.</param>
  /// <param name="offsetInBuffer">An `System.Int32` integer offset into the buffer to start copying into.</param>
  /// <param name="count">An `System.Int32` integer representing the number of bytes to copy.</param>
  /// <returns>An `System.Int64` long value representing the number of copied bytes.</returns>
  public long Read(long offset, byte[] buffer, int offsetInBuffer, int count);

  /// <summary>Sets the length of this `System.Data.SqlTypes.SqlBytes` instance.</summary>
  /// <param name="value">The `System.Int64` long value representing the length.</param>
  public void SetLength(long value);

  /// <summary>Sets this `System.Data.SqlTypes.SqlBytes` instance to null.</summary>
  public void SetNull();

  /// <summary>Constructs and returns a `System.Data.SqlTypes.SqlBinary` from this `System.Data.SqlTypes.SqlBytes` instance.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlBinary` from this instance.</returns>
  public SqlBinary ToSqlBinary();

  /// <summary>Copies bytes from the passed-in buffer to this `System.Data.SqlTypes.SqlBytes` instance.</summary>
  /// <param name="offset">An `System.Int64` long value offset into the value that is contained in the `System.Data.SqlTypes.SqlBytes` instance.</param>
  /// <param name="buffer">The byte array buffer to copy into.</param>
  /// <param name="offsetInBuffer">An `System.Int32` integer offset into the buffer to start copying into.</param>
  /// <param name="count">An `System.Int32` integer representing the number of bytes to copy.</param>
  public void Write(long offset, byte[] buffer, int offsetInBuffer, int count);
}
