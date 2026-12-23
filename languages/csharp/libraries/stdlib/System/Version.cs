using System;

/// <summary>Represents the version number of an assembly, operating system, or the common language runtime. This class cannot be inherited.</summary>
public class Version {

  /// <summary>Gets the value of the build component of the version number for the current `System.Version` object.</summary>
  /// <returns>The build number, or -1 if the build number is undefined.</returns>
  public int Build { get; }

  /// <summary>Gets the value of the major component of the version number for the current `System.Version` object.</summary>
  /// <returns>The major version number.</returns>
  public int Major { get; }

  /// <summary>Gets the high 16 bits of the revision number.</summary>
  /// <returns>A 16-bit signed integer.</returns>
  public short MajorRevision { get; }

  /// <summary>Gets the value of the minor component of the version number for the current `System.Version` object.</summary>
  /// <returns>The minor version number.</returns>
  public int Minor { get; }

  /// <summary>Gets the low 16 bits of the revision number.</summary>
  /// <returns>A 16-bit signed integer.</returns>
  public short MinorRevision { get; }

  /// <summary>Gets the value of the revision component of the version number for the current `System.Version` object.</summary>
  /// <returns>The revision number, or -1 if the revision number is undefined.</returns>
  public int Revision { get; }

  /// <summary>Initializes a new instance of the `System.Version` class.</summary>
  public Version();

  /// <summary>Initializes a new instance of the `System.Version` class using the specified major and minor values.</summary>
  /// <param name="major">The major version number.</param>
  /// <param name="minor">The minor version number.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`major` or `minor` is less than zero.</exception>
  public Version(int major, int minor);

  /// <summary>Initializes a new instance of the `System.Version` class using the specified major, minor, and build values.</summary>
  /// <param name="major">The major version number.</param>
  /// <param name="minor">The minor version number.</param>
  /// <param name="build">The build number.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`major`, `minor`, or `build` is less than zero.</exception>
  public Version(int major, int minor, int build);

  /// <summary>Initializes a new instance of the `System.Version` class with the specified major, minor, build, and revision numbers.</summary>
  /// <param name="major">The major version number.</param>
  /// <param name="minor">The minor version number.</param>
  /// <param name="build">The build number.</param>
  /// <param name="revision">The revision number.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`major`, `minor`, `build`, or `revision` is less than zero.</exception>
  public Version(int major, int minor, int build, int revision);

  /// <summary>Initializes a new instance of the `System.Version` class using the specified string.</summary>
  /// <param name="version">A string containing the major, minor, build, and revision numbers, where each number is delimited with a period character ('.').</param>
  /// <exception cref="T:System.ArgumentException">`version` has fewer than two components or more than four components.</exception>
  /// <exception cref="T:System.ArgumentNullException">`version` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">A major, minor, build, or revision component is less than zero.</exception>
  /// <exception cref="T:System.FormatException">At least one component of `version` does not parse to an integer.</exception>
  /// <exception cref="T:System.OverflowException">At least one component of `version` represents a number greater than `System.Int32.MaxValue`.</exception>
  public Version(string version);

  /// <summary>Returns a new `System.Version` object whose value is the same as the current `System.Version` object.</summary>
  /// <returns>A new `System.Object` whose values are a copy of the current `System.Version` object.</returns>
  public object Clone();

  /// <summary>Compares the current `System.Version` object to a specified object and returns an indication of their relative values.</summary>
  /// <param name="version">An object to compare, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">`version` is not of type `System.Version`.</exception>
  /// <returns>A signed integer that indicates the relative values of the two objects, as shown in the following table. ``` Return value`` Meaning```` Less than zero`` The current `System.Version` object is a version before `version`.```` Zero`` The current `System.Version` object is the same version as `version`.```` Greater than zero`` The current `System.Version` object is a version subsequent to `version`, or `version` is `null`.```</returns>
  public int CompareTo(object version);

  /// <summary>Compares the current `System.Version` object to a specified `System.Version` object and returns an indication of their relative values.</summary>
  /// <param name="value">A `System.Version` object to compare to the current `System.Version` object, or `null`.</param>
  /// <returns>A signed integer that indicates the relative values of the two objects, as shown in the following table. ``` Return value`` Meaning```` Less than zero`` The current `System.Version` object is a version before `value`.```` Zero`` The current `System.Version` object is the same version as `value`.```` Greater than zero`` The current `System.Version` object is a version subsequent to `value`, or `value` is `null`.```</returns>
  public int CompareTo(Version value);

  /// <summary>Returns a value indicating whether the current `System.Version` object is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with the current `System.Version` object, or `null`.</param>
  /// <returns>`true` if the current `System.Version` object and `obj` are both `System.Version` objects, and every component of the current `System.Version` object matches the corresponding component of `obj`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value indicating whether the current `System.Version` object and a specified `System.Version` object represent the same value.</summary>
  /// <param name="obj">A `System.Version` object to compare to the current `System.Version` object, or `null`.</param>
  /// <returns>`true` if every component of the current `System.Version` object matches the corresponding component of the `obj` parameter; otherwise, `false`.</returns>
  public bool Equals(Version obj);

  /// <summary>Returns a hash code for the current `System.Version` object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Converts the specified read-only span of UTF-8 characters that represents a version number to an equivalent Version object.</summary>
  /// <param name="utf8Text">A read-only span of UTF-8 characters that contains a version number to convert.</param>
  /// <exception cref="T:System.ArgumentException">`utf8Text` has fewer than two or more than four version components.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">At least one component in `utf8Text` is less than zero.</exception>
  /// <exception cref="T:System.FormatException">At least one component in `utf8Text` is not an integer.</exception>
  /// <exception cref="T:System.OverflowException">At least one component in `utf8Text` represents a number that is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>An object that is equivalent to the version number specified in the `utf8Text` parameter.</returns>
  public static Version Parse(ReadOnlySpan<byte> utf8Text);

  /// <summary>Converts the specified read-only span of characters that represents a version number to an equivalent `System.Version` object.</summary>
  /// <param name="input">A read-only span of characters that contains a version number to convert.</param>
  /// <exception cref="T:System.ArgumentException">`input` has fewer than two or more than four version components.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">At least one component in `input` is less than zero.</exception>
  /// <exception cref="T:System.FormatException">At least one component in `input` is not an integer.</exception>
  /// <exception cref="T:System.OverflowException">At least one component in `input` represents a number that is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>An object that is equivalent to the version number specified in the `input` parameter.</returns>
  public static Version Parse(ReadOnlySpan<char> input);

  /// <summary>Converts the string representation of a version number to an equivalent `System.Version` object.</summary>
  /// <param name="input">A string that contains a version number to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`input` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`input` has fewer than two or more than four version components.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">At least one component in `input` is less than zero.</exception>
  /// <exception cref="T:System.FormatException">At least one component in `input` is not an integer.</exception>
  /// <exception cref="T:System.OverflowException">At least one component in `input` represents a number that is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>An object that is equivalent to the version number specified in the `input` parameter.</returns>
  public static Version Parse(string input);

  /// <summary>Converts the value of the current `System.Version` object to its equivalent `System.String` representation.</summary>
  /// <returns>The `System.String` representation of the values of the major, minor, build, and revision components of the current `System.Version` object, as depicted in the following format. Each component is separated by a period character ('.'). Square brackets ('[' and ']') indicate a component that will not appear in the return value if the component is not defined: major.minor[.build[.revision]] For example, if you create a `System.Version` object using the constructor `Version(1,1)`, the returned string is "1.1". If you create a `System.Version` object using the constructor `Version(1,3,4,2)`, the returned string is "1.3.4.2".</returns>
  public string ToString();

  /// <summary>Converts the value of the current `System.Version` object to its equivalent `System.String` representation. A specified count indicates the number of components to return.</summary>
  /// <param name="fieldCount">The number of components to return. The `fieldCount` ranges from 0 to 4.</param>
  /// <exception cref="T:System.ArgumentException">`fieldCount` is less than 0, or more than 4. -or- `fieldCount` is more than the number of components defined in the current `System.Version` object.</exception>
  /// <returns>The `System.String` representation of the values of the major, minor, build, and revision components of the current `System.Version` object, each separated by a period character ('.'). The `fieldCount` parameter determines how many components are returned. ``` fieldCount`` Return Value```` 0`` An empty string ("").```` 1`` major```` 2`` major.minor```` 3`` major.minor.build```` 4`` major.minor.build.revision``` For example, if you create `System.Version` object using the constructor `Version(1,3,5)`, `ToString(2)` returns "1.3" and `ToString(4)` throws an exception.</returns>
  public string ToString(int fieldCount);

  /// <summary>Tries to format this version instance into a span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of UTF-8 bytes.</param>
  /// <param name="fieldCount">The number of components to return. This value ranges from 0 to 4.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, int fieldCount, out int bytesWritten);

  /// <summary>Tries to format this version instance into a span of bytes.</summary>
  /// <param name="utf8Destination">The span in which to write this instance's value formatted as a span of UTF-8 bytes.</param>
  /// <param name="bytesWritten">When this method returns, contains the number of bytes that were written in `utf8Destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<byte> utf8Destination, out int bytesWritten);

  /// <summary>Tries to format this version instance into a span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="fieldCount">The number of components to return. This value ranges from 0 to 4.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, int fieldCount, out int charsWritten);

  /// <summary>Tries to format this version instance into a span of characters.</summary>
  /// <param name="destination">The span in which to write this instance's value formatted as a span of characters.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters that were written in `destination`.</param>
  /// <returns>`true` if the formatting was successful; otherwise, `false`.</returns>
  public bool TryFormat(Span<char> destination, out int charsWritten);

  /// <summary>Tries to convert the UTF-8 representation of a version number to an equivalent Version object, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="utf8Text">The span of UTF-8 characters to parse.</param>
  /// <param name="result">When this method returns, contains the Version equivalent of the number that is contained in `utf8Text`, if the conversion succeeded. If `utf8Text` is empty, or if the conversion fails, result is `null` when the method returns.</param>
  /// <returns>`true` if the `utf8Text` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<byte> utf8Text, out Version result);

  /// <summary>Tries to convert the specified read-only span of characters representing a version number to an equivalent `System.Version` object, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="input">A read-only span of characters that contains a version number to convert.</param>
  /// <param name="result">When this method returns, contains the `System.Version` equivalent of the number that is contained in `input`, if the conversion succeeded. If `input` is `null`, `System.String.Empty`, or if the conversion fails, `result` is `null` when the method returns.</param>
  /// <returns>`true` if the `input` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> input, out Version result);

  /// <summary>Tries to convert the string representation of a version number to an equivalent `System.Version` object, and returns a value that indicates whether the conversion succeeded.</summary>
  /// <param name="input">A string that contains a version number to convert.</param>
  /// <param name="result">When this method returns, contains the `System.Version` equivalent of the number that is contained in `input`, if the conversion succeeded. If `input` is `null`, `System.String.Empty`, or if the conversion fails, `result` is `null` when the method returns.</param>
  /// <returns>`true` if the `input` parameter was converted successfully; otherwise, `false`.</returns>
  public static bool TryParse(string input, out Version result);
}
