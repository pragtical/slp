using System.Collections;

/// <summary>Provides the `abstract` base class for a strongly typed collection of key/value pairs.</summary>
public class DictionaryBase {

  /// <summary>Gets the number of elements contained in the `System.Collections.DictionaryBase` instance.</summary>
  /// <returns>The number of elements contained in the `System.Collections.DictionaryBase` instance.</returns>
  public int Count { get; }

  /// <summary>Clears the contents of the `System.Collections.DictionaryBase` instance.</summary>
  public void Clear();

  /// <summary>Copies the `System.Collections.DictionaryBase` elements to a one-dimensional `System.Array` at the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the `System.Collections.DictionaryEntry` objects copied from the `System.Collections.DictionaryBase` instance. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.DictionaryBase` is greater than the available space from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.DictionaryBase` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Returns an `System.Collections.IDictionaryEnumerator` that iterates through the `System.Collections.DictionaryBase` instance.</summary>
  /// <returns>An `System.Collections.IDictionaryEnumerator` for the `System.Collections.DictionaryBase` instance.</returns>
  public IDictionaryEnumerator GetEnumerator();
}
