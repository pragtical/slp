using System.Collections.Generic;

/// <summary>Represents a strongly-typed, read-only collection of elements.</summary>
public interface IReadOnlyCollection<T> {

  /// <summary>Gets the number of elements in the collection.</summary>
  /// <returns>The number of elements in the collection.</returns>
  public int Count { get; }
}
