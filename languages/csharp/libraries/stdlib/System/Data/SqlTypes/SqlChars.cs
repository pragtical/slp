using System.Data.SqlTypes;

/// <summary>`System.Data.SqlTypes.SqlChars` is a mutable reference type that wraps a `System.Char` array or a `System.Data.SqlTypes.SqlString` instance.</summary>
public class SqlChars {

  /// <summary>Returns a reference to the internal buffer.</summary>
  /// <returns>A reference to the internal buffer. For `System.Data.SqlTypes.SqlChars` instances created on top of unmanaged pointers, it returns a managed copy of the internal buffer.</returns>
  public char[] Buffer { get; }

  /// <summary>Gets a Boolean value that indicates whether this `System.Data.SqlTypes.SqlChars` is null.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlChars` is null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets or sets the `System.Data.SqlTypes.SqlChars` instance at the specified index.</summary>
  /// <param name="offset">An `System.Int64` value.</param>
  /// <returns>A `System.Char` value.</returns>
  public char Item { get; set; }

  /// <summary>Gets the length of the value that is contained in the `System.Data.SqlTypes.SqlChars` instance.</summary>
  /// <returns>A `System.Int64` value that indicates the length in characters of the value that is contained in the `System.Data.SqlTypes.SqlChars` instance. Returns -1 if no buffer is available to the instance, or if the value is null. Returns a `System.IO.Stream.Length` for a stream-wrapped instance.</returns>
  public long Length { get; }

  /// <summary>Gets the maximum length in two-byte characters of the value the internal buffer can hold.</summary>
  /// <returns>An `System.Int64` value representing the maximum length in two-byte characters of the value of the internal buffer. Returns -1 for a stream-wrapped `System.Data.SqlTypes.SqlChars`.</returns>
  public long MaxLength { get; }

  /// <summary>Returns a null instance of this `System.Data.SqlTypes.SqlChars`.</summary>
  /// <returns>An instance whose `System.Data.SqlTypes.SqlChars.IsNull` property returns `true`. For more information, see Handling Null Values.</returns>
  public static SqlChars Null { get; }

  /// <summary>Returns information about the storage state of this `System.Data.SqlTypes.SqlChars` instance.</summary>
  /// <returns>A `System.Data.SqlTypes.StorageState` enumeration.</returns>
  public StorageState Storage { get; }

  /// <summary>Returns a managed copy of the value held by this `System.Data.SqlTypes.SqlChars`.</summary>
  /// <returns>The value of this `System.Data.SqlTypes.SqlChars` as an array of characters.</returns>
  public char[] Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlChars` class.</summary>
  public SqlChars();

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlChars` class based on the specified character array.</summary>
  /// <param name="buffer">A `System.Char` array.</param>
  public SqlChars(char[] buffer);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlChars` class based on the specified `System.Data.SqlTypes.SqlString` value.</summary>
  /// <param name="value">A `System.Data.SqlTypes.SqlString`.</param>
  public SqlChars(SqlString value);

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">A `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Copies characters from this `System.Data.SqlTypes.SqlChars` instance to the passed-in buffer and returns the number of copied characters.</summary>
  /// <param name="offset">An `System.Int64``long` value offset into the value that is contained in the `System.Data.SqlTypes.SqlChars` instance.</param>
  /// <param name="buffer">The character array buffer to copy into.</param>
  /// <param name="offsetInBuffer">An `System.Int32` integer offset into the buffer to start copying into.</param>
  /// <param name="count">An `System.Int32` integer value representing the number of characters to copy.</param>
  /// <returns>An `System.Int64``long` value representing the number of copied bytes.</returns>
  public long Read(long offset, char[] buffer, int offsetInBuffer, int count);

  /// <summary>Sets the length of this `System.Data.SqlTypes.SqlChars` instance.</summary>
  /// <param name="value">The `System.Int64``long` value representing the length.</param>
  public void SetLength(long value);

  /// <summary>Sets this `System.Data.SqlTypes.SqlChars` instance to null.</summary>
  public void SetNull();

  /// <summary>Converts this `System.Data.SqlTypes.SqlChars` instance to its equivalent `System.Data.SqlTypes.SqlString` representation.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlString` representation of this type.</returns>
  public SqlString ToSqlString();

  /// <summary>Copies characters from the passed-in buffer to this `System.Data.SqlTypes.SqlChars` instance.</summary>
  /// <param name="offset">A `long` value offset into the value that is contained in the `System.Data.SqlTypes.SqlChars` instance.</param>
  /// <param name="buffer">The character array buffer to copy into.</param>
  /// <param name="offsetInBuffer">An `System.Int32` integer offset into the buffer to start copying into.</param>
  /// <param name="count">An `System.Int32` integer representing the number of characters to copy.</param>
  public void Write(long offset, char[] buffer, int offsetInBuffer, int count);
}
