using System.Collections;

/// <summary>Provides the `abstract` base class for a strongly typed non-generic read-only collection.</summary>
public class ReadOnlyCollectionBase {

  /// <summary>Gets the number of elements contained in the `System.Collections.ReadOnlyCollectionBase` instance.</summary>
  /// <returns>The number of elements contained in the `System.Collections.ReadOnlyCollectionBase` instance. Retrieving the value of this property is an O(1) operation.</returns>
  public int Count { get; }

  /// <summary>Returns an enumerator that iterates through the `System.Collections.ReadOnlyCollectionBase` instance.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the `System.Collections.ReadOnlyCollectionBase` instance.</returns>
  public IEnumerator GetEnumerator();
}
