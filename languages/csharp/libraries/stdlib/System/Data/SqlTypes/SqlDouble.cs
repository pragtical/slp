using System.Data.SqlTypes;

/// <summary>Represents a floating-point number within the range of -1.79E +308 through 1.79E +308 to be stored in or retrieved from a database.</summary>
public struct SqlDouble {

  /// <summary>A constant representing the maximum value for a `System.Data.SqlTypes.SqlDouble` structure.</summary>
  public static SqlDouble MaxValue;

  /// <summary>A constant representing the minimum possible value of `System.Data.SqlTypes.SqlDouble`.</summary>
  public static SqlDouble MinValue;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlDouble` structure.</summary>
  public static SqlDouble Null;

  /// <summary>Represents a zero value that can be assigned to the `System.Data.SqlTypes.SqlDouble.Value` property of an instance of the `System.Data.SqlTypes.SqlDouble` structure.</summary>
  public static SqlDouble Zero;

  /// <summary>Returns a Boolean value that indicates whether this `System.Data.SqlTypes.SqlDouble` instance is null.</summary>
  /// <returns>`true` if `System.Data.SqlTypes.SqlDouble.Value` is null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the value of the `System.Data.SqlTypes.SqlDouble` structure. This property is read-only.</summary>
  /// <returns>The value of the `System.Data.SqlTypes.SqlDouble` structure.</returns>
  public double Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDouble` structure using the supplied double parameter to set the new `System.Data.SqlTypes.SqlDouble` structure's `System.Data.SqlTypes.SqlDouble.Value` property.</summary>
  /// <param name="value">A double whose value will be used for the new `System.Data.SqlTypes.SqlDouble`.</param>
  public SqlDouble(double value);

  /// <summary>The addition operator computes the sum of the two `System.Data.SqlTypes.SqlDouble` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>The sum of the two `System.Data.SqlTypes.SqlDouble` operands.</returns>
  public static SqlDouble Add(SqlDouble x, SqlDouble y);

  /// <summary>Compares this `System.Data.SqlTypes.SqlDouble` instance to the supplied `System.Data.SqlTypes.SqlDouble` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlDouble` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(SqlDouble value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlDouble` instance to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to compare.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic).```</returns>
  public int CompareTo(object value);

  /// <summary>The division operator divides the first `System.Data.SqlTypes.SqlDouble` operand by the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDouble` structure that contains the results of the division operation.</returns>
  public static SqlDouble Divide(SqlDouble x, SqlDouble y);

  /// <summary>Performs a logical comparison on two instances of `System.Data.SqlTypes.SqlDouble` to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`.</returns>
  public static SqlBoolean Equals(SqlDouble x, SqlDouble y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlDouble other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlDateTime.Value` property of the `System.Data.SqlTypes.SqlDouble` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for this `System.Data.SqlTypes.SqlDouble` structure.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">An `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlDouble` to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDouble` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlDouble x, SqlDouble y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlDouble` to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDouble` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlDouble x, SqlDouble y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlDouble` to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDouble` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlDouble x, SqlDouble y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlDouble` to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDouble` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlDouble x, SqlDouble y);

  /// <summary>The multiplication operator computes the product of the two `System.Data.SqlTypes.SqlDouble` operands.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>The product of the two `System.Data.SqlTypes.SqlDouble` operands.</returns>
  public static SqlDouble Multiply(SqlDouble x, SqlDouble y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlDouble` to determine whether they are notequal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlDouble` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlDouble x, SqlDouble y);

  /// <summary>Converts the `System.String` representation of a number to its double-precision floating point number equivalent.</summary>
  /// <param name="s">The `String` to be parsed.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDouble` that contains the value represented by the `String`.</returns>
  public static SqlDouble Parse(string s);

  /// <summary>The subtraction operator the second `System.Data.SqlTypes.SqlDouble` operand from the first.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDouble` structure.</param>
  /// <returns>The results of the subtraction operation.</returns>
  public static SqlDouble Subtract(SqlDouble x, SqlDouble y);

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <returns>A `SqlBoolean` structure whose `System.Data.SqlTypes.SqlBoolean.Value` will be `System.Data.SqlTypes.SqlBoolean.True` if the `System.Data.SqlTypes.SqlDouble` structure's `System.Data.SqlTypes.SqlDouble.Value` is non-zero, `System.Data.SqlTypes.SqlBoolean.False` if the `System.Data.SqlTypes.SqlDouble` is zero and `System.Data.SqlTypes.SqlBoolean.Null` if the `System.Data.SqlTypes.SqlDouble` structure is `System.Data.SqlTypes.SqlDouble.Null`.</returns>
  public SqlBoolean ToSqlBoolean();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to `System.Data.SqlTypes.SqlByte`.</summary>
  /// <returns>A `SqlByte` structure whose `Value` equals the `Value` of this `System.Data.SqlTypes.SqlDouble` structure.</returns>
  public SqlByte ToSqlByte();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to `System.Data.SqlTypes.SqlDecimal`.</summary>
  /// <returns>A new `SqlDecimal` structure whose converted value equals the rounded value of this `SqlDouble`.</returns>
  public SqlDecimal ToSqlDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to `System.Data.SqlTypes.SqlInt16`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt16` structure whose `Value` equals the integer part of the `System.Data.SqlTypes.SqlDouble` structure's value.</returns>
  public SqlInt16 ToSqlInt16();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to `System.Data.SqlTypes.SqlInt32`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt32` structure whose `Value` equals the integer part of the `System.Data.SqlTypes.SqlDouble` structure's value.</returns>
  public SqlInt32 ToSqlInt32();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to `System.Data.SqlTypes.SqlInt64`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` structure whose `Value` equals the integer part of the `System.Data.SqlTypes.SqlDouble` structure's value.</returns>
  public SqlInt64 ToSqlInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to `System.Data.SqlTypes.SqlMoney`.</summary>
  /// <returns>A new `SqlMoney` structure whose `System.Data.SqlTypes.SqlMoney.Value` is equal to the value of this `System.Data.SqlTypes.SqlDouble`.</returns>
  public SqlMoney ToSqlMoney();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to `System.Data.SqlTypes.SqlSingle`.</summary>
  /// <returns>A new `SqlSingle` structure whose `System.Data.SqlTypes.SqlSingle.Value` is equal to the `System.Data.SqlTypes.SqlDouble.Value` of this `System.Data.SqlTypes.SqlDouble`.</returns>
  public SqlSingle ToSqlSingle();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A `SqlString` representing the `System.Data.SqlTypes.SqlDouble.Value` of this `System.Data.SqlTypes.SqlDouble`.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDouble` structure to a string.</summary>
  /// <returns>A string representing the `System.Data.SqlTypes.SqlDouble.Value` of this `System.Data.SqlTypes.SqlDouble`.</returns>
  public string ToString();
}
