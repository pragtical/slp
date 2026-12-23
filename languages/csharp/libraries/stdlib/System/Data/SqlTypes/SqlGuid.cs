using System.Data.SqlTypes;

/// <summary>Represents a GUID to be stored in or retrieved from a database.</summary>
public struct SqlGuid {

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlGuid` structure.</summary>
  public static SqlGuid Null;

  /// <summary>Gets a Boolean value that indicates whether this `System.Data.SqlTypes.SqlGuid` structure is null.</summary>
  /// <returns>`true` if `null`. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the value of the `System.Data.SqlTypes.SqlGuid` structure. This property is read-only.</summary>
  /// <returns>A `System.Guid` structure.</returns>
  public Guid Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlGuid` structure using the supplied byte array parameter.</summary>
  /// <param name="value">A byte array.</param>
  public SqlGuid(byte[] value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlGuid` structure using the specified `System.Guid` parameter.</summary>
  /// <param name="g">A `System.Guid`.</param>
  public SqlGuid(Guid g);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlGuid` structure using the specified values.</summary>
  /// <param name="a">The first four bytes of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="b">The next two bytes of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="c">The next two bytes of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="d">The next byte of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="e">The next byte of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="f">The next byte of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="g">The next byte of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="h">The next byte of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="i">The next byte of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="j">The next byte of the `System.Data.SqlTypes.SqlGuid`.</param>
  /// <param name="k">The next byte of the `System.Data.SqlTypes.SqlGuid`.</param>
  public SqlGuid(int a, short b, short c, byte d, byte e, byte f, byte g, byte h, byte i, byte j, byte k);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlGuid` structure using the specified `System.String` parameter.</summary>
  /// <param name="s">A `System.String` object.</param>
  public SqlGuid(string s);

  /// <summary>Compares this `System.Data.SqlTypes.SqlGuid` structure to the supplied `System.Data.SqlTypes.SqlGuid` and returns an indication of their relative values. Compares more than the last 6 bytes, but treats the last 6 bytes as the most significant ones in comparisons.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlGuid` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return Value`` Condition```` Less than zero`` This instance is less than object.```` Zero`` This instance is the same as object.```` Greater than zero`` This instance is greater than object -or- object is a null reference (`Nothing`).```</returns>
  public int CompareTo(SqlGuid value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlGuid` structure to the supplied object and returns an indication of their relative values. Compares more than the last 6 bytes, but treats the last 6 bytes as the most significant ones in comparisons.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return Value`` Condition```` Less than zero`` This instance is less than object.```` Zero`` This instance is the same as object.```` Greater than zero`` This instance is greater than object -or- object is a null reference (`Nothing`)```</returns>
  public int CompareTo(object value);

  /// <summary>Performs a logical comparison of two `System.Data.SqlTypes.SqlGuid` structures to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, then the `SqlGuid` will be null.</returns>
  public static SqlBoolean Equals(SqlGuid x, SqlGuid y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlGuid other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlGuid.Value` property of the `System.Data.SqlTypes.SqlGuid` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if object is an instance of `System.Data.SqlTypes.SqlGuid` and the two are equal; otherwise `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code of this `System.Data.SqlTypes.SqlGuid` structure.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">A `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlGuid` to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlGuid` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlGuid x, SqlGuid y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlGuid` to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlGuid` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlGuid x, SqlGuid y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlGuid` to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlGuid` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlGuid x, SqlGuid y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlGuid` to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlGuid` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlGuid x, SqlGuid y);

  /// <summary>Performs a logical comparison on two `System.Data.SqlTypes.SqlGuid` structures to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlGuid` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlGuid` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlGuid x, SqlGuid y);

  /// <summary>Converts the specified `System.String` structure to `System.Data.SqlTypes.SqlGuid`.</summary>
  /// <param name="s">The `String` to be parsed.</param>
  /// <returns>A `System.Data.SqlTypes.SqlGuid` equivalent to the value that is contained in the specified `System.String`.</returns>
  public static SqlGuid Parse(string s);

  /// <summary>Converts this `System.Data.SqlTypes.SqlGuid` structure to a byte array.</summary>
  /// <returns>An array of bytes representing the `System.Data.SqlTypes.SqlGuid.Value` of this `System.Data.SqlTypes.SqlGuid` structure.</returns>
  public byte[] ToByteArray();

  /// <summary>Converts this `System.Data.SqlTypes.SqlGuid` structure to `System.Data.SqlTypes.SqlBinary`.</summary>
  /// <returns>A `SqlBinary` structure that contains the bytes in the `System.Data.SqlTypes.SqlGuid` structure.</returns>
  public SqlBinary ToSqlBinary();

  /// <summary>Converts this `System.Data.SqlTypes.SqlGuid` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlString` structure that contains the string representation of the `System.Data.SqlTypes.SqlGuid` structure.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts this `System.Data.SqlTypes.SqlGuid` structure to a `System.String`.</summary>
  /// <returns>A `System.String` that contains the string representation of the `System.Data.SqlTypes.SqlGuid` structure.</returns>
  public string ToString();
}
