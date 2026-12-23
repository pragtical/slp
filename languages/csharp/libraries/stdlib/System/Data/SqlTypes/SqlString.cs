using System.Data.SqlTypes;

/// <summary>Represents a variable-length stream of characters to be stored in or retrieved from the database. `System.Data.SqlTypes.SqlString` has a different underlying data structure from its corresponding .NET `System.String` data type.</summary>
public struct SqlString {

  /// <summary>Specifies that sorts should be based on a characters numeric value instead of its alphabetical value.</summary>
  public static int BinarySort;

  /// <summary>Specifies that sorts should be based on a character's numeric value instead of its alphabetical value.</summary>
  public static int BinarySort2;

  /// <summary>Specifies that `System.Data.SqlTypes.SqlString` comparisons should ignore case.</summary>
  public static int IgnoreCase;

  /// <summary>Specifies that the string comparison must ignore the Kana type.</summary>
  public static int IgnoreKanaType;

  /// <summary>Specifies that the string comparison must ignore non-space combining characters, such as diacritics.</summary>
  public static int IgnoreNonSpace;

  /// <summary>Specifies that the string comparison must ignore the character width.</summary>
  public static int IgnoreWidth;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlString` structure.</summary>
  public static SqlString Null;

  /// <summary>Gets the `System.Globalization.CompareInfo` object that defines how string comparisons should be performed for this `System.Data.SqlTypes.SqlString` structure.</summary>
  /// <returns>A `CompareInfo` object that defines string comparison for this `System.Data.SqlTypes.SqlString` structure.</returns>
  public CompareInfo CompareInfo { get; }

  /// <summary>Gets the `System.Globalization.CultureInfo` structure that represents information about the culture of this `System.Data.SqlTypes.SqlString` object.</summary>
  /// <returns>A `System.Globalization.CultureInfo` structure that describes information about the culture of this SqlString structure including the names of the culture, the writing system, and the calendar used, and also access to culture-specific objects that provide methods for common operations, such as formatting dates and sorting strings.</returns>
  public CultureInfo CultureInfo { get; }

  /// <summary>Indicates whether this `System.Data.SqlTypes.SqlString` structure is null.</summary>
  /// <returns>`true` if `System.Data.SqlTypes.SqlString.Value` is `System.Data.SqlTypes.SqlString.Null`. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Specifies the geographical locale and language for the `System.Data.SqlTypes.SqlString` structure.</summary>
  /// <returns>The locale id for the string stored in the `System.Data.SqlTypes.SqlString.Value` property.</returns>
  public int LCID { get; }

  /// <summary>A combination of one or more of the `System.Data.SqlTypes.SqlCompareOptions` enumeration values that represent the way in which this `System.Data.SqlTypes.SqlString` should be compared to other `System.Data.SqlTypes.SqlString` structures.</summary>
  /// <returns>A value specifying how this `System.Data.SqlTypes.SqlString` should be compared to other `System.Data.SqlTypes.SqlString` structures.</returns>
  public SqlCompareOptions SqlCompareOptions { get; }

  /// <summary>Gets the string that is stored in this `System.Data.SqlTypes.SqlString` structure. This property is read-only.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The value of the string is `System.Data.SqlTypes.SqlString.Null`.</exception>
  /// <returns>The string that is stored.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlString` structure using the specified locale id, compare options, and data.</summary>
  /// <param name="lcid">Specifies the geographical locale and language for the new `System.Data.SqlTypes.SqlString` structure.</param>
  /// <param name="compareOptions">Specifies the compare options for the new `System.Data.SqlTypes.SqlString` structure.</param>
  /// <param name="data">The data array to store.</param>
  public SqlString(int lcid, SqlCompareOptions compareOptions, byte[] data);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlString` class.</summary>
  /// <param name="lcid">Specifies the geographical locale and language for the new `System.Data.SqlTypes.SqlString` structure.</param>
  /// <param name="compareOptions">Specifies the compare options for the new `System.Data.SqlTypes.SqlString` structure.</param>
  /// <param name="data">The data array to store.</param>
  /// <param name="fUnicode">`true` if Unicode encoded. Otherwise, `false`.</param>
  public SqlString(int lcid, SqlCompareOptions compareOptions, byte[] data, bool fUnicode);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlString` class.</summary>
  /// <param name="lcid">Specifies the geographical locale and language for the new `System.Data.SqlTypes.SqlString` structure.</param>
  /// <param name="compareOptions">Specifies the compare options for the new `System.Data.SqlTypes.SqlString` structure.</param>
  /// <param name="data">The data array to store.</param>
  /// <param name="index">The starting index within the array.</param>
  /// <param name="count">The number of characters from index to copy.</param>
  public SqlString(int lcid, SqlCompareOptions compareOptions, byte[] data, int index, int count);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlString` class.</summary>
  /// <param name="lcid">Specifies the geographical locale and language for the new `System.Data.SqlTypes.SqlString` structure.</param>
  /// <param name="compareOptions">Specifies the compare options for the new `System.Data.SqlTypes.SqlString` structure.</param>
  /// <param name="data">The data array to store.</param>
  /// <param name="index">The starting index within the array.</param>
  /// <param name="count">The number of characters from index to copy.</param>
  /// <param name="fUnicode">`true` if Unicode encoded. Otherwise, `false`.</param>
  public SqlString(int lcid, SqlCompareOptions compareOptions, byte[] data, int index, int count, bool fUnicode);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlString` structure using the specified string.</summary>
  /// <param name="data">The string to store.</param>
  public SqlString(string data);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlString` structure using the specified string and locale id values.</summary>
  /// <param name="data">The string to store.</param>
  /// <param name="lcid">Specifies the geographical locale and language for the new `System.Data.SqlTypes.SqlString` structure.</param>
  public SqlString(string data, int lcid);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlString` structure using the specified string, locale id, and compare option values.</summary>
  /// <param name="data">The string to store.</param>
  /// <param name="lcid">Specifies the geographical locale and language for the new `System.Data.SqlTypes.SqlString` structure.</param>
  /// <param name="compareOptions">Specifies the compare options for the new `System.Data.SqlTypes.SqlString` structure.</param>
  public SqlString(string data, int lcid, SqlCompareOptions compareOptions);

  /// <summary>Concatenates two specified `System.Data.SqlTypes.SqlString` values to create a new `System.Data.SqlTypes.SqlString` structure.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlString`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlString`.</param>
  /// <returns>A `System.Data.SqlTypes.SqlString` that is the concatenated value of `x` and `y`.</returns>
  public static SqlString Add(SqlString x, SqlString y);

  /// <summary>Creates a copy of this `System.Data.SqlTypes.SqlString` object.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlString` object in which all property values are the same as the original.</returns>
  public SqlString Clone();

  /// <summary>Gets the `System.Globalization.CompareOptions` enumeration equivalent of the specified `System.Data.SqlTypes.SqlCompareOptions` value.</summary>
  /// <param name="compareOptions">A `System.Data.SqlTypes.SqlCompareOptions` value that describes the comparison options for this `System.Data.SqlTypes.SqlString` structure.</param>
  /// <returns>A `CompareOptions` value that corresponds to the `SqlCompareOptions` for this `System.Data.SqlTypes.SqlString` structure.</returns>
  public static CompareOptions CompareOptionsFromSqlCompareOptions(SqlCompareOptions compareOptions);

  /// <summary>Compares this `System.Data.SqlTypes.SqlString` instance to the supplied `System.Data.SqlTypes.SqlString` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlString` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic).```</returns>
  public int CompareTo(SqlString value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlString` object to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return Value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(object value);

  /// <summary>Concatenates the two specified `System.Data.SqlTypes.SqlString` structures.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlString`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlString`.</param>
  /// <returns>A `System.Data.SqlTypes.SqlString` that contains the newly concatenated value representing the contents of the two `System.Data.SqlTypes.SqlString` parameters.</returns>
  public static SqlString Concat(SqlString x, SqlString y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlString` operands to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlString`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlString`.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`. If either instance is null, then the `SqlString` will be null.</returns>
  public static SqlBoolean Equals(SqlString x, SqlString y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlString other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlString.Value` property of the `System.Data.SqlTypes.SqlString` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if the object is an instance of `System.Data.SqlTypes.SqlString` and the two are equal; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Gets the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets an array of bytes, that contains the contents of the `System.Data.SqlTypes.SqlString` in ANSI format.</summary>
  /// <returns>An byte array, that contains the contents of the `System.Data.SqlTypes.SqlString` in ANSI format.</returns>
  public byte[] GetNonUnicodeBytes();

  /// <summary>Gets an array of bytes, that contains the contents of the `System.Data.SqlTypes.SqlString` in Unicode format.</summary>
  /// <returns>An byte array, that contains the contents of the `System.Data.SqlTypes.SqlString` in Unicode format.</returns>
  public byte[] GetUnicodeBytes();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">A `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlString` operands to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlString`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlString`.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlString` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlString x, SqlString y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlString` operands to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlString`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlString`.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlString` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlString x, SqlString y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlString` operands to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlString`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlString`.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlString` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlString x, SqlString y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlString` operands to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlString`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlString`.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlString` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlString x, SqlString y);

  /// <summary>Performs a logical comparison of the two `System.Data.SqlTypes.SqlString` operands to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlString`.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlString`.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlString` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlString x, SqlString y);

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlBoolean`.</summary>
  /// <returns>`true` if the `System.Data.SqlTypes.SqlString.Value` is non-zero; `false` if zero; otherwise Null.</returns>
  public SqlBoolean ToSqlBoolean();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlByte`.</summary>
  /// <returns>A new `SqlByte` structure whose `System.Data.SqlTypes.SqlByte.Value` equals the number represented by this `System.Data.SqlTypes.SqlString` structure.</returns>
  public SqlByte ToSqlByte();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlDateTime`.</summary>
  /// <returns>A new `SqlDateTime` structure that contains the date value represented by this `System.Data.SqlTypes.SqlString`.</returns>
  public SqlDateTime ToSqlDateTime();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlDecimal`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDecimal` that contains the value of this `System.Data.SqlTypes.SqlString`.</returns>
  public SqlDecimal ToSqlDecimal();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlDouble`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlDouble` that is equal to the numeric value of this `System.Data.SqlTypes.SqlString`.</returns>
  public SqlDouble ToSqlDouble();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlGuid`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlGuid` structure whose `System.Data.SqlTypes.SqlGuid.Value` is the `Guid` represented by this `System.Data.SqlTypes.SqlString` structure.</returns>
  public SqlGuid ToSqlGuid();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlInt16`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt16` that is equal to the numeric value of this `System.Data.SqlTypes.SqlString`.</returns>
  public SqlInt16 ToSqlInt16();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlInt32`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt32` that is equal to the numeric value of this `System.Data.SqlTypes.SqlString`.</returns>
  public SqlInt32 ToSqlInt32();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlInt64`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlInt64` that is equal to the numeric value of this `System.Data.SqlTypes.SqlString`.</returns>
  public SqlInt64 ToSqlInt64();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlMoney`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlMoney` that is equal to the numeric value of this `System.Data.SqlTypes.SqlString`.</returns>
  public SqlMoney ToSqlMoney();

  /// <summary>Converts this `System.Data.SqlTypes.SqlString` structure to `System.Data.SqlTypes.SqlSingle`.</summary>
  /// <returns>A new `System.Data.SqlTypes.SqlSingle` that is equal to the numeric value of this `System.Data.SqlTypes.SqlString`.</returns>
  public SqlSingle ToSqlSingle();

  /// <summary>Converts a `System.Data.SqlTypes.SqlString` object to a `System.String`.</summary>
  /// <returns>A `System.String` with the same value as this `System.Data.SqlTypes.SqlString` structure.</returns>
  public string ToString();
}
