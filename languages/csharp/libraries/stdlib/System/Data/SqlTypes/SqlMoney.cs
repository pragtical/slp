using System.Data.SqlTypes;

/// <summary>Represents a currency value ranging from -2 63 (or -922,337,203,685,477.5808) to 2 63 -1 (or +922,337,203,685,477.5807) with an accuracy to a ten-thousandth of currency unit to be stored in or retrieved from a database.</summary>
public struct SqlMoney {

  /// <summary>Represents the maximum value that can be assigned to the `System.Data.SqlTypes.SqlMoney.Value` property of an instance of the `System.Data.SqlTypes.SqlMoney` class.</summary>
  public static SqlMoney MaxValue;

  /// <summary>Represents the minimum value that can be assigned to `System.Data.SqlTypes.SqlMoney.Value` property of an instance of the `System.Data.SqlTypes.SqlMoney` class.</summary>
  public static SqlMoney MinValue;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlMoney` class.</summary>
  public static SqlMoney Null;

  /// <summary>Represents the zero value that can be assigned to the `System.Data.SqlTypes.SqlMoney.Value` property of an instance of the `System.Data.SqlTypes.SqlMoney` class.</summary>
  public static SqlMoney Zero;

  /// <summary>Returns a Boolean value that indicates whether this `System.Data.SqlTypes.SqlMoney` structure is null.</summary>
  /// <returns>`true` if null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the monetary value of an instance of the `System.Data.SqlTypes.SqlMoney` structure. This property is read-only.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The property is set to null.</exception>
  /// <returns>The monetary value of an instance of the `System.Data.SqlTypes.SqlMoney` structure.</returns>
  public decimal Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlMoney` class with the specified `System.Decimal` value.</summary>
  /// <param name="value">The monetary value to initialize.</param>
  public SqlMoney(decimal value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlMoney` class with specified double value.</summary>
  /// <param name="value">The monetary value to initialize.</param>
  public SqlMoney(double value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlMoney` class with the specified integer value.</summary>
  /// <param name="value">The monetary value to initialize.</param>
  public SqlMoney(int value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlMoney` class with the specified long integer value.</summary>
  /// <param name="value">The monetary value to initialize.</param>
  public SqlMoney(long value);

  /// <summary>Calculates the sum of the two `System.Data.SqlTypes.SqlMoney` parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` structure whose `System.Data.SqlTypes.SqlMoney.Value` contains the sum of the two `System.Data.SqlTypes.SqlMoney` parameters.</returns>
  public static SqlMoney Add(SqlMoney x, SqlMoney y);

  /// <summary>Compares this `System.Data.SqlTypes.SqlMoney` instance to the supplied `System.Data.SqlTypes.SqlMoney` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlMoney` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(SqlMoney value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlMoney` instance to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(object value);

  /// <summary>The division operator divides the first `System.Data.SqlTypes.SqlMoney` parameter by the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` structure whose `System.Data.SqlTypes.SqlMoney.Value` contains the results of the division.</returns>
  public static SqlMoney Divide(SqlMoney x, SqlMoney y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlMoney` parameters to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, then the `SqlMoney` will be null.</returns>
  public static SqlBoolean Equals(SqlMoney x, SqlMoney y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlMoney other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlMoney.Value` property of the `System.Data.SqlTypes.SqlMoney` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if the object is an instance of `System.Data.SqlTypes.SqlMoney` and the two are equal; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlMoney` class with the specified Tabular Data Stream (TDS) long value.</summary>
  /// <param name="value">The TDS long representation of the monetary value to initialize.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` structure whose `System.Data.SqlTypes.SqlMoney.Value` property is equal to the TDS value of the `System.Int64` parameter.</returns>
  public static SqlMoney FromTdsValue(long value);

  /// <summary>Gets the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the Tabular Data Stream (TDS) long value that makes up the structure of the `System.Data.SqlTypes.SqlMoney` instance.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The `System.Data.SqlTypes.SqlMoney` is `null`.</exception>
  /// <returns>A `System.Int64` that represents the TDS long value.</returns>
  public long GetTdsValue();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">An `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlMoney` parameters to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlMoney` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlMoney x, SqlMoney y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlMoney` parameters to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlMoney` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlMoney x, SqlMoney y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlMoney` parameters to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlMoney` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlMoney x, SqlMoney y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlMoney` parameters to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlMoney` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlMoney x, SqlMoney y);

  /// <summary>The multiplication operator calculates the product of the two `System.Data.SqlTypes.SqlMoney` parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` structure whose `System.Data.SqlTypes.SqlMoney.Value` contains the product of the multiplication.</returns>
  public static SqlMoney Multiply(SqlMoney x, SqlMoney y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlMoney` parameters to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlMoney` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlMoney x, SqlMoney y);

  /// <summary>Converts the `System.String` representation of a number to its `System.Data.SqlTypes.SqlMoney` equivalent.</summary>
  /// <param name="s">The `String` to be parsed.</param>
  /// <returns>A `System.Data.SqlTypes.SqlMoney` equivalent to the value that is contained in the specified `System.String`.</returns>
  public static SqlMoney Parse(string s);

  /// <summary>The subtraction operator subtracts the second `System.Data.SqlTypes.SqlMoney` parameter from the first.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlMoney` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` structure that contains the results of the subtraction.</returns>
  public static SqlMoney Subtract(SqlMoney x, SqlMoney y);

  /// <summary>Converts the Value of this instance of `System.Data.SqlTypes.SqlMoney` as a `System.Decimal` structure.</summary>
  /// <returns>A `System.Decimal` structure whose value equals the `System.Data.SqlTypes.SqlMoney.Value` property of this `System.Data.SqlTypes.SqlMoney` structure.</returns>
  public decimal ToDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to a `System.Double`.</summary>
  /// <returns>A double with a value equal to this `System.Data.SqlTypes.SqlMoney` structure.</returns>
  public double ToDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to an `System.Int32`.</summary>
  /// <returns>A 32-bit integer whose value equals the integer part of this `System.Data.SqlTypes.SqlMoney` structure.</returns>
  public int ToInt32();

  /// <summary>Converts the Value of this `System.Data.SqlTypes.SqlMoney` structure to an `System.Int64`.</summary>
  /// <returns>A 64-bit integer whose value equals the integer part of this `System.Data.SqlTypes.SqlMoney` structure.</returns>
  public long ToInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` structure. If the value of the `System.Data.SqlTypes.SqlMoney` structure is zero, the `System.Data.SqlTypes.SqlBoolean` structure's value will be `System.Data.SqlTypes.SqlBoolean.False`. Otherwise, `System.Data.SqlTypes.SqlBoolean.True`.</returns>
  public SqlBoolean ToSqlBoolean();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to `System.Data.SqlTypes.SqlByte`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlByte` equal to the value of this `System.Data.SqlTypes.SqlMoney`.</returns>
  public SqlByte ToSqlByte();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to `System.Data.SqlTypes.SqlDecimal`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` equal to the value of this `System.Data.SqlTypes.SqlMoney`.</returns>
  public SqlDecimal ToSqlDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to `System.Data.SqlTypes.SqlDouble`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDouble` equal to the value of this `System.Data.SqlTypes.SqlMoney`.</returns>
  public SqlDouble ToSqlDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to `System.Data.SqlTypes.SqlInt16`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt16` equal to the value of this `System.Data.SqlTypes.SqlMoney`.</returns>
  public SqlInt16 ToSqlInt16();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to `System.Data.SqlTypes.SqlInt32`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt32` equal to the value of this `System.Data.SqlTypes.SqlMoney`.</returns>
  public SqlInt32 ToSqlInt32();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to `System.Data.SqlTypes.SqlInt64`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` equal to the value of this `System.Data.SqlTypes.SqlMoney`.</returns>
  public SqlInt64 ToSqlInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to `System.Data.SqlTypes.SqlSingle`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlSingle` equal to the value of this `System.Data.SqlTypes.SqlMoney`.</returns>
  public SqlSingle ToSqlSingle();

  /// <summary>Converts this `System.Data.SqlTypes.SqlMoney` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlString` structure whose value is a string representing the value of this `System.Data.SqlTypes.SqlMoney`.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts this instance of `System.Data.SqlTypes.SqlMoney` to string.</summary>
  /// <returns>A string whose value is the string representation of the value of this `System.Data.SqlTypes.SqlMoney`.</returns>
  public string ToString();
}
