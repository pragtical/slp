using System.Buffers;

/// <summary>Provides a set of initialization methods for instances of the `System.Buffers.SearchValues` class.</summary>
public class SearchValues {

  /// <summary>Creates an optimized representation of `values` used for efficient searching.</summary>
  /// <param name="values">The set of values.</param>
  /// <returns>The optimized representation of `values` used for efficient searching.</returns>
  public static SearchValues<byte> Create(ReadOnlySpan<byte> values);

  /// <summary>Creates an optimized representation of `values` used for efficient searching.</summary>
  /// <param name="values">The set of values.</param>
  /// <returns>The optimized representation of `values` used for efficient searching.</returns>
  public static SearchValues<char> Create(ReadOnlySpan<char> values);

  /// <summary>Creates an optimized representation of `values` used for efficient searching.</summary>
  /// <param name="values">The set of values.</param>
  /// <param name="comparisonType">Specifies whether to use `System.StringComparison.Ordinal` or `System.StringComparison.OrdinalIgnoreCase` search semantics.</param>
  /// <returns>The optimized representation of `values` used for efficient searching.</returns>
  public static SearchValues<string> Create(ReadOnlySpan<string> values, StringComparison comparisonType);
}
