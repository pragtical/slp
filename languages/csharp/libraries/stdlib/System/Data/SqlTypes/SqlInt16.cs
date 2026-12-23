using System.Data.SqlTypes;

/// <summary>Represents a 16-bit signed integer to be stored in or retrieved from a database.</summary>
public struct SqlInt16 {

  /// <summary>A constant representing the largest possible value of a `System.Data.SqlTypes.SqlInt16`.</summary>
  public static SqlInt16 MaxValue;

  /// <summary>A constant representing the smallest possible value of a `System.Data.SqlTypes.SqlInt16`.</summary>
  public static SqlInt16 MinValue;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlInt16` structure.</summary>
  public static SqlInt16 Null;

  /// <summary>Represents a zero value that can be assigned to the `System.Data.SqlTypes.SqlInt16.Value` property of an instance of the `System.Data.SqlTypes.SqlInt16` structure.</summary>
  public static SqlInt16 Zero;

  /// <summary>Indicates whether this `System.Data.SqlTypes.SqlInt16` structure is null.</summary>
  /// <returns>`true` if null. Otherwise, `false`. For more information, see Handling Null Values.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the value of this instance of `System.Data.SqlTypes.SqlInt16` structure. This property is read-only.</summary>
  /// <returns>A short integer representing the value of this `System.Data.SqlTypes.SqlInt16` structure.</returns>
  public short Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlInt16` structure using the supplied short integer parameter.</summary>
  /// <param name="value">A short integer.</param>
  public SqlInt16(short value);

  /// <summary>Computes the sum of the two `System.Data.SqlTypes.SqlInt16` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` structure whose `System.Data.SqlTypes.SqlInt16.Value` property contains the sum of the two `System.Data.SqlTypes.SqlInt16` operands.</returns>
  public static SqlInt16 Add(SqlInt16 x, SqlInt16 y);

  /// <summary>Computes the bitwise AND of its `System.Data.SqlTypes.SqlInt16` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` structure whose `System.Data.SqlTypes.SqlInt16.Value` property contains the results of the bitwise AND.</returns>
  public static SqlInt16 BitwiseAnd(SqlInt16 x, SqlInt16 y);

  /// <summary>Computes the bitwise OR of its two `System.Data.SqlTypes.SqlInt16` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` structure whose `System.Data.SqlTypes.SqlInt16.Value` property contains the results of the bitwise OR.</returns>
  public static SqlInt16 BitwiseOr(SqlInt16 x, SqlInt16 y);

  /// <summary>Compares this `System.Data.SqlTypes.SqlInt16` instance to the supplied `System.Data.SqlTypes.SqlInt16` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlInt16` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object, or the object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(SqlInt16 value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlInt16` instance to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(object value);

  /// <summary>Divides the first `System.Data.SqlTypes.SqlInt16` operand by the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` whose `System.Data.SqlTypes.SqlInt16.Value` property contains the results of the division.</returns>
  public static SqlInt16 Divide(SqlInt16 x, SqlInt16 y);

  /// <summary>Performs a logical comparison of two `System.Data.SqlTypes.SqlInt16` structures to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, then the `SqlInt16` will be null.</returns>
  public static SqlBoolean Equals(SqlInt16 x, SqlInt16 y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlInt16 other);

  /// <summary>Compares the specified object to the `System.Data.SqlTypes.SqlInt16.Value` property of the `System.Data.SqlTypes.SqlInt16` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if object is an instance of `System.Data.SqlTypes.SqlInt16` and the two are equal; otherwise `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">An `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `System.String` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlInt16` to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt16` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlInt16 x, SqlInt16 y);

  /// <summary>Compares two `System.Data.SqlTypes.SqlInt16` structures to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt16` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlInt16 x, SqlInt16 y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlInt16` to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt16` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlInt16 x, SqlInt16 y);

  /// <summary>Compares two `System.Data.SqlTypes.SqlInt16` structures to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt16` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlInt16 x, SqlInt16 y);

  /// <summary>Computes the remainder after dividing its first `System.Data.SqlTypes.SqlInt16` operand by its second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` structure whose `System.Data.SqlTypes.SqlInt16.Value` contains the remainder.</returns>
  public static SqlInt16 Mod(SqlInt16 x, SqlInt16 y);

  /// <summary>Divides two `System.Data.SqlTypes.SqlInt16` values and returns the remainder.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` value.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` value.</param>
  /// <returns>The remainder left after division is performed on `x` and `y`.</returns>
  public static SqlInt16 Modulus(SqlInt16 x, SqlInt16 y);

  /// <summary>Computes the product of the two `System.Data.SqlTypes.SqlInt16` parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` structure whose `System.Data.SqlTypes.SqlInt16.Value` contains the product of the two parameters.</returns>
  public static SqlInt16 Multiply(SqlInt16 x, SqlInt16 y);

  /// <summary>Performs a logical comparison of two `System.Data.SqlTypes.SqlInt16` structures to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlInt16` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlInt16 x, SqlInt16 y);

  /// <summary>The ~ operator performs a bitwise one's complement operation on its `System.Data.SqlTypes.SqlByte` operand.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` structure whose `System.Data.SqlTypes.SqlInt16.Value` property contains the complement of the specified `System.Data.SqlTypes.SqlInt16` structure.</returns>
  public static SqlInt16 OnesComplement(SqlInt16 x);

  /// <summary>Converts the `System.String` representation of a number to its 16-bit signed integer equivalent.</summary>
  /// <param name="s">The `String` to be parsed.</param>
  /// <returns>A 16-bit signed integer equivalent to the value that is contained in the specified `System.String`.</returns>
  public static SqlInt16 Parse(string s);

  /// <summary>Subtracts the second `System.Data.SqlTypes.SqlInt16` parameter from the first.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` structure whose `System.Data.SqlTypes.SqlInt16.Value` property contains the results of the subtraction.</returns>
  public static SqlInt16 Subtract(SqlInt16 x, SqlInt16 y);

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt16` structure to `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlInt16.Value` is non-zero; `false` if zero; otherwise Null.</returns>
  public SqlBoolean ToSqlBoolean();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt16` structure to `System.Data.SqlTypes.SqlByte`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlByte` structure whose `System.Data.SqlTypes.SqlInt16.Value` equals the `System.Data.SqlTypes.SqlInt16.Value` of this `System.Data.SqlTypes.SqlInt16` structure. If the value of the `System.Data.SqlTypes.SqlInt16` is less than 0 or greater than 255, an `System.OverflowException` occurs.</returns>
  public SqlByte ToSqlByte();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt16` structure to `System.Data.SqlTypes.SqlDecimal`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` structure whose `Value` equals the value of this `System.Data.SqlTypes.SqlInt16` structure.</returns>
  public SqlDecimal ToSqlDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt16` structure to `System.Data.SqlTypes.SqlDouble`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDouble` structure whose `Value` equals the value of this `System.Data.SqlTypes.SqlInt16` structure.</returns>
  public SqlDouble ToSqlDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt16` structure to `System.Data.SqlTypes.SqlInt32`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt32` structure whose `Value` equals the value of this `System.Data.SqlTypes.SqlInt16` structure.</returns>
  public SqlInt32 ToSqlInt32();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt16` structure to `System.Data.SqlTypes.SqlInt64`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` structure whose `Value` equals the value of this `System.Data.SqlTypes.SqlInt16` structure.</returns>
  public SqlInt64 ToSqlInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt16` structure to `System.Data.SqlTypes.SqlMoney`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` structure whose `Value` equals the value of this `System.Data.SqlTypes.SqlInt16` structure.</returns>
  public SqlMoney ToSqlMoney();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt16` structure to `System.Data.SqlTypes.SqlSingle`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlSingle` structure whose `Value` equals the value of this `System.Data.SqlTypes.SqlInt16` structure.</returns>
  public SqlSingle ToSqlSingle();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt16` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlString` representing the `System.Data.SqlTypes.SqlInt16.Value` of this instance of `System.Data.SqlTypes.SqlInt16`.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts a `System.Data.SqlTypes.SqlInt16` structure to `System.String`.</summary>
  /// <returns>A `System.String` object representing the `System.Data.SqlTypes.SqlInt16.Value` of this instance of `System.Data.SqlTypes.SqlInt16`.</returns>
  public string ToString();

  /// <summary>Performs a bitwise exclusive-OR operation on the supplied parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt16` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` structure that contains the results of the XOR operation.</returns>
  public static SqlInt16 Xor(SqlInt16 x, SqlInt16 y);
}
