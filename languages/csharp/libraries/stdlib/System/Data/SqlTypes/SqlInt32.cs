using System.Data.SqlTypes;

/// <summary>Represents a 32-bit signed integer to be stored in or retrieved from a database.</summary>
public struct SqlInt32 {

  /// <summary>A constant representing the largest possible value of a `System.Data.SqlTypes.SqlInt32`.</summary>
  public static SqlInt32 MaxValue;

  /// <summary>A constant representing the smallest possible value of a `System.Data.SqlTypes.SqlInt32`.</summary>
  public static SqlInt32 MinValue;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlInt32` class.</summary>
  public static SqlInt32 Null;

  /// <summary>Represents a zero value that can be assigned to the `System.Data.SqlTypes.SqlInt32.Value` property of an instance of the `System.Data.SqlTypes.SqlInt32` structure.</summary>
  public static SqlInt32 Zero;

  /// <summary>Indicates whether this `System.Data.SqlTypes.SqlInt32` structure is null.</summary>
  /// <returns>This property is `true` if `System.Data.SqlTypes.SqlInt32.Value` is null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the value of this `System.Data.SqlTypes.SqlInt32` structure. This property is read-only.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The property contains `System.Data.SqlTypes.SqlInt32.Null`.</exception>
  /// <returns>An integer representing the value of this `System.Data.SqlTypes.SqlInt32` structure.</returns>
  public int Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlInt32` structure using the supplied integer value.</summary>
  /// <param name="value">The integer to be converted.</param>
  public SqlInt32(int value);

  /// <summary>Computes the sum of the two specified `System.Data.SqlTypes.SqlInt32` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` structure whose `System.Data.SqlTypes.SqlInt32.Value` property contains the sum of the specified `System.Data.SqlTypes.SqlInt32` structures.</returns>
  public static SqlInt32 Add(SqlInt32 x, SqlInt32 y);

  /// <summary>Computes the bitwise AND of its `System.Data.SqlTypes.SqlInt32` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` structure that contains the results of the bitwise AND operation.</returns>
  public static SqlInt32 BitwiseAnd(SqlInt32 x, SqlInt32 y);

  /// <summary>Computes the bitwise OR of the specified `System.Data.SqlTypes.SqlInt32` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` structure that contains the results of the bitwise OR operation.</returns>
  public static SqlInt32 BitwiseOr(SqlInt32 x, SqlInt32 y);

  /// <summary>Compares this `System.Data.SqlTypes.SqlInt32` instance to the supplied `System.Data.SqlTypes.SqlInt32` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlInt32` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(SqlInt32 value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlInt32` instance to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic).```</returns>
  public int CompareTo(object value);

  /// <summary>Divides the first `System.Data.SqlTypes.SqlInt32` parameter from the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` whose `System.Data.SqlTypes.SqlInt32.Value` property contains the results of the division.</returns>
  public static SqlInt32 Divide(SqlInt32 x, SqlInt32 y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlInt32` parameters to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, then the `SqlInt32` will be null.</returns>
  public static SqlBoolean Equals(SqlInt32 x, SqlInt32 y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlInt32 other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlInt32.Value` property of the `System.Data.SqlTypes.SqlInt32` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if object is an instance of `System.Data.SqlTypes.SqlInt32` and the two are equal; otherwise `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">An `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Compares the two `System.Data.SqlTypes.SqlInt32` parameters to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt32` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlInt32 x, SqlInt32 y);

  /// <summary>Compares the two `System.Data.SqlTypes.SqlInt32` parameters to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt32` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlInt32 x, SqlInt32 y);

  /// <summary>Compares the two `System.Data.SqlTypes.SqlInt32` parameters to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt32` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlInt32 x, SqlInt32 y);

  /// <summary>Compares the two `System.Data.SqlTypes.SqlInt32` parameters to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlInt32` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlInt32 x, SqlInt32 y);

  /// <summary>Computes the remainder after dividing the first `System.Data.SqlTypes.SqlInt32` parameter by the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` structure whose `System.Data.SqlTypes.SqlInt32.Value` contains the remainder.</returns>
  public static SqlInt32 Mod(SqlInt32 x, SqlInt32 y);

  /// <summary>Divides two `System.Data.SqlTypes.SqlInt32` values and returns the remainder.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` value.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` value.</param>
  /// <returns>The remainder left after division is performed on `x` and `y`.</returns>
  public static SqlInt32 Modulus(SqlInt32 x, SqlInt32 y);

  /// <summary>Computes the product of the two `System.Data.SqlTypes.SqlInt32` parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` structure whose `System.Data.SqlTypes.SqlInt32.Value` contains the product of the two parameters.</returns>
  public static SqlInt32 Multiply(SqlInt32 x, SqlInt32 y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlInt32` parameters to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlInt32` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlInt32 x, SqlInt32 y);

  /// <summary>Performs a bitwise one's complement operation on the specified `System.Data.SqlTypes.SqlInt32` structure.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` structure that contains the results of the one's complement operation.</returns>
  public static SqlInt32 OnesComplement(SqlInt32 x);

  /// <summary>Converts the `System.String` representation of a number to its 32-bit signed integer equivalent.</summary>
  /// <param name="s">The `System.String` to be parsed.</param>
  /// <returns>A 32-bit signed integer equivalent to the value that is contained in the specified `System.String`.</returns>
  public static SqlInt32 Parse(string s);

  /// <summary>Subtracts the second `System.Data.SqlTypes.SqlInt32` parameter from the first.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` structure whose `System.Data.SqlTypes.SqlInt32.Value` property contains the results of the subtraction.</returns>
  public static SqlInt32 Subtract(SqlInt32 x, SqlInt32 y);

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt32` structure to `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlInt32.Value` is non-zero; `false` if zero; otherwise Null.</returns>
  public SqlBoolean ToSqlBoolean();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt32` structure to `System.Data.SqlTypes.SqlByte`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlByte` structure whose `Value` equals the `Value` of this `System.Data.SqlTypes.SqlInt32` structure. If the value of the `SqlInt32` is less than 0 or greater than 255, an `System.OverflowException` occurs.</returns>
  public SqlByte ToSqlByte();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt32` structure to `System.Data.SqlTypes.SqlDecimal`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` structure equal to the value of this `System.Data.SqlTypes.SqlInt32`.</returns>
  public SqlDecimal ToSqlDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt32` structure to `System.Data.SqlTypes.SqlDouble`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDouble` structure equal to the value of this `System.Data.SqlTypes.SqlInt32`.</returns>
  public SqlDouble ToSqlDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt32` structure to `System.Data.SqlTypes.SqlInt16`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt16` structure equal to the value of this `System.Data.SqlTypes.SqlInt32`.</returns>
  public SqlInt16 ToSqlInt16();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt32` structure to `System.Data.SqlTypes.SqlInt64`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` structure equal to the value of this `System.Data.SqlTypes.SqlInt32`.</returns>
  public SqlInt64 ToSqlInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt32` structure to `System.Data.SqlTypes.SqlMoney`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` structure equal to the value of this `System.Data.SqlTypes.SqlInt32`.</returns>
  public SqlMoney ToSqlMoney();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt32` structure to `System.Data.SqlTypes.SqlSingle`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlSingle` structure equal to the value of this `System.Data.SqlTypes.SqlInt32`.</returns>
  public SqlSingle ToSqlSingle();

  /// <summary>Converts this `System.Data.SqlTypes.SqlInt32` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlString` structure equal to the value of this `System.Data.SqlTypes.SqlInt32`.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts a `System.Data.SqlTypes.SqlInt32` structure to a `System.String`.</summary>
  /// <returns>A `System.String` structure equal to the value of this `System.Data.SqlTypes.SqlInt32`.</returns>
  public string ToString();

  /// <summary>Performs a bitwise exclusive-OR operation on the specified `System.Data.SqlTypes.SqlInt32` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlInt32` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` structure that contains the results of the bitwise XOR operation.</returns>
  public static SqlInt32 Xor(SqlInt32 x, SqlInt32 y);
}
