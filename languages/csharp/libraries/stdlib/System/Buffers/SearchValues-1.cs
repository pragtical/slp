using System.Buffers;

/// <summary>Provides an immutable, read-only set of values optimized for efficient searching. Instances are created by `System.Buffers.SearchValues.Create(System.ReadOnlySpan{System.Byte})` or `System.Buffers.SearchValues.Create(System.ReadOnlySpan{System.Char})`.</summary>
public class SearchValues<T> {

  /// <summary>Searches for the specified value.</summary>
  /// <param name="value">The value to search for.</param>
  /// <returns>`true` if `value` was found; otherwise, `false`.</returns>
  public bool Contains(T value);
}
