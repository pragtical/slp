using System.Reflection.Metadata;

/// <summary>Use `CustomAttributeHandleCollection` from `System.Reflection.Metadata.CustomAttributeHandleCollection`.</summary>
public struct CustomAttributeHandleCollection {

  /// <summary>Gets the number of elements in the collection.</summary>
  /// <returns>The number of elements in the collection.</returns>
  public int Count { get; }

  /// <summary>Call `GetEnumerator()` to obtain a `Enumerator` value.</summary>
  public Enumerator GetEnumerator();

  /// <summary>Use `Enumerator` from `System.Reflection.Metadata.CustomAttributeHandleCollection.Enumerator`.</summary>
  public struct Enumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public CustomAttributeHandle Current { get; }

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
