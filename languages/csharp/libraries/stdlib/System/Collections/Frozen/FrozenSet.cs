using System.Collections.Frozen;

/// <summary>Provides a set of initialization methods for instances of the `System.Collections.Frozen.FrozenSet` class.</summary>
public class FrozenSet {

  /// <summary>Creates a `System.Collections.Frozen.FrozenSet` with the specified values.</summary>
  /// <param name="source">The values to use to populate the set.</param>
  /// <returns>A frozen set.</returns>
  public static FrozenSet<T> Create<T>(ReadOnlySpan<T> source);

  /// <summary>Creates a `System.Collections.Frozen.FrozenSet` with the specified values.</summary>
  /// <param name="equalityComparer">The comparer implementation to use to compare values for equality. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
  /// <param name="source">The values to use to populate the set.</param>
  /// <returns>A frozen set.</returns>
  public static FrozenSet<T> Create<T>(IEqualityComparer<T> equalityComparer, ReadOnlySpan<T> source);

  /// <summary>Creates a `System.Collections.Frozen.FrozenSet` with the specified values.</summary>
  /// <param name="source">The values to use to populate the set.</param>
  /// <param name="comparer">The comparer implementation to use to compare values for equality. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
  /// <returns>A frozen set.</returns>
  public static FrozenSet<T> ToFrozenSet<T>(IEnumerable<T> source, IEqualityComparer<T> comparer = default);
}
