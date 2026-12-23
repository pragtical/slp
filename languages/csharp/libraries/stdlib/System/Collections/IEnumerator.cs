using System.Collections;

/// <summary>Supports a simple iteration over a non-generic collection.</summary>
public interface IEnumerator {

  /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
  /// <returns>The element in the collection at the current position of the enumerator.</returns>
  public object Current { get; }

  /// <summary>Advances the enumerator to the next element of the collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
  public bool MoveNext();

  /// <summary>Sets the enumerator to its initial position, which is before the first element in the collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  /// <exception cref="T:System.NotSupportedException">The enumerator does not support being reset.</exception>
  public void Reset();
}
