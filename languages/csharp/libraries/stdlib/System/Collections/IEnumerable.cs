using System.Collections;

/// <summary>Exposes an enumerator, which supports a simple iteration over a non-generic collection.</summary>
public interface IEnumerable {

  /// <summary>Returns an enumerator that iterates through a collection.</summary>
  /// <returns>An `System.Collections.IEnumerator` object that can be used to iterate through the collection.</returns>
  public IEnumerator GetEnumerator();
}
