using System.Data.SqlTypes;

/// <summary>Represents a floating point number within the range of -3.40E +38 through 3.40E +38 to be stored in or retrieved from a database.</summary>
public struct SqlSingle {

  /// <summary>Represents the maximum value that can be assigned to the `System.Data.SqlTypes.SqlSingle.Value` property of an instance of the `System.Data.SqlTypes.SqlSingle` class.</summary>
  public static SqlSingle MaxValue;

  /// <summary>Represents the minimum value that can be assigned to `System.Data.SqlTypes.SqlSingle.Value` property of an instance of the `System.Data.SqlTypes.SqlSingle` class.</summary>
  public static SqlSingle MinValue;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlSingle` structure.</summary>
  public static SqlSingle Null;

  /// <summary>Represents the zero value that can be assigned to the `System.Data.SqlTypes.SqlSingle.Value` property of an instance of the `System.Data.SqlTypes.SqlSingle` class.</summary>
  public static SqlSingle Zero;

  /// <summary>Indicates whether this `System.Data.SqlTypes.SqlSingle` structure is null.</summary>
  /// <returns>`true` if null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the value of this `System.Data.SqlTypes.SqlSingle` structure. This property is read-only.</summary>
  /// <returns>A floating point value in the range -3.40E+38 through 3.40E+38.</returns>
  public float Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlSingle` structure using the supplied double parameter.</summary>
  /// <param name="value">A double value that will be used as the `System.Data.SqlTypes.SqlSingle.Value` of the new `System.Data.SqlTypes.SqlSingle` structure.</param>
  public SqlSingle(double value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlSingle` structure.</summary>
  /// <param name="value">A floating point number which will be used as the `System.Data.SqlTypes.SqlSingle.Value` of the new `System.Data.SqlTypes.SqlSingle` structure.</param>
  public SqlSingle(float value);

  /// <summary>Computes the sum of the two specified `System.Data.SqlTypes.SqlSingle` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlSingle` structure that contains the sum of the two specified `System.Data.SqlTypes.SqlSingle` structures.</returns>
  public static SqlSingle Add(SqlSingle x, SqlSingle y);

  /// <summary>Compares this `System.Data.SqlTypes.SqlSingle` instance to the supplied `System.Data.SqlTypes.SqlSingle` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlSingle` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return Value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(SqlSingle value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlSingle` instance to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(object value);

  /// <summary>Divides the first `System.Data.SqlTypes.SqlSingle` structure by the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>A `SqlInt64` structure that contains the results of the division.</returns>
  public static SqlSingle Divide(SqlSingle x, SqlSingle y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlSingle` parameters to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, then the `SqlSingle` will be null.</returns>
  public static SqlBoolean Equals(SqlSingle x, SqlSingle y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlSingle other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlSingle.Value` property of the `System.Data.SqlTypes.SqlSingle` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if the object is an instance of `System.Data.SqlTypes.SqlSingle` and the two are equal. Otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Gets the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">A `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlSingle` operands to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlSingle` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlSingle x, SqlSingle y);

  /// <summary>Performs a logical comparison of two `System.Data.SqlTypes.SqlSingle` structures to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlSingle` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlSingle x, SqlSingle y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlSingle` parameters to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlSingle` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlSingle x, SqlSingle y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlSingle` parameters to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlSingle` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlSingle x, SqlSingle y);

  /// <summary>Computes the product of the two specified `System.Data.SqlTypes.SqlSingle` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlSingle` structure that contains the product of the multiplication.</returns>
  public static SqlSingle Multiply(SqlSingle x, SqlSingle y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlSingle` parameters to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlSingle` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlSingle x, SqlSingle y);

  /// <summary>Converts the specified `System.String` to a `System.Data.SqlTypes.SqlSingle` structure.</summary>
  /// <param name="s">The `System.String` to be parsed.</param>
  /// <returns>A `System.Data.SqlTypes.SqlSingle` equivalent to the value that is contained in the specified `System.String`.</returns>
  public static SqlSingle Parse(string s);

  /// <summary>Subtracts the second `System.Data.SqlTypes.SqlSingle` structure from the first.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlSingle` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlSingle` structure that contains the results of the subtraction.</returns>
  public static SqlSingle Subtract(SqlSingle x, SqlSingle y);

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlSingle.Value` is non-zero; `false` if zero; otherwise Null.</returns>
  public SqlBoolean ToSqlBoolean();

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.Data.SqlTypes.SqlByte`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlByte` structure whose `Value` equals the `Value` of this `System.Data.SqlTypes.SqlSingle` structure. If the `System.Data.SqlTypes.SqlSingle` structure's Value is `true`, the `System.Data.SqlTypes.SqlByte` structure's `Value` will be 1. Otherwise, the `System.Data.SqlTypes.SqlByte` structure's `Value` will be 0.</returns>
  public SqlByte ToSqlByte();

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.Data.SqlTypes.SqlDecimal`.</summary>
  /// <returns>A new `SqlDecimal` equal to the value of this `System.Data.SqlTypes.SqlSingle`.</returns>
  public SqlDecimal ToSqlDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.Data.SqlTypes.SqlDouble`.</summary>
  /// <returns>A new `SqlDouble` equal to the value of this `System.Data.SqlTypes.SqlSingle`.</returns>
  public SqlDouble ToSqlDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.Data.SqlTypes.SqlInt16`.</summary>
  /// <returns>A new `SqlInt16` equal to the value of this `System.Data.SqlTypes.SqlSingle`.</returns>
  public SqlInt16 ToSqlInt16();

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.Data.SqlTypes.SqlInt32`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt32` equal to the value of this `System.Data.SqlTypes.SqlSingle`.</returns>
  public SqlInt32 ToSqlInt32();

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.Data.SqlTypes.SqlInt64`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` equal to the value of this `System.Data.SqlTypes.SqlSingle`.</returns>
  public SqlInt64 ToSqlInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.Data.SqlTypes.SqlMoney`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlMoney` equal to the value of this `System.Data.SqlTypes.SqlSingle`.</returns>
  public SqlMoney ToSqlMoney();

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A `System.Data.SqlTypes.SqlString` representing the value of this `System.Data.SqlTypes.SqlSingle`.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts this `System.Data.SqlTypes.SqlSingle` structure to `System.String`.</summary>
  /// <returns>A `String` object representing the value of this `System.Data.SqlTypes.SqlSingle`.</returns>
  public string ToString();
}
