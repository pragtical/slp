using System.Data.SqlTypes;

/// <summary>Represents the date and time data ranging in value from January 1, 1753 to December 31, 9999 to an accuracy of 3.33 milliseconds to be stored in or retrieved from a database. The `System.Data.SqlTypes.SqlDateTime` structure has a different underlying data structure from its corresponding .NET type, `System.DateTime`, which can represent any time between 12:00:00 AM 1/1/0001 and 11:59:59 PM 12/31/9999, to the accuracy of 100 nanoseconds. `System.Data.SqlTypes.SqlDateTime` actually stores the relative difference to 00:00:00 AM 1/1/1900. Therefore, a conversion from "00:00:00 AM 1/1/1900" to an integer will return 0.</summary>
public struct SqlDateTime {

  /// <summary>Represents the maximum valid date value for a `System.Data.SqlTypes.SqlDateTime` structure.</summary>
  public static SqlDateTime MaxValue;

  /// <summary>Represents the minimum valid date value for a `System.Data.SqlTypes.SqlDateTime` structure.</summary>
  public static SqlDateTime MinValue;

  /// <summary>Represents a `System.DBNull` that can be assigned to this instance of the `System.Data.SqlTypes.SqlDateTime` structure.</summary>
  public static SqlDateTime Null;

  /// <summary>A constant whose value is the number of ticks equivalent to one hour.</summary>
  public static int SQLTicksPerHour;

  /// <summary>A constant whose value is the number of ticks equivalent to one minute.</summary>
  public static int SQLTicksPerMinute;

  /// <summary>A constant whose value is the number of ticks equivalent to one second.</summary>
  public static int SQLTicksPerSecond;

  /// <summary>Gets the number of ticks representing the date of this `System.Data.SqlTypes.SqlDateTime` structure.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The exception that is thrown when the `Value` property of a `System.Data.SqlTypes` structure is set to null.</exception>
  /// <returns>The number of ticks representing the date that is contained in the `System.Data.SqlTypes.SqlDateTime.Value` property of this `System.Data.SqlTypes.SqlDateTime` structure.</returns>
  public int DayTicks { get; }

  /// <summary>Indicates whether this `System.Data.SqlTypes.SqlDateTime` structure is null.</summary>
  /// <returns>`true` if null. Otherwise, `false`.</returns>
  public bool IsNull { get; }

  /// <summary>Gets the number of ticks representing the time of this `System.Data.SqlTypes.SqlDateTime` structure.</summary>
  /// <returns>The number of ticks representing the time of this `System.Data.SqlTypes.SqlDateTime` structure.</returns>
  public int TimeTicks { get; }

  /// <summary>Gets the value of the `System.Data.SqlTypes.SqlDateTime` structure. This property is read-only.</summary>
  /// <exception cref="T:System.Data.SqlTypes.SqlNullValueException">The exception that is thrown when the `Value` property of a `System.Data.SqlTypes` structure is set to null.</exception>
  /// <returns>The value of this `System.Data.SqlTypes.SqlDateTime` structure.</returns>
  public DateTime Value { get; }

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDateTime` structure using the specified `System.DateTime` value.</summary>
  /// <param name="value">A `DateTime` structure.</param>
  public SqlDateTime(DateTime value);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDateTime` structure using the supplied parameters.</summary>
  /// <param name="dayTicks">An integer value that represents the date as ticks.</param>
  /// <param name="timeTicks">An integer value that represents the time as ticks.</param>
  public SqlDateTime(int dayTicks, int timeTicks);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDateTime` structure using the supplied parameters to initialize the year, month, day.</summary>
  /// <param name="year">An integer representing the year of the of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="month">An integer value representing the month of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="day">An integer value representing the day number of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  public SqlDateTime(int year, int month, int day);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDateTime` structure using the supplied parameters to initialize the year, month, day, hour, minute, and second of the new structure.</summary>
  /// <param name="year">An integer value representing the year of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="month">An integer value representing the month of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="day">An integer value representing the day of the month of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="hour">An integer value representing the hour of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="minute">An integer value representing the minute of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="second">An integer value representing the second of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  public SqlDateTime(int year, int month, int day, int hour, int minute, int second);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDateTime` structure using the supplied parameters to initialize the year, month, day, hour, minute, second, and millisecond of the new structure.</summary>
  /// <param name="year">An integer value representing the year of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="month">An integer value representing the month of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="day">An integer value representing the day of the month of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="hour">An integer value representing the hour of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="minute">An integer value representing the minute of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="second">An integer value representing the second of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="millisecond">An double value representing the millisecond of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  public SqlDateTime(int year, int month, int day, int hour, int minute, int second, double millisecond);

  /// <summary>Initializes a new instance of the `System.Data.SqlTypes.SqlDateTime` structure using the supplied parameters to initialize the year, month, day, hour, minute, second, and microsecond of the new structure.</summary>
  /// <param name="year">An integer value representing the year of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="month">An integer value representing the month of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="day">An integer value representing the day of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="hour">An integer value representing the hour of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="minute">An integer value representing the minute of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="second">An integer value representing the second of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="bilisecond">An integer value representing the microsecond (thousandths of a millisecond) of the new `System.Data.SqlTypes.SqlDateTime` structure.</param>
  public SqlDateTime(int year, int month, int day, int hour, int minute, int second, int bilisecond);

  /// <summary>Adds a `System.Data.SqlTypes.SqlDateTime` to the specified `TimeSpan`.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDateTime` value.</param>
  /// <param name="t">A `Timespan` value.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDateTime` value.</returns>
  public static SqlDateTime Add(SqlDateTime x, TimeSpan t);

  /// <summary>Compares this `System.Data.SqlTypes.SqlDateTime` structure to the supplied `System.Data.SqlTypes.SqlDateTime` structure and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Data.SqlTypes.SqlDateTime` structure to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than `System.Data.SqlTypes.SqlDateTime`.```` Zero`` This instance is the same as `System.Data.SqlTypes.SqlDateTime`.```` Greater than zero`` This instance is greater than `System.Data.SqlTypes.SqlDateTime` -or- `System.Data.SqlTypes.SqlDateTime` is a null reference (`Nothing` in Visual Basic)```</returns>
  public int CompareTo(SqlDateTime value);

  /// <summary>Compares this `System.Data.SqlTypes.SqlDateTime` structure to the supplied `System.Object` and returns an indication of their relative values.</summary>
  /// <param name="value">The `System.Object` to be compared.</param>
  /// <returns>A signed number that indicates the relative values of the instance and the object. ``` Return value`` Condition```` Less than zero`` This instance is less than the object.```` Zero`` This instance is the same as the object.```` Greater than zero`` This instance is greater than the object -or- The object is a null reference (`Nothing` as Visual Basic).```</returns>
  public int CompareTo(object value);

  /// <summary>Performs a logical comparison of two `System.Data.SqlTypes.SqlDateTime` structures to determine whether they are equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <returns>`true` if the two values are equal. Otherwise, `false`.</returns>
  public static SqlBoolean Equals(SqlDateTime x, SqlDateTime y);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(SqlDateTime other);

  /// <summary>Compares the supplied object parameter to the `System.Data.SqlTypes.SqlDateTime.Value` property of the `System.Data.SqlTypes.SqlDateTime` object.</summary>
  /// <param name="value">The object to be compared.</param>
  /// <returns>`true` if the object is an instance of `System.Data.SqlTypes.SqlDateTime` and the two are equal; otherwise `false`.</returns>
  public bool Equals(object value);

  /// <summary>Gets the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the XML Schema definition language (XSD) of the specified `System.Xml.Schema.XmlSchemaSet`.</summary>
  /// <param name="schemaSet">A `System.Xml.Schema.XmlSchemaSet`.</param>
  /// <returns>A `string` value that indicates the XSD of the specified `System.Xml.Schema.XmlSchemaSet`.</returns>
  public static XmlQualifiedName GetXsdType(XmlSchemaSet schemaSet);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlDateTime` to determine whether the first is greater than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDateTime` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThan(SqlDateTime x, SqlDateTime y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlDateTime` to determine whether the first is greater than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is greater than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDateTime` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean GreaterThanOrEqual(SqlDateTime x, SqlDateTime y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlDateTime` to determine whether the first is less than the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDateTime` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThan(SqlDateTime x, SqlDateTime y);

  /// <summary>Compares two instances of `System.Data.SqlTypes.SqlDateTime` to determine whether the first is less than or equal to the second.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the first instance is less than or equal to the second instance. Otherwise, `System.Data.SqlTypes.SqlBoolean.False`. If either instance of `System.Data.SqlTypes.SqlDateTime` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean LessThanOrEqual(SqlDateTime x, SqlDateTime y);

  /// <summary>Performs a logical comparison of two instances of `System.Data.SqlTypes.SqlDateTime` to determine whether they are not equal.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <param name="y">A `System.Data.SqlTypes.SqlDateTime` structure.</param>
  /// <returns>A `System.Data.SqlTypes.SqlBoolean` that is `System.Data.SqlTypes.SqlBoolean.True` if the two instances are not equal or `System.Data.SqlTypes.SqlBoolean.False` if the two instances are equal. If either instance of `System.Data.SqlTypes.SqlDateTime` is null, the `System.Data.SqlTypes.SqlBoolean.Value` of the `System.Data.SqlTypes.SqlBoolean` will be `System.Data.SqlTypes.SqlBoolean.Null`.</returns>
  public static SqlBoolean NotEquals(SqlDateTime x, SqlDateTime y);

  /// <summary>Converts the specified `System.String` representation of a date and time to its `System.Data.SqlTypes.SqlDateTime` equivalent.</summary>
  /// <param name="s">The `string` to be parsed.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDateTime` structure equal to the date and time represented by the specified `string`.</returns>
  public static SqlDateTime Parse(string s);

  /// <summary>Subtracts the specified `Timespan` from this `System.Data.SqlTypes.SqlDateTime` instance.</summary>
  /// <param name="x">A `System.Data.SqlTypes.SqlDateTime` value.</param>
  /// <param name="t">A `Timespan` value.</param>
  /// <returns>A `System.Data.SqlTypes.SqlDateTime` value.</returns>
  public static SqlDateTime Subtract(SqlDateTime x, TimeSpan t);

  /// <summary>Converts this `System.Data.SqlTypes.SqlDateTime` structure to `System.Data.SqlTypes.SqlString`.</summary>
  /// <returns>A `SqlString` structure whose value is a string representing the date and time that is contained in this `System.Data.SqlTypes.SqlDateTime` structure.</returns>
  public SqlString ToSqlString();

  /// <summary>Converts this `System.Data.SqlTypes.SqlDateTime` structure to a `System.String`.</summary>
  /// <returns>A `String` representing the `System.Data.SqlTypes.SqlDateTime.Value` property of this `System.Data.SqlTypes.SqlDateTime` structure.</returns>
  public string ToString();
}
