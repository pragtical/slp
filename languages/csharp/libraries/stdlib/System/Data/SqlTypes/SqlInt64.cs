using System.Data.SqlTypes;

/// <summary>Represents a 64-bit signed integer to be stored in or retrieved from a database.</summary>
public struct SqlInt64 {

  /// <summary>A constant representing the largest possible value for a `System.Data.SqlTypes.SqlInt64` structure.</summary>
  public static SqlInt64 MaxValue;

  /// <summary>A constant representing the smallest possible value for a `System.Data.SqlTypes.SqlInt64` structure.</summary>
  public static SqlInt64 MinValue;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlInt64` structure.</summary>
  public static SqlInt64 Null;

  /// <summary>Represents a zero value that can be assigned to the `System.Data.SqlTypes.SqlInt64.Value` property of an instance of the `System.Data.SqlTypes.SqlInt64` structure.</summary>
  public static SqlInt64 Zero;

  /// <summary>Gets a Boolean value that indicates whether this `System.Data.SqlTypes.SqlInt64` structure is null.</summary>
  /// <returns>`true` if null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the value of this `System.Data.SqlTypes.SqlInt64` structure. This property is read-only.</summary>
  /// <returns>A long integer representing the value of this `System.Data.SqlTypes.SqlInt64` structure.</returns>
  public long Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlInt64` structure using the supplied long integer.</summary>
  /// <param name="value">A long integer.</param>
  public SqlInt64(long value);

  /// <summary>Computes the sum of the two `System.Data.SqlTypes.SqlInt64` parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` structure whose `System.Data.SqlTypes.SqlInt64.Value` is equal to the sum of the two `System.Data.SqlTypes.SqlInt64` parameters.</returns>
  public static SqlInt64 Add(SqlInt64 x, SqlInt64 y);

  /// <summary>Computes the bitwise AND of its `System.Data.SqlTypes.SqlInt64` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt64` structure that contains the results of the bitwise AND operation.</returns>
  public static SqlInt64 BitwiseAnd(SqlInt64 x, SqlInt64 y);

  /// <summary>Computes the bitwise OR of its two `System.Data.SqlTypes.SqlInt64` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt64` structure that contains the results of the bitwise OR operation.</returns>
  public static SqlInt64 BitwiseOr(SqlInt64 x, SqlInt64 y);

  /// <summary>Compares this `System.Data.SqlTypes.SqlInt64` instance to the supplied `System.Data.SqlTypes.SqlInt64` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlInt64` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic).```</returns>
  public int CompareTo(SqlInt64 value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlInt64` instance to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic).```</returns>
  public int CompareTo(object value);

  /// <summary>Divides the first `System.Data.SqlTypes.SqlInt64` parameter by the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` structure whose `System.Data.SqlTypes.SqlInt64.Value` property contains the results of the division operation.</returns>
  public static SqlInt64 Divide(SqlInt64 x, SqlInt64 y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlInt64` parameters to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, then the `SqlInt64` will be null.</returns>
  public static SqlBoolean Equals(SqlInt64 x, SqlInt64 y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlInt64 other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlInt64.Value` property of the `System.Data.SqlTypes.SqlInt64` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if object is an instance of `System.Data.SqlTypes.SqlInt64` and the two are equal; otherwise `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">An `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlInt64` parameters to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt64` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlInt64 x, SqlInt64 y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlInt64` parameters to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt64` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlInt64 x, SqlInt64 y);

  /// <summary>Performs a logical comparison on the two `System.Data.SqlTypes.SqlInt64` parameters to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt64` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlInt64 x, SqlInt64 y);

  /// <summary>Performs a logical comparison on the two `System.Data.SqlTypes.SqlInt64` parameters to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt64` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlInt64 x, SqlInt64 y);

  /// <summary>Computes the remainder after dividing the first `System.Data.SqlTypes.SqlInt64` parameter by the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` structure whose `System.Data.SqlTypes.SqlInt64.Value` property contains the remainder.</returns>
  public static SqlInt64 Mod(SqlInt64 x, SqlInt64 y);

  /// <summary>Divides two `System.Data.SqlTypes.SqlInt64` values and returns the remainder.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` value.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` value.</param>
  /// <returns>The remainder left after division is performed on `x` and `y`.</returns>
  public static SqlInt64 Modulus(SqlInt64 x, SqlInt64 y);

  /// <summary>Computes the product of the two `System.Data.SqlTypes.SqlInt64` parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` structure whose `System.Data.SqlTypes.SqlInt64.Value` is equal to the product of the two `System.Data.SqlTypes.SqlInt64` parameters.</returns>
  public static SqlInt64 Multiply(SqlInt64 x, SqlInt64 y);

  /// <summary>Performs a logical comparison on the two SqlInt64 parameters to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlInt64` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlInt64 x, SqlInt64 y);

  /// <summary>Performs a bitwise one's complement operation on its `System.Data.SqlTypes.SqlInt64` operand.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` structure whose `System.Data.SqlTypes.SqlInt64.Value` is equal to the ones complement of the `System.Data.SqlTypes.SqlInt64` parameter.</returns>
  public static SqlInt64 OnesComplement(SqlInt64 x);

  /// <summary>Converts the `System.String` representation of a number to its 64-bit signed integer equivalent.</summary>
  /// <param name="s">The `System.String` to be parsed.</param>
  /// <returns>A 64-bit signed integer equivalent to the value that is contained in the specified `System.String`.</returns>
  public static SqlInt64 Parse(string s);

  /// <summary>Subtracts the second `System.Data.SqlTypes.SqlInt64` parameter from the first.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` structure whose `System.Data.SqlTypes.SqlInt64.Value` property equals the results of the subtraction operation.</returns>
  public static SqlInt64 Subtract(SqlInt64 x, SqlInt64 y);

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt64` structure to `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlInt64.Value` is non-zero; `false` if zero; otherwise Null.</returns>
  public SqlBoolean ToSqlBoolean();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt64` structure to `System.Data.SqlTypes.SqlByte`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlByte` structure whose `Value` equals the `Value` of this `System.Data.SqlTypes.SqlInt64` structure.</returns>
  public SqlByte ToSqlByte();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt64` structure to `System.Data.SqlTypes.SqlDecimal`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` equal to the value of this `System.Data.SqlTypes.SqlInt64`.</returns>
  public SqlDecimal ToSqlDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt64` structure to `System.Data.SqlTypes.SqlDouble`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDouble` equal to the value of this `System.Data.SqlTypes.SqlInt64`.</returns>
  public SqlDouble ToSqlDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt64` structure to `System.Data.SqlTypes.SqlInt16`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt16` equal to the value of this `System.Data.SqlTypes.SqlInt64`.</returns>
  public SqlInt16 ToSqlInt16();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt64` structure to `System.Data.SqlTypes.SqlInt32`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` equal to the value of this `System.Data.SqlTypes.SqlInt64`.</returns>
  public SqlInt32 ToSqlInt32();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt64` structure to `System.Data.SqlTypes.SqlMoney`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` equal to the value of this `System.Data.SqlTypes.SqlInt64`.</returns>
  public SqlMoney ToSqlMoney();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt64` structure to `System.Data.SqlTypes.SqlSingle`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlSingle` equal to the value of this `System.Data.SqlTypes.SqlInt64`.</returns>
  public SqlSingle ToSqlSingle();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt64` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlString` representing the value of this `System.Data.SqlTypes.SqlInt64`.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts this instance of `System.Data.SqlTypes.SqlInt64` to `System.String`.</summary>
  /// <returns>A `System.String` representing the value of this `System.Data.SqlTypes.SqlInt64`.</returns>
  public string ToString();

  /// <summary>Performs a bitwise exclusive-OR operation on the supplied parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt64` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt64` structure that contains the results of the bitwise XOR operation.</returns>
  public static SqlInt64 Xor(SqlInt64 x, SqlInt64 y);
}
