using System.Text.RegularExpressions;

/// <summary>Represents the set of successful matches found by iteratively applying a regular expression pattern to the input string. The collection is immutable (read-only) and has no public constructor. The `System.Text.RegularExpressions.Regex.Matches(System.String)` method returns a `System.Text.RegularExpressions.MatchCollection` object.</summary>
public class MatchCollection {

  /// <summary>Gets the number of matches.</summary>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the collection is read only.</summary>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether access to the collection is synchronized (thread-safe).</summary>
  public bool IsSynchronized { get; }

  /// <summary>Gets an individual member of the collection.</summary>
  /// <param name="i">Index into the `System.Text.RegularExpressions.Match` collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`i` is less than 0 or greater than or equal to `System.Text.RegularExpressions.MatchCollection.Count`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public Match Item { get; }

  /// <summary>Gets an object that can be used to synchronize access to the collection.</summary>
  public object SyncRoot { get; }

  /// <summary>Copies all the elements of the collection to the given array starting at the given index.</summary>
  /// <param name="array">The array the collection is to be copied into.</param>
  /// <param name="arrayIndex">The position in the array where copying is to begin.</param>
  /// <exception cref="T:System.ArgumentException">`array` is multi-dimensional. -or- The number of elements in the source `System.Text.RegularExpressions.MatchCollection` is greater than the available space from `arrayIndex` to the end of `array`. -or- The type of the source `System.Text.RegularExpressions.MatchCollection` cannot be cast automatically to the type of the destination `array`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than the lower bound of `array`.</exception>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public void CopyTo(Array array, int arrayIndex);

  /// <summary>Copies the elements of the collection to an `System.Array`, starting at a particular `System.Array` index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from the collection. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  public void CopyTo(Match[] array, int arrayIndex);

  /// <summary>Provides an enumerator that iterates through the collection.</summary>
  /// <returns>An object that contains all `System.Text.RegularExpressions.Match` objects within the `System.Text.RegularExpressions.MatchCollection`.</returns>
  /// <exception cref="T:System.Text.RegularExpressions.RegexMatchTimeoutException">A time-out occurred.</exception>
  public IEnumerator GetEnumerator();
}
