using System.Text.RegularExpressions;

/// <summary>Represents the set of captures made by a single capturing group. The collection is immutable (read-only) and has no public constructor.</summary>
public class CaptureCollection {

  /// <summary>Gets the number of substrings captured by the group.</summary>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the collection is read only.</summary>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value that indicates whether access to the collection is synchronized (thread-safe).</summary>
  public bool IsSynchronized { get; }

  /// <summary>Gets an individual member of the collection.</summary>
  /// <param name="i">The index into the capture collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`i` is less than 0 or greater than or equal to `System.Text.RegularExpressions.CaptureCollection.Count`.</exception>
  public Capture Item { get; }

  /// <summary>Gets an object that can be used to synchronize access to the collection.</summary>
  public object SyncRoot { get; }

  /// <summary>Copies all the elements of the collection to the given array beginning at the given index.</summary>
  /// <param name="array">The array the collection is to be copied into.</param>
  /// <param name="arrayIndex">The position in the destination array where copying is to begin.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`arrayIndex` is outside the bounds of `array`.</exception>
  public void CopyTo(Array array, int arrayIndex);

  /// <summary>Copies the elements of the collection to an `System.Array`, starting at a particular `System.Array` index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from the collection. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source collection is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  public void CopyTo(Capture[] array, int arrayIndex);

  /// <summary>Provides an enumerator that iterates through the collection.</summary>
  /// <returns>An object that contains all `System.Text.RegularExpressions.Capture` objects within the `System.Text.RegularExpressions.CaptureCollection`.</returns>
  public IEnumerator GetEnumerator();
}
