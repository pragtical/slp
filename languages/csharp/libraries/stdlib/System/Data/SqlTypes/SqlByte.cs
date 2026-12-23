using System.Data.SqlTypes;

/// <summary>Represents an 8-bit unsigned integer, in the range of 0 through 255, to be stored in or retrieved from a database.</summary>
public struct SqlByte {

  /// <summary>A constant representing the largest possible value of a `System.Data.SqlTypes.SqlByte`.</summary>
  public static SqlByte MaxValue;

  /// <summary>A constant representing the smallest possible value of a `System.Data.SqlTypes.SqlByte`.</summary>
  public static SqlByte MinValue;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlByte` structure.</summary>
  public static SqlByte Null;

  /// <summary>Represents a zero value that can be assigned to the `System.Data.SqlTypes.SqlByte.Value` property of an instance of the `System.Data.SqlTypes.SqlByte` structure.</summary>
  public static SqlByte Zero;

  /// <summary>Gets a Boolean value that indicates whether this `System.Data.SqlTypes.SqlByte` structure is null.</summary>
  /// <returns>`true` if null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the value of the `System.Data.SqlTypes.SqlByte` structure. This property is read-only.</summary>
  /// <returns>The value of the `System.Data.SqlTypes.SqlByte` structure.</returns>
  public byte Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlByte` structure using the specified byte value.</summary>
  /// <param name="value">A byte value to be stored in the `System.Data.SqlTypes.SqlByte.Value` property of the new `System.Data.SqlTypes.SqlByte` structure.</param>
  public SqlByte(byte value);

  /// <summary>Computes the sum of the two specified `System.Data.SqlTypes.SqlByte` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlByte` structure whose `Value` property contains the results of the addition.</returns>
  public static SqlByte Add(SqlByte x, SqlByte y);

  /// <summary>Computes the bitwise AND of its `System.Data.SqlTypes.SqlByte` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>The results of the bitwise AND operation.</returns>
  public static SqlByte BitwiseAnd(SqlByte x, SqlByte y);

  /// <summary>Computes the bitwise OR of its two `System.Data.SqlTypes.SqlByte` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>The results of the bitwise OR operation.</returns>
  public static SqlByte BitwiseOr(SqlByte x, SqlByte y);

  /// <summary>Compares this instance to the supplied `System.Data.SqlTypes.SqlByte` object and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlByte` object to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return Value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(SqlByte value);

  /// <summary>Compares this instance to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return Value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(object value);

  /// <summary>Divides its first `System.Data.SqlTypes.SqlByte` operand by its second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlByte` structure whose `System.Data.SqlTypes.SqlByte.Value` property contains the results of the division.</returns>
  public static SqlByte Divide(SqlByte x, SqlByte y);

  /// <summary>Performs a logical comparison of two `System.Data.SqlTypes.SqlByte` structures to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, then the `SqlByte` will be null.</returns>
  public static SqlBoolean Equals(SqlByte x, SqlByte y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlByte other);

  /// <summary>Compares the supplied `System.Object` parameter to the `System.Data.SqlTypes.SqlByte.Value` property of the `System.Data.SqlTypes.SqlByte` object.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>`true` if object is an instance of `System.Data.SqlTypes.SqlByte` and the two are equal; otherwise `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">A `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlByte` to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlByte` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlByte x, SqlByte y);

  /// <summary>Compares two `System.Data.SqlTypes.SqlByte` structures to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlByte` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlByte x, SqlByte y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlByte` to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlByte` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlByte x, SqlByte y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlByte` to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlByte` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlByte x, SqlByte y);

  /// <summary>Computes the remainder after dividing its first `System.Data.SqlTypes.SqlByte` operand by its second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlByte` structure whose `System.Data.SqlTypes.SqlByte.Value` contains the remainder.</returns>
  public static SqlByte Mod(SqlByte x, SqlByte y);

  /// <summary>Divides two `System.Data.SqlTypes.SqlByte` values and returns the remainder.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte`.</param>
  /// <returns>The remainder left after division is performed on `x` and `y`.</returns>
  public static SqlByte Modulus(SqlByte x, SqlByte y);

  /// <summary>Computes the product of the two `System.Data.SqlTypes.SqlByte` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlByte` structure whose `System.Data.SqlTypes.SqlByte.Value` property contains the product of the multiplication.</returns>
  public static SqlByte Multiply(SqlByte x, SqlByte y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlByte` to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlByte` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlByte x, SqlByte y);

  /// <summary>The ones complement operator performs a bitwise one's complement operation on its `System.Data.SqlTypes.SqlByte` operand.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlByte` structure whose `System.Data.SqlTypes.SqlByte.Value` property contains the ones complement of the `System.Data.SqlTypes.SqlByte` parameter.</returns>
  public static SqlByte OnesComplement(SqlByte x);

  /// <summary>Converts the `System.String` representation of a number to its 8-bit unsigned integer equivalent.</summary>
  /// <param name="s">The `String` to be parsed.</param>
  /// <returns>A `System.Data.SqlTypes.SqlByte` structure that contains the 8-bit number represented by the `String` parameter.</returns>
  public static SqlByte Parse(string s);

  /// <summary>Subtracts the second `System.Data.SqlTypes.SqlByte` operand from the first.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>The results of subtracting the second `System.Data.SqlTypes.SqlByte` operand from the first.</returns>
  public static SqlByte Subtract(SqlByte x, SqlByte y);

  /// <summary>Converts this `System.Data.SqlTypes.SqlByte` structure to `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlByte.Value` is non-zero; `false` if zero; otherwise Null.</returns>
  public SqlBoolean ToSqlBoolean();

  /// <summary>Converts this `System.Data.SqlTypes.SqlByte` structure to `System.Data.SqlTypes.SqlDecimal`.</summary>
  /// <returns>A `SqlDecimal` structure whose `System.Data.SqlTypes.SqlDecimal.Value` equals the `System.Data.SqlTypes.SqlByte.Value` of this `System.Data.SqlTypes.SqlByte` structure.</returns>
  public SqlDecimal ToSqlDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlByte` structure to `System.Data.SqlTypes.SqlDouble`.</summary>
  /// <returns>A `SqlDouble` structure with the same value as this `System.Data.SqlTypes.SqlByte`.</returns>
  public SqlDouble ToSqlDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlByte` structure to `System.Data.SqlTypes.SqlInt16`.</summary>
  /// <returns>A `SqlInt16` structure with the same value as this `System.Data.SqlTypes.SqlByte`.</returns>
  public SqlInt16 ToSqlInt16();

  /// <summary>Converts this `System.Data.SqlTypes.SqlByte` to `System.Data.SqlTypes.SqlInt32`.</summary>
  /// <returns>A `SqlInt32` structure with the same value as this `System.Data.SqlTypes.SqlByte`.</returns>
  public SqlInt32 ToSqlInt32();

  /// <summary>Converts this `System.Data.SqlTypes.SqlByte` structure to `System.Data.SqlTypes.SqlInt64`.</summary>
  /// <returns>A `SqlInt64` structure who `System.Data.SqlTypes.SqlInt64.Value` equals the `System.Data.SqlTypes.SqlByte.Value` of this `System.Data.SqlTypes.SqlByte`.</returns>
  public SqlInt64 ToSqlInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlByte` structure to `System.Data.SqlTypes.SqlMoney`.</summary>
  /// <returns>A `SqlMoney` structure whose `System.Data.SqlTypes.SqlMoney.Value` equals the `System.Data.SqlTypes.SqlByte.Value` of this `System.Data.SqlTypes.SqlByte` structure.</returns>
  public SqlMoney ToSqlMoney();

  /// <summary>Converts this `System.Data.SqlTypes.SqlByte` structure to `System.Data.SqlTypes.SqlSingle`.</summary>
  /// <returns>A `SqlSingle` structure that has the same `System.Data.SqlTypes.SqlSingle.Value` as this `System.Data.SqlTypes.SqlByte` structure.</returns>
  public SqlSingle ToSqlSingle();

  /// <summary>Converts this instance of `System.Data.SqlTypes.SqlByte` to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A `SqlString` that contains the string representation of the `System.Data.SqlTypes.SqlByte` structure's `System.Data.SqlTypes.SqlByte.Value`.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts this `System.Data.SqlTypes.SqlByte` structure to a `System.String`.</summary>
  /// <returns>A string that contains the `System.Data.SqlTypes.SqlByte.Value` of the `System.Data.SqlTypes.SqlByte`. If the `Value` is null, the `String` will be a null string.</returns>
  public string ToString();

  /// <summary>Performs a bitwise exclusive-OR operation on the supplied parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlByte` structure.</param>
  /// <returns>The results of the XOR operation.</returns>
  public static SqlByte Xor(SqlByte x, SqlByte y);
}
