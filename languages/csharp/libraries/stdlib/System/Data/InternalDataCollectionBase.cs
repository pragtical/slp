using System.Data;

/// <summary>Provides the base functionality for creating collections.</summary>
public class InternalDataCollectionBase {

  /// <summary>Gets the total number of elements in a collection.</summary>
  /// <returns>The total number of elements in a collection.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the `System.Data.InternalDataCollectionBase` is read-only.</summary>
  /// <returns>`true` if the collection is read-only; otherwise, `false`. The default is `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value that indicates whether the `System.Data.InternalDataCollectionBase` is synchronized.</summary>
  /// <returns>`true` if the collection is synchronized; otherwise, `false`. The default is `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets an object that can be used to synchronize the collection.</summary>
  /// <returns>The `System.Object` used to synchronize the collection.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Data.InternalDataCollectionBase` class.</summary>
  public InternalDataCollectionBase();

  /// <summary>Copies all the elements of the current `System.Data.InternalDataCollectionBase` to a one-dimensional `System.Array`, starting at the specified `System.Data.InternalDataCollectionBase` index.</summary>
  /// <param name="ar">The one-dimensional `System.Array` to copy the current `System.Data.InternalDataCollectionBase` object's elements into.</param>
  /// <param name="index">The destination `System.Array` index to start copying into.</param>
  public void CopyTo(Array ar, int index);

  /// <summary>Gets an `System.Collections.IEnumerator` for the collection.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the collection.</returns>
  public IEnumerator GetEnumerator();
}
