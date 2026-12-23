using System.Data.SqlTypes;

/// <summary>Represents a variable-length stream of binary data to be stored in or retrieved from a database.</summary>
public struct SqlBinary {

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlBinary` structure.</summary>
  public static SqlBinary Null;

  /// <summary>Indicates whether this `System.Data.SqlTypes.SqlBinary` structure is null. This property is read-only.</summary>
  /// <returns>`true` if `null`; otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the single byte from the `System.Data.SqlTypes.SqlBinary.Value` property located at the position indicated by the integer parameter, `index`. If `index` indicates a position beyond the end of the byte array, a `System.Data.SqlTypes.SqlNullValueException` will be raised. This property is read-only.</summary>
  /// <param name="index">The position of the byte to be retrieved.</param>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The property is read when the `System.Data.SqlTypes.SqlBinary.Value` property contains `System.Data.SqlTypes.SqlBinary.Null` -or- The `index` parameter indicates a position beyond the length of the byte array as indicated by the `System.Data.SqlTypes.SqlBinary.Length` property.</exception>
  /// <returns>The byte located at the position indicated by the integer parameter.</returns>
  public byte Item { get; }

  /// <summary>Gets the length in bytes of the `System.Data.SqlTypes.SqlBinary.Value` property. This property is read-only.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The `System.Data.SqlTypes.SqlBinary.Length` property is read when the `System.Data.SqlTypes.SqlBinary.Value` property contains `System.Data.SqlTypes.SqlBinary.Null`.</exception>
  /// <returns>The length of the binary data in the `System.Data.SqlTypes.SqlBinary.Value` property.</returns>
  public int Length { get; }

  /// <summary>Gets the value of the `System.Data.SqlTypes.SqlBinary` structure. This property is read-only.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The `System.Data.SqlTypes.SqlBinary.Value` property is read when the property contains `System.Data.SqlTypes.SqlBinary.Null`.</exception>
  /// <returns>The value of the `System.Data.SqlTypes.SqlBinary` structure.</returns>
  public byte[] Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlBinary` structure, setting the `System.Data.SqlTypes.SqlBinary.Value` property to the contents of the supplied byte array.</summary>
  /// <param name="value">The byte array to be stored or retrieved.</param>
  public SqlBinary(byte[] value);

  /// <summary>Concatenates two specified `System.Data.SqlTypes.SqlBinary` values to create a new `System.Data.SqlTypes.SqlBinary` structure.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBinary`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBinary`.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBinary` that is the concatenated value of x and y.</returns>
  public static SqlBinary Add(SqlBinary x, SqlBinary y);

  /// <summary>Compares this `System.Data.SqlTypes.SqlBinary` object to the supplied `System.Data.SqlTypes.SqlBinary` object and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlBinary` object to be compared to this `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>A signed number that indicates the relative values of this `System.Data.SqlTypes.SqlBinary` structure and the object. ``` Return value`` Condition```` Less than zero`` The value of this `System.Data.SqlTypes.SqlBinary` object is less than the object.```` Zero`` This `System.Data.SqlTypes.SqlBinary` object is the same as object.```` Greater than zero`` This `System.Data.SqlTypes.SqlBinary` object is greater than object, or the object is a null reference.```</returns>
  public int CompareTo(SqlBinary value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlBinary` object to the supplied object and returns an indication of their relative values.</summary>
  /// <param name="value">The object to be compared to this `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>A signed number that indicates the relative values of this `System.Data.SqlTypes.SqlBinary` structure and the object. ``` Return value`` Condition```` Less than zero`` The value of this `System.Data.SqlTypes.SqlBinary` object is less than the object.```` Zero`` This `System.Data.SqlTypes.SqlBinary` object is the same as object.```` Greater than zero`` This `System.Data.SqlTypes.SqlBinary` object is greater than object, or the object is a null reference.```</returns>
  public int CompareTo(object value);

  /// <summary>Concatenates two `System.Data.SqlTypes.SqlBinary` structures to create a new `System.Data.SqlTypes.SqlBinary` structure.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>The concatenated values of the `x` and `y` parameters.</returns>
  public static SqlBinary Concat(SqlBinary x, SqlBinary y);

  /// <summary>Compares two `System.Data.SqlTypes.SqlBinary` structures to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, then the `SqlBinary` will be null.</returns>
  public static SqlBoolean Equals(SqlBinary x, SqlBinary y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlBinary other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlBinary.Value` property of the `System.Data.SqlTypes.SqlBinary` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if object is an instance of `System.Data.SqlTypes.SqlBinary` and the two are equal; otherwise `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for this `System.Data.SqlTypes.SqlBinary` structure.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">An `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Compares two `System.Data.SqlTypes.SqlBinary` structures to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlBinary` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlBinary x, SqlBinary y);

  /// <summary>Compares two `System.Data.SqlTypes.SqlBinary` structures to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlBinary` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlBinary x, SqlBinary y);

  /// <summary>Compares two `System.Data.SqlTypes.SqlBinary` structures to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlBinary` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlBinary x, SqlBinary y);

  /// <summary>Compares two `System.Data.SqlTypes.SqlBinary` structures to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlBinary` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlBinary x, SqlBinary y);

  /// <summary>Compares two `System.Data.SqlTypes.SqlBinary` structures to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlBinary` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlBinary x, SqlBinary y);

  /// <summary>Converts this instance of `System.Data.SqlTypes.SqlBinary` to `System.Data.SqlTypes.SqlGuid`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlGuid` structure.</returns>
  public SqlGuid ToSqlGuid();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBinary` object to a string.</summary>
  /// <returns>A string that contains the `System.Data.SqlTypes.SqlBinary.Value` of the `System.Data.SqlTypes.SqlBinary`. If the `System.Data.SqlTypes.SqlBinary.Value` is null the string will contain "null".</returns>
  public string ToString();

  /// <summary>Converts an array of bytes into a `System.Data.SqlTypes.SqlBinary` structure.</summary>
  /// <param name="bytes">The array of bytes to be used to create the `System.Data.SqlTypes.SqlBinary` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBinary` structure created from an array of bytes.</returns>
  public static SqlBinary WrapBytes(byte[] bytes);
}
