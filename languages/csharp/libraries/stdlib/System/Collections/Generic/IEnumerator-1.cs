using System.Collections.Generic;

/// <summary>Supports a simple iteration over a generic collection.</summary>
public interface IEnumerator<T> {

  /// <summary>Gets the element in the collection at the current position of the enumerator.</summary>
  /// <returns>The element in the collection at the current position of the enumerator.</returns>
  public T Current { get; }
}
