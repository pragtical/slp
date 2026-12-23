using System.Collections.Specialized;

/// <summary>Supports a simple iteration over a `System.Collections.Specialized.StringCollection`.</summary>
public class StringEnumerator {

  /// <summary>Gets the current element in the collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator is positioned before the first element of the collection or after the last element.</exception>
  /// <returns>The current element in the collection.</returns>
  public string Current { get; }

  /// <summary>Advances the enumerator to the next element of the collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
  public bool MoveNext();

  /// <summary>Sets the enumerator to its initial position, which is before the first element in the collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  public void Reset();
}
