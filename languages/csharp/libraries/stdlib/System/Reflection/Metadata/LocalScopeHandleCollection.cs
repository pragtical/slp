using System.Reflection.Metadata;

/// <summary>Use `LocalScopeHandleCollection` from `System.Reflection.Metadata.LocalScopeHandleCollection`.</summary>
public struct LocalScopeHandleCollection {

  /// <summary>Gets the number of elements in the collection.</summary>
  /// <returns>The number of elements in the collection.</returns>
  public int Count { get; }

  /// <summary>Call `GetEnumerator()` to obtain a `Enumerator` value.</summary>
  public Enumerator GetEnumerator();

  /// <summary>Use `ChildrenEnumerator` from `System.Reflection.Metadata.LocalScopeHandleCollection.ChildrenEnumerator`.</summary>
  public struct ChildrenEnumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public LocalScopeHandle Current { get; }

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }

  /// <summary>Use `Enumerator` from `System.Reflection.Metadata.LocalScopeHandleCollection.Enumerator`.</summary>
  public struct Enumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public LocalScopeHandle Current { get; }

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
