using System;

/// <summary>Represents a string comparison operation that uses specific case and culture-based or ordinal comparison rules.</summary>
public class StringComparer {

  /// <summary>Gets a `System.StringComparer` object that performs a case-sensitive string comparison using the word comparison rules of the current culture.</summary>
  /// <returns>A new `System.StringComparer` object.</returns>
  public static StringComparer CurrentCulture { get; }

  /// <summary>Gets a `System.StringComparer` object that performs case-insensitive string comparisons using the word comparison rules of the current culture.</summary>
  /// <returns>A new object for string comparison.</returns>
  public static StringComparer CurrentCultureIgnoreCase { get; }

  /// <summary>Gets a `System.StringComparer` object that performs a case-sensitive string comparison using the word comparison rules of the invariant culture.</summary>
  /// <returns>A new `System.StringComparer` object.</returns>
  public static StringComparer InvariantCulture { get; }

  /// <summary>Gets a `System.StringComparer` object that performs a case-insensitive string comparison using the word comparison rules of the invariant culture.</summary>
  /// <returns>A new `System.StringComparer` object.</returns>
  public static StringComparer InvariantCultureIgnoreCase { get; }

  /// <summary>Gets a `System.StringComparer` object that performs a case-sensitive ordinal string comparison.</summary>
  /// <returns>A `System.StringComparer` object.</returns>
  public static StringComparer Ordinal { get; }

  /// <summary>Gets a `System.StringComparer` object that performs a case-insensitive ordinal string comparison.</summary>
  /// <returns>A `System.StringComparer` object.</returns>
  public static StringComparer OrdinalIgnoreCase { get; }

  /// <summary>When overridden in a derived class, compares two objects and returns an indication of their relative sort order.</summary>
  /// <param name="x">An object to compare to `y`.</param>
  /// <param name="y">An object to compare to `x`.</param>
  /// <exception cref="T:System.ArgumentException">Neither `x` nor `y` is a `System.String` object, and neither `x` nor `y` implements the `System.IComparable` interface.</exception>
  /// <returns>A signed integer that indicates the relative values of `x` and `y`, as shown in the following table. ``` Value`` Meaning```` Less than zero```x` precedes `y` in the sort order, or `x` is `null` and `y` is not `null`.```` Zero```x` is equal to `y`, or `x` and `y` are both `null`.```` Greater than zero```x` follows `y` in the sort order, or `y` is `null` and `x` is not `null`.```</returns>
  public int Compare(object x, object y);

  /// <summary>When overridden in a derived class, compares two strings and returns an indication of their relative sort order.</summary>
  /// <param name="x">A string to compare to `y`.</param>
  /// <param name="y">A string to compare to `x`.</param>
  /// <returns>A signed integer that indicates the relative values of `x` and `y`, as shown in the following table. ``` Value`` Meaning```` Less than zero```x` precedes `y` in the sort order, or `x` is `null` and `y` is not `null`.```` Zero```x` is equal to `y`, or `x` and `y` are both `null`.```` Greater than zero```x` follows `y` in the sort order, or `y` is `null` and `x` is not `null`.```</returns>
  public int Compare(string x, string y);

  /// <summary>Creates a `System.StringComparer` object that compares strings according to the rules of a specified culture.</summary>
  /// <param name="culture">A culture whose linguistic rules are used to perform a string comparison.</param>
  /// <param name="ignoreCase">`true` to specify that comparison operations be case-insensitive; `false` to specify that comparison operations be case-sensitive.</param>
  /// <exception cref="T:System.ArgumentNullException">`culture` is `null`.</exception>
  /// <returns>A new `System.StringComparer` object that performs string comparisons according to the comparison rules used by the `culture` parameter and the case rule specified by the `ignoreCase` parameter.</returns>
  public static StringComparer Create(CultureInfo culture, bool ignoreCase);

  /// <summary>Creates a `System.StringComparer` object that compares strings according to the rules of a specified culture and string options.</summary>
  /// <param name="culture">A culture whose linguistic rules are used to perform a string comparison.</param>
  /// <param name="options">A bitwise combination of the `System.Globalization.CompareOptions` values.</param>
  /// <exception cref="T:System.ArgumentNullException">`culture` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` has invalid flags.</exception>
  /// <returns>A new `System.StringComparer` object that performs string comparisons according to the comparison rules used by the `culture` parameter and the specified `options`.</returns>
  public static StringComparer Create(CultureInfo culture, CompareOptions options);

  /// <summary>When overridden in a derived class, indicates whether two objects are equal.</summary>
  /// <param name="x">An object to compare to `y`.</param>
  /// <param name="y">An object to compare to `x`.</param>
  /// <returns>`true` if `x` and `y` refer to the same object, or `x` and `y` are both the same type of object and those objects are equal, or both `x` and `y` are `null`; otherwise, `false`.</returns>
  public bool Equals(object x, object y);

  /// <summary>When overridden in a derived class, indicates whether two strings are equal.</summary>
  /// <param name="x">A string to compare to `y`.</param>
  /// <param name="y">A string to compare to `x`.</param>
  /// <returns>`true` if `x` and `y` refer to the same object, or `x` and `y` are equal, or `x` and `y` are `null`; otherwise, `false`.</returns>
  public bool Equals(string x, string y);

  /// <summary>Converts the specified `System.StringComparison` instance to a `System.StringComparer` instance.</summary>
  /// <param name="comparisonType">A string comparer instance to convert.</param>
  /// <exception cref="T:System.ArgumentException">The specified string comparison is not supported.</exception>
  /// <returns>A `System.StringComparer` instance representing the equivalent value of the specified `System.StringComparison` instance.</returns>
  public static StringComparer FromComparison(StringComparison comparisonType);

  /// <summary>When overridden in a derived class, gets the hash code for the specified object.</summary>
  /// <param name="obj">An object.</param>
  /// <exception cref="T:System.ArgumentException">Not enough memory is available to allocate the buffer that is required to compute the hash code.</exception>
  /// <exception cref="T:System.ArgumentNullException">`obj` is `null`.</exception>
  /// <returns>A 32-bit signed hash code calculated from the value of the `obj` parameter.</returns>
  public int GetHashCode(object obj);

  /// <summary>When overridden in a derived class, gets the hash code for the specified string.</summary>
  /// <param name="obj">A string.</param>
  /// <exception cref="T:System.ArgumentException">Not enough memory is available to allocate the buffer that is required to compute the hash code.</exception>
  /// <exception cref="T:System.ArgumentNullException">`obj` is `null`.</exception>
  /// <returns>A 32-bit signed hash code calculated from the value of the `obj` parameter.</returns>
  public int GetHashCode(string obj);

  /// <summary>Determines whether the specified `System.Collections.Generic.IEqualityComparer` is a well-known culture-aware string comparer.</summary>
  /// <param name="comparer">The comparer to query.</param>
  /// <param name="compareInfo">When this method returns, contains a value indicating which `System.Globalization.CompareInfo` was used to create `comparer`. Set to `null` if this method returns `false`.</param>
  /// <param name="compareOptions">When this method returns, contains a value indicating which `System.Globalization.CompareOptions` was used to create `comparer`. Set to `System.Globalization.CompareOptions.None` if this method returns `false`.</param>
  /// <returns>`true` if `comparer` is a well-known culture-aware string comparer; otherwise, `false`.</returns>
  public static bool IsWellKnownCultureAwareComparer(IEqualityComparer<string> comparer, out CompareInfo compareInfo, out CompareOptions compareOptions);

  /// <summary>Determines whether the specified `System.Collections.Generic.IEqualityComparer` is a well-known ordinal string comparer.</summary>
  /// <param name="comparer">The comparer to query.</param>
  /// <param name="ignoreCase">When this method returns, contains a value stating whether `comparer` is case-insensitive. Set to `false` if this method returns `false`.</param>
  /// <returns>`true` if `comparer` is a well-known ordinal string comparer; otherwise, `false`.</returns>
  public static bool IsWellKnownOrdinalComparer(IEqualityComparer<string> comparer, out bool ignoreCase);
}
