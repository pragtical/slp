using System.Collections.ObjectModel;

/// <summary>Provides the base class for a generic read-only collection.</summary>
public class ReadOnlyCollection<T> {

  /// <summary>Gets the number of elements contained in the `System.Collections.ObjectModel.ReadOnlyCollection` instance.</summary>
  /// <returns>The number of elements contained in the `System.Collections.ObjectModel.ReadOnlyCollection` instance.</returns>
  public int Count { get; }

  /// <summary>Gets an empty `System.Collections.ObjectModel.ReadOnlyCollection`.</summary>
  /// <returns>An empty `System.Collections.ObjectModel.ReadOnlyCollection`.</returns>
  public static ReadOnlyCollection<T> Empty { get; }

  /// <summary>Gets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.ObjectModel.ReadOnlyCollection.Count`.</exception>
  /// <returns>The element at the specified index.</returns>
  public T Item { get; }

  /// <summary>Initializes a new instance of the `System.Collections.ObjectModel.ReadOnlyCollection` class that is a read-only wrapper around the specified list.</summary>
  /// <param name="list">The list to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  public ReadOnlyCollection(IList<T> list);

  /// <summary>Determines whether an element is in the `System.Collections.ObjectModel.ReadOnlyCollection`.</summary>
  /// <param name="value">The object to locate in the `System.Collections.ObjectModel.ReadOnlyCollection`. The value can be `null` for reference types.</param>
  /// <returns>`true` if `value` is found in the `System.Collections.ObjectModel.ReadOnlyCollection`; otherwise, `false`.</returns>
  public bool Contains(T value);

  /// <summary>Copies the entire `System.Collections.ObjectModel.ReadOnlyCollection` to a compatible one-dimensional `System.Array`, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.ObjectModel.ReadOnlyCollection`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.ObjectModel.ReadOnlyCollection` is greater than the available space from `index` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int index);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.ObjectModel.ReadOnlyCollection`.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerator` for the `System.Collections.ObjectModel.ReadOnlyCollection`.</returns>
  public IEnumerator<T> GetEnumerator();

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the entire `System.Collections.ObjectModel.ReadOnlyCollection`.</summary>
  /// <param name="value">The object to locate in the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  /// <returns>The zero-based index of the first occurrence of `value` within the entire `System.Collections.ObjectModel.ReadOnlyCollection`, if found; otherwise, -1.</returns>
  public int IndexOf(T value);
}
