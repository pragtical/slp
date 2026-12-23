using Microsoft.Extensions.Primitives;

/// <summary>Compares two `Microsoft.Extensions.Primitives.StringSegment` objects.</summary>
public class StringSegmentComparer {

  /// <summary>Gets a `Microsoft.Extensions.Primitives.StringSegmentComparer` object that performs a case-sensitive ordinal `Microsoft.Extensions.Primitives.StringSegment` comparison.</summary>
  public static StringSegmentComparer Ordinal { get; }

  /// <summary>Gets a `Microsoft.Extensions.Primitives.StringSegmentComparer` object that performs a case-insensitive ordinal `Microsoft.Extensions.Primitives.StringSegment` comparison.</summary>
  public static StringSegmentComparer OrdinalIgnoreCase { get; }

  /// <summary>Compares two `Microsoft.Extensions.Primitives.StringSegment` objects and returns an indication of their relative sort order.</summary>
  /// <param name="x">The first `Microsoft.Extensions.Primitives.StringSegment` to compare.</param>
  /// <param name="y">The second `Microsoft.Extensions.Primitives.StringSegment` to compare.</param>
  /// <returns>A 32-bit signed integer that indicates the lexical relationship between the two comparands.</returns>
  public int Compare(StringSegment x, StringSegment y);

  /// <summary>Determines whether two `Microsoft.Extensions.Primitives.StringSegment` objects are equal.</summary>
  /// <param name="x">The first `Microsoft.Extensions.Primitives.StringSegment` to compare.</param>
  /// <param name="y">The second `Microsoft.Extensions.Primitives.StringSegment` to compare.</param>
  /// <returns>`true` if the two `Microsoft.Extensions.Primitives.StringSegment` objects are equal; otherwise, `false`.</returns>
  public bool Equals(StringSegment x, StringSegment y);

  /// <summary>Returns a hash code for a `Microsoft.Extensions.Primitives.StringSegment` object.</summary>
  /// <param name="obj">The `Microsoft.Extensions.Primitives.StringSegment` to get a hash code for.</param>
  /// <returns>A hash code for a `Microsoft.Extensions.Primitives.StringSegment`, suitable for use in hashing algorithms and data structures like a hash table.</returns>
  public int GetHashCode(StringSegment obj);
}
