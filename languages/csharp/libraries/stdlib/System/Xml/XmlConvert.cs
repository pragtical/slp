using System.Xml;

/// <summary>Encodes and decodes XML names, and provides methods for converting between common language runtime types and XML Schema definition language (XSD) types. When converting data types, the values returned are locale-independent.</summary>
public class XmlConvert {

  /// <summary>Initializes a new instance of the `System.Xml.XmlConvert` class.</summary>
  public XmlConvert();

  /// <summary>Decodes a name. This method does the reverse of the `System.Xml.XmlConvert.EncodeName(System.String)` and `System.Xml.XmlConvert.EncodeLocalName(System.String)` methods.</summary>
  /// <param name="name">The name to be transformed.</param>
  /// <returns>The decoded name.</returns>
  public static string DecodeName(string name);

  /// <summary>Converts the name to a valid XML local name.</summary>
  /// <param name="name">The name to be encoded.</param>
  /// <returns>The encoded name.</returns>
  public static string EncodeLocalName(string name);

  /// <summary>Converts the name to a valid XML name.</summary>
  /// <param name="name">A name to be translated.</param>
  /// <returns>The name with any invalid characters replaced by an escape string.</returns>
  public static string EncodeName(string name);

  /// <summary>Verifies the name is valid according to the XML specification.</summary>
  /// <param name="name">The name to be encoded.</param>
  /// <returns>The encoded name.</returns>
  public static string EncodeNmToken(string name);

  /// <summary>Checks whether the passed-in character is a valid non-colon character type.</summary>
  /// <param name="ch">The character to verify as a non-colon character.</param>
  /// <returns>`true` if the character is a valid non-colon character type; otherwise, `false`.</returns>
  public static bool IsNCNameChar(char ch);

  /// <summary>Returns the passed-in character instance if the character in the argument is a valid public id character, otherwise `null`.</summary>
  /// <param name="ch">`System.Char` object to validate.</param>
  /// <returns>The passed-in character if the character is a valid public id character, otherwise `null`.</returns>
  public static bool IsPublicIdChar(char ch);

  /// <summary>Checks if the passed-in character is a valid Start Name Character type.</summary>
  /// <param name="ch">The character to validate.</param>
  /// <returns>`true` if the character is a valid Start Name Character type; otherwise, `false`.</returns>
  public static bool IsStartNCNameChar(char ch);

  /// <summary>Checks if the passed-in character is a valid XML whitespace character.</summary>
  /// <param name="ch">The character to validate.</param>
  /// <returns>`true` if the passed in character is a valid XML whitespace character; otherwise, `false`.</returns>
  public static bool IsWhitespaceChar(char ch);

  /// <summary>Checks if the passed-in character is a valid XML character.</summary>
  /// <param name="ch">The character to validate.</param>
  /// <returns>`true` if the passed in character is a valid XML character; otherwise, `false`.</returns>
  public static bool IsXmlChar(char ch);

  /// <summary>Checks if the passed-in surrogate pair of characters is a valid XML character.</summary>
  /// <param name="lowChar">The surrogate character to validate.</param>
  /// <param name="highChar">The surrogate character to validate.</param>
  /// <returns>`true` if the passed in surrogate pair of characters is a valid XML character; otherwise, `false`.</returns>
  public static bool IsXmlSurrogatePair(char lowChar, char highChar);

  /// <summary>Converts the `System.String` to a `System.Boolean` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` does not represent a `Boolean` value.</exception>
  /// <returns>A `Boolean` value, that is, `true` or `false`.</returns>
  public static bool ToBoolean(string s);

  /// <summary>Converts the `System.String` to a `System.Byte` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Byte.MinValue` or greater than `System.Byte.MaxValue`.</exception>
  /// <returns>A `Byte` equivalent of the string.</returns>
  public static byte ToByte(string s);

  /// <summary>Converts the `System.String` to a `System.Char` equivalent.</summary>
  /// <param name="s">The string containing a single character to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">The value of the `s` parameter is `null`.</exception>
  /// <exception cref="T:System.FormatException">The `s` parameter contains more than one character.</exception>
  /// <returns>A `Char` representing the single character.</returns>
  public static char ToChar(string s);

  /// <summary>Converts the `System.String` to a `System.DateTime` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is an empty string or is not in the correct format.</exception>
  /// <returns>A `DateTime` equivalent of the string.</returns>
  public static DateTime ToDateTime(string s);

  /// <summary>Converts the `System.String` to a `System.DateTime` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <param name="format">The format structure to apply to the converted `DateTime`. Valid formats include "yyyy-MM-ddTHH:mm:sszzzzzz" and its subsets. The string is validated against this format.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` or `format` is String.Empty -or- `s` does not contain a date and time that corresponds to `format`.</exception>
  /// <returns>A `DateTime` equivalent of the string.</returns>
  public static DateTime ToDateTime(string s, string format);

  /// <summary>Converts the `System.String` to a `System.DateTime` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <param name="formats">An array containing the format structures to apply to the converted `DateTime`. Valid formats include "yyyy-MM-ddTHH:mm:sszzzzzz" and its subsets.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` or an element of `formats` is String.Empty -or- `s` does not contain a date and time that corresponds to any of the elements of `formats`.</exception>
  /// <returns>A `DateTime` equivalent of the string.</returns>
  public static DateTime ToDateTime(string s, string[] formats);

  /// <summary>Converts the `System.String` to a `System.DateTime` using the `System.Xml.XmlDateTimeSerializationMode` specified.</summary>
  /// <param name="s">The `System.String` value to convert.</param>
  /// <param name="dateTimeOption">One of the enumeration values that specify whether the date should be converted to local time or preserved as Coordinated Universal Time (UTC), if it is a UTC date.</param>
  /// <exception cref="T:System.NullReferenceException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`dateTimeOption` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is an empty string or is not in a valid format.</exception>
  /// <returns>A `System.DateTime` equivalent of the `System.String`.</returns>
  public static DateTime ToDateTime(string s, XmlDateTimeSerializationMode dateTimeOption);

  /// <summary>Converts the supplied `System.String` to a `System.DateTimeOffset` equivalent.</summary>
  /// <param name="s">The string to convert. The string must conform to a subset of the W3C Recommendation for the XML dateTime type. For more information, see the dateTime section of the XML Schema specification.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The argument passed to this method is outside the range of allowable values. For information about allowable values, see `System.DateTimeOffset`.</exception>
  /// <exception cref="T:System.FormatException">The argument passed to this method does not conform to a subset of the W3C Recommendations for the XML dateTime type. For more information, see the dateTime section of the XML Schema specification.</exception>
  /// <returns>The `System.DateTimeOffset` equivalent of the supplied string.</returns>
  public static DateTimeOffset ToDateTimeOffset(string s);

  /// <summary>Converts the supplied `System.String` to a `System.DateTimeOffset` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <param name="format">The format from which `s` is converted. The format parameter can be any subset of the W3C Recommendation for the XML dateTime type. (For more information, see the dateTime section of the XML Schema specification..) The string `s` is validated against this format.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` or `format` is an empty string or is not in the specified format.</exception>
  /// <returns>The `System.DateTimeOffset` equivalent of the supplied string.</returns>
  public static DateTimeOffset ToDateTimeOffset(string s, string format);

  /// <summary>Converts the supplied `System.String` to a `System.DateTimeOffset` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <param name="formats">An array of formats from which `s` can be converted. Each format in `formats` can be any subset of the W3C Recommendation for the XML dateTime type. (For more information, see the dateTime section of the XML Schema specification..) The string `s` is validated against one of these formats.</param>
  /// <returns>The `System.DateTimeOffset` equivalent of the supplied string.</returns>
  public static DateTimeOffset ToDateTimeOffset(string s, string[] formats);

  /// <summary>Converts the `System.String` to a `System.Decimal` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Decimal.MinValue` or greater than `System.Decimal.MaxValue`.</exception>
  /// <returns>A `Decimal` equivalent of the string.</returns>
  public static decimal ToDecimal(string s);

  /// <summary>Converts the `System.String` to a `System.Double` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Double.MinValue` or greater than `System.Double.MaxValue`.</exception>
  /// <returns>A `System.Double` equivalent of the string.</returns>
  public static double ToDouble(string s);

  /// <summary>Converts the `System.String` to a `System.Guid` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <returns>A `Guid` equivalent of the string.</returns>
  public static Guid ToGuid(string s);

  /// <summary>Converts the `System.String` to a `System.Int16` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Int16.MinValue` or greater than `System.Int16.MaxValue`.</exception>
  /// <returns>An `System.Int16` equivalent of the string.</returns>
  public static short ToInt16(string s);

  /// <summary>Converts the `System.String` to a `System.Int32` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Int32.MinValue` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>An `System.Int32` equivalent of the string.</returns>
  public static int ToInt32(string s);

  /// <summary>Converts the `System.String` to a `System.Int64` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Int64.MinValue` or greater than `System.Int64.MaxValue`.</exception>
  /// <returns>An `System.Int64` equivalent of the string.</returns>
  public static long ToInt64(string s);

  /// <summary>Converts the `System.String` to a `System.SByte` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.SByte.MinValue` or greater than `System.SByte.MaxValue`.</exception>
  /// <returns>An `SByte` equivalent of the string.</returns>
  public static sbyte ToSByte(string s);

  /// <summary>Converts the `System.String` to a `System.Single` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.Single.MinValue` or greater than `System.Single.MaxValue`.</exception>
  /// <returns>A `System.Single` equivalent of the string.</returns>
  public static float ToSingle(string s);

  /// <summary>Converts the `System.Boolean` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `Boolean`, that is, "true" or "false".</returns>
  public static string ToString(bool value);

  /// <summary>Converts the `System.Byte` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `Byte`.</returns>
  public static string ToString(byte value);

  /// <summary>Converts the `System.Char` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `Char`.</returns>
  public static string ToString(char value);

  /// <summary>Converts the `System.DateTime` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `DateTime` in the format yyyy-MM-ddTHH:mm:ss where 'T' is a constant literal.</returns>
  public static string ToString(DateTime value);

  /// <summary>Converts the `System.DateTime` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <param name="format">The format structure that defines how to display the converted string. Valid formats include "yyyy-MM-ddTHH:mm:sszzzzzz" and its subsets.</param>
  /// <returns>A string representation of the `DateTime` in the specified format.</returns>
  public static string ToString(DateTime value, string format);

  /// <summary>Converts the `System.DateTime` to a `System.String` using the `System.Xml.XmlDateTimeSerializationMode` specified.</summary>
  /// <param name="value">The `System.DateTime` value to convert.</param>
  /// <param name="dateTimeOption">One of the `System.Xml.XmlDateTimeSerializationMode` values that specify how to treat the `System.DateTime` value.</param>
  /// <exception cref="T:System.ArgumentException">The `dateTimeOption` value is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `value` or `dateTimeOption` value is `null`.</exception>
  /// <returns>A `System.String` equivalent of the `System.DateTime`.</returns>
  public static string ToString(DateTime value, XmlDateTimeSerializationMode dateTimeOption);

  /// <summary>Converts the supplied `System.DateTimeOffset` to a `System.String`.</summary>
  /// <param name="value">The `System.DateTimeOffset` to be converted.</param>
  /// <returns>A `System.String` representation of the supplied `System.DateTimeOffset`.</returns>
  public static string ToString(DateTimeOffset value);

  /// <summary>Converts the supplied `System.DateTimeOffset` to a `System.String` in the specified format.</summary>
  /// <param name="value">The `System.DateTimeOffset` to be converted.</param>
  /// <param name="format">The format to which `value` is converted. The format parameter can be any subset of the W3C Recommendation for the XML dateTime type. (For more information, see the dateTime section of the XML Schema specification..)</param>
  /// <returns>A `System.String` representation in the specified format of the supplied `System.DateTimeOffset`.</returns>
  public static string ToString(DateTimeOffset value, string format);

  /// <summary>Converts the `System.Decimal` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `Decimal`.</returns>
  public static string ToString(decimal value);

  /// <summary>Converts the `System.Double` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `System.Double`.</returns>
  public static string ToString(double value);

  /// <summary>Converts the `System.Guid` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `Guid`.</returns>
  public static string ToString(Guid value);

  /// <summary>Converts the `System.Int16` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `System.Int16`.</returns>
  public static string ToString(short value);

  /// <summary>Converts the `System.Int32` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `System.Int32`.</returns>
  public static string ToString(int value);

  /// <summary>Converts the `System.Int64` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `System.Int64`.</returns>
  public static string ToString(long value);

  /// <summary>Converts the `System.SByte` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `SByte`.</returns>
  public static string ToString(sbyte value);

  /// <summary>Converts the `System.Single` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `System.Single`.</returns>
  public static string ToString(float value);

  /// <summary>Converts the `System.TimeSpan` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `TimeSpan`.</returns>
  public static string ToString(TimeSpan value);

  /// <summary>Converts the `System.UInt16` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `System.UInt16`.</returns>
  public static string ToString(ushort value);

  /// <summary>Converts the `System.UInt32` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `System.UInt32`.</returns>
  public static string ToString(uint value);

  /// <summary>Converts the `System.UInt64` to a `System.String`.</summary>
  /// <param name="value">The value to convert.</param>
  /// <returns>A string representation of the `System.UInt64`.</returns>
  public static string ToString(ulong value);

  /// <summary>Converts the `System.String` to a `System.TimeSpan` equivalent.</summary>
  /// <param name="s">The string to convert. The string format must conform to the W3C XML Schema Part 2: Datatypes recommendation for duration.</param>
  /// <exception cref="T:System.FormatException">`s` is not in correct format to represent a `TimeSpan` value.</exception>
  /// <returns>A `TimeSpan` equivalent of the string.</returns>
  public static TimeSpan ToTimeSpan(string s);

  /// <summary>Converts the `System.String` to a `System.UInt16` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.UInt16.MinValue` or greater than `System.UInt16.MaxValue`.</exception>
  /// <returns>A `System.UInt16` equivalent of the string.</returns>
  public static ushort ToUInt16(string s);

  /// <summary>Converts the `System.String` to a `System.UInt32` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.UInt32.MinValue` or greater than `System.UInt32.MaxValue`.</exception>
  /// <returns>A `System.UInt32` equivalent of the string.</returns>
  public static uint ToUInt32(string s);

  /// <summary>Converts the `System.String` to a `System.UInt64` equivalent.</summary>
  /// <param name="s">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`s` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`s` is not in the correct format.</exception>
  /// <exception cref="T:System.OverflowException">`s` represents a number less than `System.UInt64.MinValue` or greater than `System.UInt64.MaxValue`.</exception>
  /// <returns>A `System.UInt64` equivalent of the string.</returns>
  public static ulong ToUInt64(string s);

  /// <summary>Verifies that the name is a valid name according to the W3C Extended Markup Language recommendation.</summary>
  /// <param name="name">The name to verify.</param>
  /// <exception cref="T:System.Xml.XmlException">`name` is not a valid XML name.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null` or String.Empty.</exception>
  /// <returns>The name, if it is a valid XML name.</returns>
  public static string VerifyName(string name);

  /// <summary>Verifies that the name is a valid `NCName` according to the W3C Extended Markup Language recommendation. An `NCName` is a name that cannot contain a colon.</summary>
  /// <param name="name">The name to verify.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.Xml.XmlException">`name` is not a valid non-colon name.</exception>
  /// <returns>The name, if it is a valid NCName.</returns>
  public static string VerifyNCName(string name);

  /// <summary>Verifies that the string is a valid NMTOKEN according to the W3C XML Schema Part2: Datatypes recommendation.</summary>
  /// <param name="name">The string you wish to verify.</param>
  /// <exception cref="T:System.Xml.XmlException">The string is not a valid name token.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The name token, if it is a valid NMTOKEN.</returns>
  public static string VerifyNMTOKEN(string name);

  /// <summary>Returns the passed in string instance if all the characters in the string argument are valid public id characters.</summary>
  /// <param name="publicId">`System.String` that contains the id to validate.</param>
  /// <returns>The passed-in string if all the characters in the argument are valid public id characters.</returns>
  public static string VerifyPublicId(string publicId);

  /// <summary>Verifies that the string is a valid token according to the W3C XML Schema Part2: Datatypes recommendation.</summary>
  /// <param name="token">The string value you wish to verify.</param>
  /// <exception cref="T:System.Xml.XmlException">The string value is not a valid token.</exception>
  /// <returns>The token, if it is a valid token.</returns>
  public static string VerifyTOKEN(string token);

  /// <summary>Returns the passed-in string instance if all the characters in the string argument are valid whitespace characters.</summary>
  /// <param name="content">`System.String` to verify.</param>
  /// <returns>The passed-in string instance if all the characters in the string argument are valid whitespace characters, otherwise `null`.</returns>
  public static string VerifyWhitespace(string content);

  /// <summary>Returns the passed-in string if all the characters and surrogate pair characters in the string argument are valid XML characters, otherwise an `XmlException` is thrown with information on the first invalid character encountered.</summary>
  /// <param name="content">`System.String` that contains characters to verify.</param>
  /// <returns>The passed-in string if all the characters and surrogate-pair characters in the string argument are valid XML characters, otherwise an `XmlException` is thrown with information on the first invalid character encountered.</returns>
  public static string VerifyXmlChars(string content);
}
