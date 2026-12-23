using System.Collections.Generic;

/// <summary>Represents a read-only collection of elements that can be accessed by index.</summary>
public interface IReadOnlyList<T> {

  /// <summary>Gets the element at the specified index in the read-only list.</summary>
  /// <param name="index">The zero-based index of the element to get.</param>
  /// <returns>The element at the specified index in the read-only list.</returns>
  public T Item { get; }
}
