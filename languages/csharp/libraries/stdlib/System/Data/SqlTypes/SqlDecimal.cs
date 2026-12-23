using System.Data.SqlTypes;

/// <summary>Represents a numeric value between - 10^38 +1 and 10^38 - 1, with fixed precision and scale.</summary>
public struct SqlDecimal {

  /// <summary>A constant representing the largest possible value for the `System.Data.SqlTypes.SqlDecimal.Precision` property.</summary>
  public static byte MaxPrecision;

  /// <summary>A constant representing the maximum value for the `System.Data.SqlTypes.SqlDecimal.Scale` property.</summary>
  public static byte MaxScale;

  /// <summary>A constant representing the maximum value of a `System.Data.SqlTypes.SqlDecimal` structure.</summary>
  public static SqlDecimal MaxValue;

  /// <summary>A constant representing the minimum value for a `System.Data.SqlTypes.SqlDecimal` structure.</summary>
  public static SqlDecimal MinValue;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlDecimal` class.</summary>
  public static SqlDecimal Null;

  /// <summary>Gets the binary representation of the value of this `System.Data.SqlTypes.SqlDecimal` structure as an array of bytes.</summary>
  /// <returns>An array of bytes that contains the binary representation of the `System.Data.SqlTypes.SqlDecimal` structure's value.</returns>
  public byte[] BinData { get; }

  /// <summary>Gets the binary representation of this `System.Data.SqlTypes.SqlDecimal` structure as an array of integers.</summary>
  /// <returns>An array of integers that contains the binary representation of this `System.Data.SqlTypes.SqlDecimal` structure.</returns>
  public int[] Data { get; }

  /// <summary>Indicates whether this `System.Data.SqlTypes.SqlDecimal` structure is null.</summary>
  /// <returns>`true` if this `System.Data.SqlTypes.SqlDecimal` structure is null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Indicates whether the `System.Data.SqlTypes.SqlDecimal.Value` of this `System.Data.SqlTypes.SqlDecimal` structure is greater than zero.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlDecimal.Value` is assigned to null. Otherwise, `false`.</returns>
  public bool IsPositive { get; }

  /// <summary>Gets the maximum number of digits used to represent the `System.Data.SqlTypes.SqlDecimal.Value` property.</summary>
  /// <returns>The maximum number of digits used to represent the `Value` of this `System.Data.SqlTypes.SqlDecimal` structure.</returns>
  public byte Precision { get; }

  /// <summary>Gets the number of decimal places to which `System.Data.SqlTypes.SqlDecimal.Value` is resolved.</summary>
  /// <returns>The number of decimal places to which the `Value` property is resolved.</returns>
  public byte Scale { get; }

  /// <summary>Gets the value of the `System.Data.SqlTypes.SqlDecimal` structure. This property is read-only.</summary>
  /// <returns>A number in the range -79,228,162,514,264,337,593,543,950,335 through 79,228,162,514,162,514,264,337,593,543,950,335.</returns>
  public decimal Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDecimal` structure using the supplied parameters.</summary>
  /// <param name="bPrecision">The maximum number of digits that can be used to represent the `System.Data.SqlTypes.SqlDecimal.Value` property of the new `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="bScale">The number of decimal places to which the `System.Data.SqlTypes.SqlDecimal.Value` property will be resolved for the new `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="fPositive">A Boolean value that indicates whether the new `System.Data.SqlTypes.SqlDecimal` structure represents a positive or negative number.</param>
  /// <param name="data1">An 32-bit unsigned integer which will be combined with data2, data3, and data4 to make up the 128-bit unsigned integer that represents the new `System.Data.SqlTypes.SqlDecimal` structures value.</param>
  /// <param name="data2">An 32-bit unsigned integer which will be combined with data1, data3, and data4 to make up the 128-bit unsigned integer that represents the new `System.Data.SqlTypes.SqlDecimal` structures value.</param>
  /// <param name="data3">An 32-bit unsigned integer which will be combined with data1, data2, and data4 to make up the 128-bit unsigned integer that represents the new `System.Data.SqlTypes.SqlDecimal` structures value.</param>
  /// <param name="data4">An 32-bit unsigned integer which will be combined with data1, data2, and data3 to make up the 128-bit unsigned integer that represents the new `System.Data.SqlTypes.SqlDecimal` structures value.</param>
  public SqlDecimal(byte bPrecision, byte bScale, bool fPositive, int data1, int data2, int data3, int data4);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDecimal` structure using the supplied parameters.</summary>
  /// <param name="bPrecision">The maximum number of digits that can be used to represent the `System.Data.SqlTypes.SqlDecimal.Value` property of the new `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="bScale">The number of decimal places to which the `System.Data.SqlTypes.SqlDecimal.Value` property will be resolved for the new `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="fPositive">A Boolean value that indicates whether the new `System.Data.SqlTypes.SqlDecimal` structure represents a positive or negative number.</param>
  /// <param name="bits">The 128-bit unsigned integer that provides the value of the new `System.Data.SqlTypes.SqlDecimal`.</param>
  public SqlDecimal(byte bPrecision, byte bScale, bool fPositive, int[] bits);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDecimal` structure using the supplied `System.Decimal` value.</summary>
  /// <param name="value">The `System.Decimal` value to be stored as a `System.Data.SqlTypes.SqlDecimal` structure.</param>
  public SqlDecimal(decimal value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDecimal` structure using the supplied double parameter.</summary>
  /// <param name="dVal">A double, representing the value for the new `System.Data.SqlTypes.SqlDecimal` structure.</param>
  public SqlDecimal(double dVal);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDecimal` structure using the supplied integer value.</summary>
  /// <param name="value">The value to use as the value of the new `System.Data.SqlTypes.SqlDecimal` structure.</param>
  public SqlDecimal(int value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDecimal` structure using the supplied long integer value.</summary>
  /// <param name="value">The value to use as the value of the new `System.Data.SqlTypes.SqlDecimal` structure.</param>
  public SqlDecimal(long value);

  /// <summary>The Abs method gets the absolute value of the `System.Data.SqlTypes.SqlDecimal` parameter.</summary>
  /// <param name="n">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDecimal` structure whose `System.Data.SqlTypes.SqlDecimal.Value` property contains the unsigned number representing the absolute value of the `System.Data.SqlTypes.SqlDecimal` parameter.</returns>
  public static SqlDecimal Abs(SqlDecimal n);

  /// <summary>Calculates the sum of the two `System.Data.SqlTypes.SqlDecimal` operators.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` structure whose `System.Data.SqlTypes.SqlDecimal.Value` property contains the sum.</returns>
  public static SqlDecimal Add(SqlDecimal x, SqlDecimal y);

  /// <summary>The scale of the `System.Data.SqlTypes.SqlDecimal` operand will be adjusted to the number of digits indicated by the digits parameter. Depending on the value of the fRound parameter, the value will either be rounded to the appropriate number of digits or truncated.</summary>
  /// <param name="n">The `System.Data.SqlTypes.SqlDecimal` structure to be adjusted.</param>
  /// <param name="digits">The number of digits in the adjusted structure.</param>
  /// <param name="fRound">If this parameter is `true`, the new Value will be rounded, if `false`, the value will be truncated.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` structure whose `System.Data.SqlTypes.SqlDecimal.Value` property contains the adjusted number.</returns>
  public static SqlDecimal AdjustScale(SqlDecimal n, int digits, bool fRound);

  /// <summary>Returns the smallest whole number greater than or equal to the specified `System.Data.SqlTypes.SqlDecimal` structure.</summary>
  /// <param name="n">The `System.Data.SqlTypes.SqlDecimal` structure for which the ceiling value is to be calculated.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDecimal` representing the smallest whole number greater than or equal to the specified `System.Data.SqlTypes.SqlDecimal` structure.</returns>
  public static SqlDecimal Ceiling(SqlDecimal n);

  /// <summary>Compares this `System.Data.SqlTypes.SqlDecimal` instance to the supplied `System.Data.SqlTypes.SqlDecimal` object and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlDecimal` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(SqlDecimal value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlDecimal` instance to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return Value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(object value);

  /// <summary>Adjusts the value of the `System.Data.SqlTypes.SqlDecimal` operand to the indicated precision and scale.</summary>
  /// <param name="n">The `System.Data.SqlTypes.SqlDecimal` structure whose value is to be adjusted.</param>
  /// <param name="precision">The precision for the new `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="scale">The scale for the new `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` structure whose Value has been adjusted to the precision and scale indicated in the parameters.</returns>
  public static SqlDecimal ConvertToPrecScale(SqlDecimal n, int precision, int scale);

  /// <summary>The division operator calculates the results of dividing the first `System.Data.SqlTypes.SqlDecimal` operand by the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` structure whose `System.Data.SqlTypes.SqlDecimal.Value` property contains the results of the division.</returns>
  public static SqlDecimal Divide(SqlDecimal x, SqlDecimal y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlDecimal` operands to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, the value of the `SqlDecimal` will be null.</returns>
  public static SqlBoolean Equals(SqlDecimal x, SqlDecimal y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlDecimal other);

  /// <summary>Compares the supplied `System.Object` parameter to the `System.Data.SqlTypes.SqlDecimal.Value` property of the `System.Data.SqlTypes.SqlDecimal` instance.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>`true` if object is an instance of `System.Data.SqlTypes.SqlDecimal` and the two are equal. Otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Rounds a specified `System.Data.SqlTypes.SqlDecimal` number to the next lower whole number.</summary>
  /// <param name="n">The `System.Data.SqlTypes.SqlDecimal` structure for which the floor value is to be calculated.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDecimal` structure that contains the whole number part of this `System.Data.SqlTypes.SqlDecimal` structure.</returns>
  public static SqlDecimal Floor(SqlDecimal n);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">A `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Performs a logical comparison of two `System.Data.SqlTypes.SqlDecimal` structures to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDecimal` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlDecimal x, SqlDecimal y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlDecimal` parameters to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDecimal` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlDecimal x, SqlDecimal y);

  /// <summary>Performs a logical comparison of two `System.Data.SqlTypes.SqlDecimal` structures to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDecimal` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlDecimal x, SqlDecimal y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlDecimal` parameters to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDecimal` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlDecimal x, SqlDecimal y);

  /// <summary>The multiplication operator computes the product of the two `System.Data.SqlTypes.SqlDecimal` parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` structure whose `System.Data.SqlTypes.SqlDecimal.Value` property contains the product of the multiplication.</returns>
  public static SqlDecimal Multiply(SqlDecimal x, SqlDecimal y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlDecimal` parameters to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlDecimal` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlDecimal x, SqlDecimal y);

  /// <summary>Converts the `System.String` representation of a number to its `System.Data.SqlTypes.SqlDecimal` equivalent.</summary>
  /// <param name="s">The `String` to be parsed.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDecimal` equivalent to the value that is contained in the specified `System.String`.</returns>
  public static SqlDecimal Parse(string s);

  /// <summary>Raises the value of the specified `System.Data.SqlTypes.SqlDecimal` structure to the specified exponential power.</summary>
  /// <param name="n">The `System.Data.SqlTypes.SqlDecimal` structure to be raised to a power.</param>
  /// <param name="exp">A double value that indicates the power to which the number should be raised.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDecimal` structure that contains the results.</returns>
  public static SqlDecimal Power(SqlDecimal n, double exp);

  /// <summary>Gets the number nearest the specified `System.Data.SqlTypes.SqlDecimal` structure's value with the specified precision.</summary>
  /// <param name="n">The `System.Data.SqlTypes.SqlDecimal` structure to be rounded.</param>
  /// <param name="position">The number of significant fractional digits (precision) in the return value.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDecimal` structure that contains the results of the rounding operation.</returns>
  public static SqlDecimal Round(SqlDecimal n, int position);

  /// <summary>Gets a value that indicates the sign of a `System.Data.SqlTypes.SqlDecimal` structure's `System.Data.SqlTypes.SqlDecimal.Value` property.</summary>
  /// <param name="n">The `System.Data.SqlTypes.SqlDecimal` structure whose sign is to be evaluated.</param>
  /// <returns>A number that indicates the sign of the `System.Data.SqlTypes.SqlDecimal` structure.</returns>
  public static SqlInt32 Sign(SqlDecimal n);

  /// <summary>Calculates the results of subtracting the second `System.Data.SqlTypes.SqlDecimal` operand from the first.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDecimal` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` structure whose Value property contains the results of the subtraction.</returns>
  public static SqlDecimal Subtract(SqlDecimal x, SqlDecimal y);

  /// <summary>Returns the a double equal to the contents of the `System.Data.SqlTypes.SqlDecimal.Value` property of this instance.</summary>
  /// <returns>The decimal representation of the `System.Data.SqlTypes.SqlDecimal.Value` property.</returns>
  public double ToDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlDecimal.Value` is non-zero; `false` if zero; otherwise Null.</returns>
  public SqlBoolean ToSqlBoolean();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.Data.SqlTypes.SqlByte`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlByte` structure whose `Value` equals the `Value` of this `System.Data.SqlTypes.SqlDecimal` structure. If the `System.Data.SqlTypes.SqlDecimal` structure's Value is `true`, the `System.Data.SqlTypes.SqlByte` structure's `Value` will be 1. Otherwise, the `System.Data.SqlTypes.SqlByte` structure's `Value` will be 0.</returns>
  public SqlByte ToSqlByte();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.Data.SqlTypes.SqlDouble`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlDouble` structure with the same value as this instance of `System.Data.SqlTypes.SqlDecimal`.</returns>
  public SqlDouble ToSqlDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.Data.SqlTypes.SqlInt16`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlInt16` structure with the same value as this instance of `System.Data.SqlTypes.SqlDecimal`.</returns>
  public SqlInt16 ToSqlInt16();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.Data.SqlTypes.SqlInt32`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlInt32` structure with the same value as this instance of `System.Data.SqlTypes.SqlDecimal`.</returns>
  public SqlInt32 ToSqlInt32();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.Data.SqlTypes.SqlInt64`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlInt64` structure with the same value as this instance of `System.Data.SqlTypes.SqlDecimal`.</returns>
  public SqlInt64 ToSqlInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.Data.SqlTypes.SqlMoney`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlMoney` structure with the same value as this instance of `System.Data.SqlTypes.SqlDecimal`.</returns>
  public SqlMoney ToSqlMoney();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.Data.SqlTypes.SqlSingle`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlSingle` structure with the same value as this instance of `System.Data.SqlTypes.SqlDecimal`.</returns>
  public SqlSingle ToSqlSingle();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlString` structure whose value is a string representing the value contained in this `System.Data.SqlTypes.SqlDecimal` structure.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDecimal` structure to `System.String`.</summary>
  /// <returns>A new `System.String` object that contains the string representation of the `System.Data.SqlTypes.SqlDecimal` structure's `System.Data.SqlTypes.SqlDecimal.Value` property.</returns>
  public string ToString();

  /// <summary>Truncates the specified `System.Data.SqlTypes.SqlDecimal` structure's value to the that you want position.</summary>
  /// <param name="n">The `System.Data.SqlTypes.SqlDecimal` structure to be truncated.</param>
  /// <param name="position">The decimal position to which the number will be truncated.</param>
  /// <returns>Supply a negative value for the `position` parameter in order to truncate the value to the corresponding position to the left of the decimal point.</returns>
  public static SqlDecimal Truncate(SqlDecimal n, int position);

  /// <summary>Writes the four 32-bit unsigned integer values that make up the `System.Data.SqlTypes.SqlDecimal` structure into the `destination` span.</summary>
  /// <param name="destination">A `System.Span` of 32-bit unsigned integers.</param>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The `System.Data.SqlTypes.SqlDecimal` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The destination span is too small.</exception>
  /// <returns>The number of items written to the `System.Span`.</returns>
  public int WriteTdsValue(Span<uint> destination);
}
