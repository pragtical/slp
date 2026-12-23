using System.Data.SqlTypes;

/// <summary>Represents an integer value that is either 1 or 0 to be stored in or retrieved from a database.</summary>
public struct SqlBoolean {

  /// <summary>Represents a false value that can be assigned to the `System.Data.SqlTypes.SqlBoolean.Value` property of an instance of the `System.Data.SqlTypes.SqlBoolean` structure.</summary>
  public static SqlBoolean False;

  /// <summary>Represents `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlBoolean` structure.</summary>
  public static SqlBoolean Null;

  /// <summary>Represents a one value that can be assigned to the `System.Data.SqlTypes.SqlBoolean.ByteValue` property of an instance of the `System.Data.SqlTypes.SqlBoolean` structure.</summary>
  public static SqlBoolean One;

  /// <summary>Represents a true value that can be assigned to the `System.Data.SqlTypes.SqlBoolean.Value` property of an instance of the `System.Data.SqlTypes.SqlBoolean` structure.</summary>
  public static SqlBoolean True;

  /// <summary>Represents a zero value that can be assigned to the `System.Data.SqlTypes.SqlBoolean.ByteValue` property of an instance of the `System.Data.SqlTypes.SqlBoolean` structure.</summary>
  public static SqlBoolean Zero;

  /// <summary>Gets the value of the `System.Data.SqlTypes.SqlBoolean` structure as a byte.</summary>
  /// <returns>A byte representing the value of the `System.Data.SqlTypes.SqlBoolean` structure.</returns>
  public byte ByteValue { get; }

  /// <summary>Indicates whether the current `System.Data.SqlTypes.SqlBoolean.Value` is `System.Data.SqlTypes.SqlBoolean.False`.</summary>
  /// <returns>`true` if `Value` is `False`; otherwise, `false`.</returns>
  public bool IsFalse { get; }

  /// <summary>Indicates whether this `System.Data.SqlTypes.SqlBoolean` structure is null.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlBoolean` structure is null; otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets a value that indicates whether the current `System.Data.SqlTypes.SqlBoolean.Value` is `System.Data.SqlTypes.SqlBoolean.True`.</summary>
  /// <returns>`true` if `Value` is `true`; otherwise, `false`.</returns>
  public bool IsTrue { get; }

  /// <summary>Gets the `System.Data.SqlTypes.SqlBoolean` structure's value. This property is read-only.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The property is set to null.</exception>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlBoolean` is `System.Data.SqlTypes.SqlBoolean.True`; otherwise, `false`.</returns>
  public bool Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlBoolean` structure using the supplied Boolean value.</summary>
  /// <param name="value">The value for the new `System.Data.SqlTypes.SqlBoolean` structure; either `true` or `false`.</param>
  public SqlBoolean(bool value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlBoolean` structure using the specified integer value.</summary>
  /// <param name="value">The integer whose value is to be used for the new `System.Data.SqlTypes.SqlBoolean` structure.</param>
  public SqlBoolean(int value);

  /// <summary>Computes the bitwise AND operation of two specified `System.Data.SqlTypes.SqlBoolean` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>The result of the logical AND operation.</returns>
  public static SqlBoolean And(SqlBoolean x, SqlBoolean y);

  /// <summary>Compares this `System.Data.SqlTypes.SqlBoolean` object to the supplied `System.Data.SqlTypes.SqlBoolean` object and returns an indication of their relative values.</summary>
  /// <param name="value">A `System.Data.SqlTypes.SqlBoolean``System.Data.SqlTypes.SqlBoolean` object to compare, or a null reference (`Nothing` in Visual Basic).</param>
  /// <returns>A signed number that indicates the relative values of the instance and value. ``` Value`` Description```` A negative integer`` This instance is less than `value`.```` Zero`` This instance is equal to `value`.```` A positive integer`` This instance is greater than `value`, or `value` is a null reference (`Nothing` in Visual Basic).```</returns>
  public int CompareTo(SqlBoolean value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlBoolean` structure to a specified object and returns an indication of their relative values.</summary>
  /// <param name="value">An object to compare, or a null reference (`Nothing` in Visual Basic).</param>
  /// <returns>A signed number that indicates the relative values of the instance and value. ``` Value`` Description```` A negative integer`` This instance is less than `value`.```` Zero`` This instance is equal to `value`.```` A positive integer`` This instance is greater than `value`, or `value` is a null reference (`Nothing` in Visual Basic).```</returns>
  public int CompareTo(object value);

  /// <summary>Compares two `System.Data.SqlTypes.SqlBoolean` structures to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>`System.Data.SqlTypes.SqlBoolean.True` if the two instances are equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are not equal. If either instance of `System.Data.SqlTypes.SqlBoolean` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean Equals(SqlBoolean x, SqlBoolean y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlBoolean other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if object is an instance of `System.Data.SqlTypes.SqlBoolean` and the two are equal; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">A `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlBoolean` to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>`System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance; otherwise, `System.Data.SqlTypes.SqlBoolean.False`.</returns>
  public static SqlBoolean GreaterThan(SqlBoolean x, SqlBoolean y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlBoolean` to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>`System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance; otherwise, `false`.</returns>
  public static SqlBoolean GreaterThanOrEquals(SqlBoolean x, SqlBoolean y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlBoolean` to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>`System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance; otherwise, `System.Data.SqlTypes.SqlBoolean.False`.</returns>
  public static SqlBoolean LessThan(SqlBoolean x, SqlBoolean y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlBoolean` to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>`System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance; otherwise, `System.Data.SqlTypes.SqlBoolean.False`.</returns>
  public static SqlBoolean LessThanOrEquals(SqlBoolean x, SqlBoolean y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlBoolean` for equality.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>`System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlBoolean` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlBoolean x, SqlBoolean y);

  /// <summary>Performs a one's complement operation on the supplied `System.Data.SqlTypes.SqlBoolean` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>The one's complement of the supplied `System.Data.SqlTypes.SqlBoolean`.</returns>
  public static SqlBoolean OnesComplement(SqlBoolean x);

  /// <summary>Performs a bitwise OR operation on the two specified `System.Data.SqlTypes.SqlBoolean` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>A new `System.Data.SqlTypes.SqlBoolean` structure whose Value is the result of the bitwise OR operation.</returns>
  public static SqlBoolean Or(SqlBoolean x, SqlBoolean y);

  /// <summary>Converts the specified `System.String` representation of a logical value to its `System.Data.SqlTypes.SqlBoolean` equivalent.</summary>
  /// <param name="s">The `System.String` to be converted.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` structure that contains the parsed value.</returns>
  public static SqlBoolean Parse(string s);

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to `System.Data.SqlTypes.SqlByte`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlByte` structure whose value is 1 or 0. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals `true`, the new `System.Data.SqlTypes.SqlByte` structure's value is 1. Otherwise, the new `System.Data.SqlTypes.SqlByte` structure's value is 0.</returns>
  public SqlByte ToSqlByte();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to `System.Data.SqlTypes.SqlDecimal`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` structure whose value is 1 or 0. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals `true` then the new `System.Data.SqlTypes.SqlDecimal` structure's value is 1. Otherwise, the new `System.Data.SqlTypes.SqlDecimal` structure's value is 0.</returns>
  public SqlDecimal ToSqlDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to `System.Data.SqlTypes.SqlDouble`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDouble` structure whose value is 1 or 0. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals `true` then the new `System.Data.SqlTypes.SqlDouble` structure's value is 1. Otherwise, the new `System.Data.SqlTypes.SqlDouble` structure's value is 0.</returns>
  public SqlDouble ToSqlDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to `System.Data.SqlTypes.SqlInt16`.</summary>
  /// <returns>A new `SqlInt16` structure whose value is 1 or 0. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals `true` then the new `System.Data.SqlTypes.SqlInt16` structure's value is 1. Otherwise, the new `SqlInt16` structure's value is 0.</returns>
  public SqlInt16 ToSqlInt16();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to `System.Data.SqlTypes.SqlInt32`.</summary>
  /// <returns>A new `SqlInt32` structure whose value is 1 or 0. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals `true`, the new `System.Data.SqlTypes.SqlInt32` structure's value is 1. Otherwise, the new `SqlInt32` structure's value is 0.</returns>
  public SqlInt32 ToSqlInt32();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to `System.Data.SqlTypes.SqlInt64`.</summary>
  /// <returns>A new `SqlInt64` structure whose value is 1 or 0. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals `true`, the new `System.Data.SqlTypes.SqlInt64` structure's value is 1. Otherwise, the new `SqlInt64` structure's value is 0.</returns>
  public SqlInt64 ToSqlInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to `System.Data.SqlTypes.SqlMoney`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` structure whose value is 1 or 0. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals `true`, the new `System.Data.SqlTypes.SqlMoney` value is 1. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals `false`, the new `System.Data.SqlTypes.SqlMoney` value is 0. If `System.Data.SqlTypes.SqlBoolean` structure's value is neither 1 nor 0, the new `System.Data.SqlTypes.SqlMoney` value is `System.Data.SqlTypes.SqlMoney.Null`.</returns>
  public SqlMoney ToSqlMoney();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to `System.Data.SqlTypes.SqlSingle`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlSingle` structure whose value is 1 or 0. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals true, the new `System.Data.SqlTypes.SqlSingle` structure's value is 1; otherwise the new `System.Data.SqlTypes.SqlSingle` structure's value is 0.</returns>
  public SqlSingle ToSqlSingle();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlString` structure whose value is 1 or 0. If the `System.Data.SqlTypes.SqlBoolean` structure's value equals `true` then `System.Data.SqlTypes.SqlString` structure's value is 1. Otherwise, the new `System.Data.SqlTypes.SqlString` structure's value is 0.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts this `System.Data.SqlTypes.SqlBoolean` structure to a string.</summary>
  /// <returns>A string that contains the value of the `System.Data.SqlTypes.SqlBoolean`. If the value is null, the string will contain "null".</returns>
  public string ToString();

  /// <summary>Performs a bitwise exclusive-OR operation on the supplied parameters.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlBoolean` structure.</param>
  /// <returns>The result of the logical XOR operation.</returns>
  public static SqlBoolean Xor(SqlBoolean x, SqlBoolean y);
}
