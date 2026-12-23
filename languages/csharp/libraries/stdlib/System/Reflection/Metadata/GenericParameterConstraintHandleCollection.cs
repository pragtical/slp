using System.Reflection.Metadata;

/// <summary>Represents a collection of constraints of a generic type parameter.</summary>
public struct GenericParameterConstraintHandleCollection {

  /// <summary>Gets the number of elements in the collection.</summary>
  /// <returns>The number of elements in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets the element at the specified index in the read-only list.</summary>
  /// <param name="index">The zero-based index of the element to get.</param>
  /// <returns>The element at the specified index in the read-only list.</returns>
  public GenericParameterConstraintHandle Item { get; }

  /// <summary>Call `GetEnumerator()` to obtain a `Enumerator` value.</summary>
  public Enumerator GetEnumerator();

  /// <summary>Use `Enumerator` from `System.Reflection.Metadata.GenericParameterConstraintHandleCollection.Enumerator`.</summary>
  public struct Enumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public GenericParameterConstraintHandle Current { get; }

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
