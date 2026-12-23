using System.Reflection.Metadata;

/// <summary>Use `ImportDefinitionCollection` from `System.Reflection.Metadata.ImportDefinitionCollection`.</summary>
public struct ImportDefinitionCollection {

  /// <summary>Call `GetEnumerator()` to obtain a `Enumerator` value.</summary>
  public Enumerator GetEnumerator();

  /// <summary>Use `Enumerator` from `System.Reflection.Metadata.ImportDefinitionCollection.Enumerator`.</summary>
  public struct Enumerator {

    /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
    /// <returns>The element in the collection at the current position of the enumerator.</returns>
    public ImportDefinition Current { get; }

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <exception cref="T:System.BadImageFormatException">Invalid blob format.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the collection.</summary>
    public void Reset();
  }
}
