using System.Collections;

/// <summary>Compares two objects for equivalence, ignoring the case of strings.</summary>
public class CaseInsensitiveComparer {

  /// <summary>Gets an instance of `System.Collections.CaseInsensitiveComparer` that is associated with the `System.Threading.Thread.CurrentCulture` of the current thread and that is always available.</summary>
  /// <returns>An instance of `System.Collections.CaseInsensitiveComparer` that is associated with the `System.Threading.Thread.CurrentCulture` of the current thread.</returns>
  public static CaseInsensitiveComparer Default { get; }

  /// <summary>Gets an instance of `System.Collections.CaseInsensitiveComparer` that is associated with `System.Globalization.CultureInfo.InvariantCulture` and that is always available.</summary>
  /// <returns>An instance of `System.Collections.CaseInsensitiveComparer` that is associated with `System.Globalization.CultureInfo.InvariantCulture`.</returns>
  public static CaseInsensitiveComparer DefaultInvariant { get; }

  /// <summary>Initializes a new instance of the `System.Collections.CaseInsensitiveComparer` class using the `System.Threading.Thread.CurrentCulture` of the current thread.</summary>
  public CaseInsensitiveComparer();

  /// <summary>Initializes a new instance of the `System.Collections.CaseInsensitiveComparer` class using the specified `System.Globalization.CultureInfo`.</summary>
  /// <param name="culture">The `System.Globalization.CultureInfo` to use for the new `System.Collections.CaseInsensitiveComparer`.</param>
  /// <exception cref="T:System.ArgumentNullException">`culture` is `null`.</exception>
  public CaseInsensitiveComparer(CultureInfo culture);

  /// <summary>Performs a case-insensitive comparison of two objects of the same type and returns a value indicating whether one is less than, equal to, or greater than the other.</summary>
  /// <param name="a">The first object to compare.</param>
  /// <param name="b">The second object to compare.</param>
  /// <exception cref="T:System.ArgumentException">Neither `a` nor `b` implements the `System.IComparable` interface. -or- `a` and `b` are of different types.</exception>
  /// <returns>A signed integer that indicates the relative values of `a` and `b`, as shown in the following table. ``` Value`` Meaning```` Less than zero```a` is less than `b`, with casing ignored.```` Zero```a` equals `b`, with casing ignored.```` Greater than zero```a` is greater than `b`, with casing ignored.```</returns>
  public int Compare(object a, object b);
}
