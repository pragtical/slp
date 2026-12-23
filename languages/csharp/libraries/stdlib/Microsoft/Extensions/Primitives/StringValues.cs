using Microsoft.Extensions.Primitives;

/// <summary>Represents zero/null, one, or many strings in an efficient way.</summary>
public struct StringValues {

  /// <summary>A readonly instance of the `Microsoft.Extensions.Primitives.StringValues` struct whose value is an empty string array.</summary>
  public static StringValues Empty;

  /// <summary>Gets the number of `System.String` elements contained in this `Microsoft.Extensions.Primitives.StringValues`.</summary>
  public int Count { get; }

  /// <summary>Gets the `System.String` at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get.</param>
  public string Item { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Primitives.StringValues` structure using the specified string.</summary>
  /// <param name="value">A string value or `null`.</param>
  public StringValues(string value);

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Primitives.StringValues` structure using the specified array of strings.</summary>
  /// <param name="values">A string array.</param>
  public StringValues(string[] values);

  /// <summary>Concatenates two specified instances of `Microsoft.Extensions.Primitives.StringValues`.</summary>
  /// <param name="values1">The first `Microsoft.Extensions.Primitives.StringValues` to concatenate.</param>
  /// <param name="values2">The second `Microsoft.Extensions.Primitives.StringValues` to concatenate.</param>
  /// <returns>The concatenation of `values1` and `values2`.</returns>
  public static StringValues Concat(StringValues values1, StringValues values2);

  /// <summary>Concatenates specified instance of `Microsoft.Extensions.Primitives.StringValues` with specified `System.String`.</summary>
  /// <param name="values">The `Microsoft.Extensions.Primitives.StringValues` to concatenate.</param>
  /// <param name="value">The `System.String` to concatenate.</param>
  /// <returns>The concatenation of `values` and `value`.</returns>
  public static StringValues Concat(in StringValues values, string value);

  /// <summary>Concatenates specified instance of `System.String` with specified `Microsoft.Extensions.Primitives.StringValues`.</summary>
  /// <param name="value">The `System.String` to concatenate.</param>
  /// <param name="values">The `Microsoft.Extensions.Primitives.StringValues` to concatenate.</param>
  /// <returns>The concatenation of `values` and `values`.</returns>
  public static StringValues Concat(string value, in StringValues values);

  /// <summary>Determines whether this instance and another specified `Microsoft.Extensions.Primitives.StringValues` object have the same values.</summary>
  /// <param name="other">The string to compare to this instance.</param>
  /// <returns>`true` if the value of `other` is the same as the value of this instance; otherwise, `false`.</returns>
  public bool Equals(StringValues other);

  /// <summary>Determines whether two specified `Microsoft.Extensions.Primitives.StringValues` objects have the same values in the same order.</summary>
  /// <param name="left">The first `Microsoft.Extensions.Primitives.StringValues` to compare.</param>
  /// <param name="right">The second `Microsoft.Extensions.Primitives.StringValues` to compare.</param>
  /// <returns>`true` if the value of `left` is the same as the value of `right`; otherwise, `false`.</returns>
  public static bool Equals(StringValues left, StringValues right);

  /// <summary>Determines whether the specified `Microsoft.Extensions.Primitives.StringValues` and `System.String` objects have the same values.</summary>
  /// <param name="left">The `Microsoft.Extensions.Primitives.StringValues` to compare.</param>
  /// <param name="right">The `System.String` to compare.</param>
  /// <returns>`true` if the value of `left` is the same as the value of `right`; otherwise, `false`. If `right` is `null`, the method returns `false`.</returns>
  public static bool Equals(StringValues left, string right);

  /// <summary>Determines whether the specified `Microsoft.Extensions.Primitives.StringValues` and string array objects have the same values.</summary>
  /// <param name="left">The `Microsoft.Extensions.Primitives.StringValues` to compare.</param>
  /// <param name="right">The string array to compare.</param>
  /// <returns>`true` if the value of `left` is the same as the value of `right`; otherwise, `false`.</returns>
  public static bool Equals(StringValues left, string[] right);

  /// <summary>Determines whether this instance and a specified object have the same value.</summary>
  /// <param name="obj">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `obj`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether this instance and a specified `System.String`, have the same value.</summary>
  /// <param name="other">The `System.String` to compare to this instance.</param>
  /// <returns>`true` if the value of `other` is the same as this instance; otherwise, `false`. If `other` is `null`, returns `false`.</returns>
  public bool Equals(string other);

  /// <summary>Determines whether the specified `System.String` and `Microsoft.Extensions.Primitives.StringValues` objects have the same values.</summary>
  /// <param name="left">The `System.String` to compare.</param>
  /// <param name="right">The `Microsoft.Extensions.Primitives.StringValues` to compare.</param>
  /// <returns>`true` if the value of `left` is the same as the value of `right`; otherwise, `false`. If `left` is `null`, the method returns `false`.</returns>
  public static bool Equals(string left, StringValues right);

  /// <summary>Determines whether this instance and a specified string array have the same values.</summary>
  /// <param name="other">The string array to compare to this instance.</param>
  /// <returns>`true` if the value of `other` is the same as this instance; otherwise, `false`.</returns>
  public bool Equals(string[] other);

  /// <summary>Determines whether the specified string array and `Microsoft.Extensions.Primitives.StringValues` objects have the same values.</summary>
  /// <param name="left">The string array to compare.</param>
  /// <param name="right">The `Microsoft.Extensions.Primitives.StringValues` to compare.</param>
  /// <returns>`true` if the value of `left` is the same as the value of `right`; otherwise, `false`.</returns>
  public static bool Equals(string[] left, StringValues right);

  /// <summary>Retrieves an object that can iterate through the individual strings in this `Microsoft.Extensions.Primitives.StringValues`.</summary>
  /// <returns>An enumerator that can be used to iterate through the `Microsoft.Extensions.Primitives.StringValues`.</returns>
  public Enumerator GetEnumerator();

  /// <summary>Returns a hash code for this instance.</summary>
  /// <returns>A hash code for this instance, suitable for use in hashing algorithms and data structures like a hash table.</returns>
  public int GetHashCode();

  /// <summary>Indicates whether the specified `Microsoft.Extensions.Primitives.StringValues` contains no string values.</summary>
  /// <param name="value">The `Microsoft.Extensions.Primitives.StringValues` to test.</param>
  /// <returns>`true` if `value` contains a single `null` or empty string or an empty array; otherwise, `false`.</returns>
  public static bool IsNullOrEmpty(StringValues value);

  /// <summary>Creates a string array from the current `Microsoft.Extensions.Primitives.StringValues` object.</summary>
  /// <returns>A string array represented by this instance.</returns>
  public string[] ToArray();

  /// <summary>Converts the value of the current `Microsoft.Extensions.Primitives.StringValues` object to its equivalent string representation, with multiple values joined as a comma separated string.</summary>
  /// <returns>A string representation of the value of the current `Microsoft.Extensions.Primitives.StringValues` object.</returns>
  public string ToString();

  /// <summary>Enumerates the string values of a `Microsoft.Extensions.Primitives.StringValues`.</summary>
  public struct Enumerator {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    public string Current { get; }

    /// <summary>Instantiates an `Microsoft.Extensions.Primitives.StringValues.Enumerator` using a `Microsoft.Extensions.Primitives.StringValues`.</summary>
    /// <param name="values">The `Microsoft.Extensions.Primitives.StringValues` to enumerate.</param>
    public Enumerator(ref StringValues values);

    /// <summary>Releases all resources used by the `Microsoft.Extensions.Primitives.StringValues.Enumerator`.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `Microsoft.Extensions.Primitives.StringValues`.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the `Microsoft.Extensions.Primitives.StringValues`.</returns>
    public bool MoveNext();
  }
}
