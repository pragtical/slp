using System;

/// <summary>Represents a globally unique identifier (GUID).</summary>
public struct Guid {

  /// <summary>A read-only instance of the `System.Guid` structure whose value is all zeros.</summary>
  public static Guid Empty;

  /// <summary>Gets a `System.Guid` where all bits are set.</summary>
  /// <returns>A GUID with a value of FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF.</returns>
  public static Guid AllBitsSet { get; }

  /// <summary>Gets the value of the variant field for the `System.Guid`.</summary>
  public int Variant { get; }

  /// <summary>Gets the value of the version field for the `System.Guid`.</summary>
  public int Version { get; }

  /// <summary>Initializes a new instance of the `System.Guid` structure by using the specified array of bytes.</summary>
  /// <param name="b">A 16-element byte array containing values with which to initialize the GUID.</param>
  /// <exception cref="T:System.ArgumentNullException">`b` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`b` is not 16 bytes long.</exception>
  public Guid(byte[] b);

  /// <summary>Initializes a new instance of the `System.Guid` structure by using the specified integers and bytes.</summary>
  /// <param name="a">The first 4 bytes of the GUID.</param>
  /// <param name="b">The next 2 bytes of the GUID.</param>
  /// <param name="c">The next 2 bytes of the GUID.</param>
  /// <param name="d">The next byte of the GUID.</param>
  /// <param name="e">The next byte of the GUID.</param>
  /// <param name="f">The next byte of the GUID.</param>
  /// <param name="g">The next byte of the GUID.</param>
  /// <param name="h">The next byte of the GUID.</param>
  /// <param name="i">The next byte of the GUID.</param>
  /// <param name="j">The next byte of the GUID.</param>
  /// <param name="k">The next byte of the GUID.</param>
  public Guid(int a, short b, short c, byte d, byte e, byte f, byte g, byte h, byte i, byte j, byte k);

  /// <summary>Initializes a new instance of the `System.Guid` structure by using the specified integers and byte array.</summary>
  /// <param name="a">The first 4 bytes of the GUID.</param>
  /// <param name="b">The next 2 bytes of the GUID.</param>
  /// <param name="c">The next 2 bytes of the GUID.</param>
  /// <param name="d">The remaining 8 bytes of the GUID.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`d` is not 8 bytes long.</exception>
  public Guid(int a, short b, short c, byte[] d);

  /// <summary>Initializes a new instance of the `System.Guid` structure by using the value represented by the specified read-only span of bytes.</summary>
  /// <param name="b">A read-only span containing the bytes representing the GUID. The span must be exactly 16 bytes long.</param>
  /// <exception cref="T:System.ArgumentException">The span must be exactly 16 bytes long.</exception>
  public Guid(ReadOnlySpan<byte> b);

  /// <summary>Call `new Guid(b, bigEndian)`.</summary>
  public Guid(ReadOnlySpan<byte> b, bool bigEndian);

  /// <summary>Initializes a new instance of the `System.Guid` structure by using the value represented by the specified string.</summary>
  /// <param name="g">A string that contains a GUID in one of the following formats ("d" represents a hexadecimal digit whose case is ignored): 32 contiguous hexadecimal digits: dddddddddddddddddddddddddddddddd -or- Groups of 8, 4, 4, 4, and 12 hexadecimal digits with hyphens between the groups. The entire GUID can optionally be enclosed in matching braces or parentheses: dddddddd-dddd-dddd-dddd-dddddddddddd -or- {dddddddd-dddd-dddd-dddd-dddddddddddd} -or- (dddddddd-dddd-dddd-dddd-dddddddddddd) -or- Groups of 8, 4, and 4 hexadecimal digits, and a subset of eight groups of 2 hexadecimal digits, with each group prefixed by "0x" or "0X", and separated by commas. The entire GUID, as well as the subset, is enclosed in matching braces: {0xdddddddd, 0xdddd, 0xdddd,{0xdd,0xdd,0xdd,0xdd,0xdd,0xdd,0xdd,0xdd}} All braces, commas, and "0x" prefixes are required. All embedded spaces are ignored. All leading zeros in a group are ignored. The hexadecimal digits shown in a group are the maximum number of meaningful hexadecimal digits that can appear in that group. You can specify from 1 to the number of hexadecimal digits shown for a group. The specified digits are assumed to be the low-order digits of the group.</param>
  /// <exception cref="T:System.ArgumentNullException">`g` is `null`.</exception>
  /// <exception cref="T:System.FormatException">The format of `g` is invalid.</exception>
  /// <exception cref="T:System.OverflowException">The format of `g` is invalid.</exception>
  public Guid(string g);

  /// <summary>Initializes a new instance of the `System.Guid` structure by using the specified unsigned integers and bytes.</summary>
  /// <param name="a">The first 4 bytes of the GUID.</param>
  /// <param name="b">The next 2 bytes of the GUID.</param>
  /// <param name="c">The next 2 bytes of the GUID.</param>
  /// <param name="d">The next byte of the GUID.</param>
  /// <param name="e">The next byte of the GUID.</param>
  /// <param name="f">The next byte of the GUID.</param>
  /// <param name="g">The next byte of the GUID.</param>
  /// <param name="h">The next byte of the GUID.</param>
  /// <param name="i">The next byte of the GUID.</param>
  /// <param name="j">The next byte of the GUID.</param>
  /// <param name="k">The next byte of the GUID.</param>
  public Guid(uint a, ushort b, ushort c, byte d, byte e, byte f, byte g, byte h, byte i, byte j, byte k);

  /// <summary>Compares this instance to a specified `System.Guid` object and returns an indication of their relative values.</summary>
  /// <param name="value">An object to compare to this instance.</param>
  /// <returns>A signed number indicating the relative values of this instance and `value`. ``` Return value`` Description```` A negative integer`` This instance is less than `value`.```` Zero`` This instance is equal to `value`.```` A positive integer`` This instance is greater than `value`.```</returns>
  public int CompareTo(Guid value);

  /// <summary>Compares this instance to a specified object and returns an indication of their relative values.</summary>
  /// <param name="value">An object to compare, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`value` is not a `System.Guid`.</exception>
  /// <returns>A signed number indicating the relative values of this instance and `value`. ``` Return value`` Description```` A negative integer`` This instance is less than `value`.```` Zero`` This instance is equal to `value`.```` A positive integer`` This instance is greater than `value`, or `value` is `null`.```</returns>
  public int CompareTo(object value);

  /// <summary>Creates a new `System.Guid` according to RFC 9562, following the Version 7 format.</summary>
  /// <returns>A new `System.Guid` according to RFC 9562, following the Version 7 format.</returns>
  public static Guid CreateVersion7();

  /// <summary>Creates a new `System.Guid` according to RFC 9562, following the Version 7 format.</summary>
  /// <param name="timestamp">The date-time offset used to determine the Unix Epoch timestamp.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timestamp` represents an offset prior to `System.DateTimeOffset.UnixEpoch`.</exception>
  /// <returns>A new `System.Guid` according to RFC 9562, following the Version 7 format.</returns>
  public static Guid CreateVersion7(DateTimeOffset timestamp);

  /// <summary>Returns a value indicating whether this instance and a specified `System.Guid` object represent the same value.</summary>
  /// <param name="g">An object to compare to this instance.</param>
  /// <returns>`true` if `g` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(Guid g);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="o">The object to compare with this instance.</param>
  /// <returns>`true` if `o` is a `System.Guid` that has the same value as this instance; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Initializes a new instance of the `System.Guid` structure.</summary>
  /// <returns>A new GUID object.</returns>
  public static Guid NewGuid();

  /// <summary>Call `Guid.Parse(utf8Text)` to obtain a `Guid` value.</summary>
  public static Guid Parse(ReadOnlySpan<byte> utf8Text);

  /// <summary>Parses a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <returns>The result of parsing `utf8Text`.</returns>
  public static Guid Parse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider);

  /// <summary>Converts a read-only character span that represents a GUID to the equivalent `System.Guid` structure.</summary>
  /// <param name="input">A read-only span containing the bytes representing a GUID.</param>
  /// <exception cref="T:System.FormatException">`input` is not in a recognized format. -or- After trimming, the length of the read-only character span is 0.</exception>
  /// <returns>A structure that contains the value that was parsed.</returns>
  public static Guid Parse(ReadOnlySpan<char> input);

  /// <summary>Parses a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static Guid Parse(ReadOnlySpan<char> s, IFormatProvider provider);

  /// <summary>Converts the string representation of a GUID to the equivalent `System.Guid` structure.</summary>
  /// <param name="input">The string to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` is not in a recognized format.</exception>
  /// <returns>A structure that contains the value that was parsed.</returns>
  public static Guid Parse(string input);

  /// <summary>Parses a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <returns>The result of parsing `s`.</returns>
  public static Guid Parse(string s, IFormatProvider provider);

  /// <summary>Converts the character span representation of a GUID to the equivalent `System.Guid` structure, provided that the string is in the specified format.</summary>
  /// <param name="input">A read-only span containing the characters representing the GUID to convert.</param>
  /// <param name="format">A read-only span of characters representing one of the following specifiers that indicates the exact format to use when interpreting `input`: "N", "D", "B", "P", or "X".</param>
  /// <returns>A structure that contains the value that was parsed.</returns>
  public static Guid ParseExact(ReadOnlySpan<char> input, ReadOnlySpan<char> format);

  /// <summary>Converts the string representation of a GUID to the equivalent `System.Guid` structure, provided that the string is in the specified format.</summary>
  /// <param name="input">The GUID to convert.</param>
  /// <param name="format">One of the following specifiers that indicates the exact format to use when interpreting `input`: "N", "D", "B", "P", or "X".</param>
  /// <exception cref="T:System.ArgumentNullException">`input` or `format` is `null`.</exception>
  /// <exception cref="T:System.FormatException">`input` is not in the format specified by `format`.</exception>
  /// <returns>A structure that contains the value that was parsed.</returns>
  public static Guid ParseExact(string input, string format);

  /// <summary>Returns a 16-element byte array that contains the value of this instance.</summary>
  /// <returns>A 16-element byte array.</returns>
  public byte[] ToByteArray();

  /// <summary>Call `ToByteArray(bigEndian)` to obtain a `byte[]` value.</summary>
  public byte[] ToByteArray(bool bigEndian);

  /// <summary>Returns a string representation of the value of this instance in registry format.</summary>
  /// <returns>The value of this `System.Guid`, formatted by using the "D" format specifier as follows: `xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx` where the value of the GUID is represented as a series of lowercase hexadecimal digits in groups of 8, 4, 4, 4, and 12 digits and separated by hyphens. An example of a return value is "382c74c3-721d-4f34-80e5-57657b6cbc27". To convert the hexadecimal digits from a through f to uppercase, call the `System.String.ToUpper` method on the returned string.</returns>
  public string ToString();

  /// <summary>Returns a string representation of the value of this `System.Guid` instance, according to the provided format specifier.</summary>
  /// <param name="format">A single format specifier that indicates how to format the value of this `System.Guid`. The `format` parameter can be "N", "D", "B", "P", or "X". If `format` is `null` or an empty string (""), "D" is used.</param>
  /// <exception cref="T:System.FormatException">The value of `format` is not `null`, an empty string (""), "N", "D", "B", "P", or "X".</exception>
  /// <returns>The value of this `System.Guid`, represented as a series of lowercase hexadecimal digits in the specified format.</returns>
  public string ToString(string format);

  /// <summary>Returns a string representation of the value of this instance of the `System.Guid` class, according to the provided format specifier and culture-specific format information.</summary>
  /// <param name="format">A single format specifier that indicates how to format the value of this `System.Guid`. The `format` parameter can be "N", "D", "B", "P", or "X". If `format` is `null` or an empty string (""), "D" is used.</param>
  /// <param name="provider">(Reserved) An object that supplies culture-specific formatting information.</param>
  /// <exception cref="T:System.FormatException">The value of `format` is not `null`, an empty string (""), "N", "D", "B", "P", or "X".</exception>
  /// <returns>The value of this `System.Guid`, represented as a series of lowercase hexadecimal digits in the specified format.</returns>
  public string ToString(string format, IFormatProvider provider);

  /// <summary>Call `TryFormat(utf8Destination, bytesWritten, format)` to obtain a `bool` value.</summary>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten, ReadOnlySpan<char> format = default);

  /// <summary>Tries to format the current GUID instance into the provided character span.</summary>
  /// <param name="destination">The span in which to write the GUID as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters written into the span.</param>
  /// <param name="format">A read-only span containing the character representing one of the following specifiers that indicates the exact format to use when interpreting the current GUID instance: "N", "D", "B", "P", or "X".</param>
  /// <returns>`true` if the formatting operation was successful; `false` otherwise.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten, ReadOnlySpan<char> format = default);

  /// <summary>Call `Guid.TryParse(utf8Text, result)` to obtain a `bool` value.</summary>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out Guid result);

  /// <summary>Tries to parse a span of UTF-8 characters into a value.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `utf8Text`.</param>
  /// <param name="result">On return, contains the result of successfully parsing `utf8Text` or an undefined value on failure.</param>
  /// <returns>`true` if `utf8Text` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, IFormatProvider provider, out Guid result);

  /// <summary>Converts the specified read-only span of characters containing the representation of a GUID to the equivalent `System.Guid` structure.</summary>
  /// <param name="input">A span containing the characters representing the GUID to convert.</param>
  /// <param name="result">When this method returns, contains the parsed value. If the method returns `true`, `result` contains a valid `System.Guid`. If the method returns `false`, `result` equals `System.Guid.Empty`.</param>
  /// <returns>`true` if the parse operation was successful; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> input, out Guid result);

  /// <summary>Tries to parse a span of characters into a value.</summary>
  /// <param name="s">The span of characters to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s`, or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> s, IFormatProvider provider, out Guid result);

  /// <summary>Converts the string representation of a GUID to the equivalent `System.Guid` structure.</summary>
  /// <param name="input">A string containing the GUID to convert.</param>
  /// <param name="result">When this method returns, contains the parsed value. If the method returns `true`, `result` contains a valid `System.Guid`. If the method returns `false`, `result` equals `System.Guid.Empty`.</param>
  /// <returns>`true` if the parse operation was successful; otherwise, `false`.</returns>
  public static bool TryParse(string input, out Guid result);

  /// <summary>Tries to parse a string into a value.</summary>
  /// <param name="s">The string to parse.</param>
  /// <param name="provider">An object that provides culture-specific formatting information about `s`.</param>
  /// <param name="result">When this method returns, contains the result of successfully parsing `s` or an undefined value on failure.</param>
  /// <returns>`true` if `s` was successfully parsed; otherwise, `false`.</returns>
  public static bool TryParse(string s, IFormatProvider provider, out Guid result);

  /// <summary>Converts span of characters representing the GUID to the equivalent `System.Guid` structure, provided that the string is in the specified format.</summary>
  /// <param name="input">A read-only span containing the characters representing the GUID to convert.</param>
  /// <param name="format">A read-only span containing a character representing one of the following specifiers that indicates the exact format to use when interpreting `input`: "N", "D", "B", "P", or "X".</param>
  /// <param name="result">When this method returns, contains the parsed value. If the method returns `true`, `result` contains a valid `System.Guid`. If the method returns `false`, `result` equals `System.Guid.Empty`.</param>
  /// <returns>`true` if the parse operation was successful; otherwise, `false`.</returns>
  public static bool TryParseExact(ReadOnlySpan<char> input, ReadOnlySpan<char> format, out Guid result);

  /// <summary>Converts the string representation of a GUID to the equivalent `System.Guid` structure, provided that the string is in the specified format.</summary>
  /// <param name="input">The GUID to convert.</param>
  /// <param name="format">One of the following specifiers that indicates the exact format to use when interpreting `input`: "N", "D", "B", "P", or "X".</param>
  /// <param name="result">When this method returns, contains the parsed value. If the method returns `true`, `result` contains a valid `System.Guid`. If the method returns `false`, `result` equals `System.Guid.Empty`.</param>
  /// <returns>`true` if the parse operation was successful; otherwise, `false`.</returns>
  public static bool TryParseExact(string input, string format, out Guid result);

  /// <summary>Tries to write the current GUID instance into a span of bytes.</summary>
  /// <param name="destination">When this method returns, the GUID as a span of bytes.</param>
  /// <returns>`true` if the GUID is successfully written to the specified span; `false` otherwise.</returns>
  public bool TryWriteBytes(Span<byte> destination);

  /// <summary>Call `TryWriteBytes(destination, bigEndian, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryWriteBytes(Span<byte> destination, bool bigEndian, out int bytesWritten);
}
