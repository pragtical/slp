using System.Collections.ObjectModel;

/// <summary>Provides the base class for a generic collection.</summary>
public class Collection<T> {

  /// <summary>Gets the number of elements actually contained in the `System.Collections.ObjectModel.Collection`.</summary>
  /// <returns>The number of elements actually contained in the `System.Collections.ObjectModel.Collection`.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.ObjectModel.Collection.Count`.</exception>
  /// <returns>The element at the specified index.</returns>
  public T Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Collections.ObjectModel.Collection` class that is empty.</summary>
  public Collection();

  /// <summary>Initializes a new instance of the `System.Collections.ObjectModel.Collection` class as a wrapper for the specified list.</summary>
  /// <param name="list">The list that is wrapped by the new collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  public Collection(IList<T> list);

  /// <summary>Adds an object to the end of the `System.Collections.ObjectModel.Collection`.</summary>
  /// <param name="item">The object to be added to the end of the `System.Collections.ObjectModel.Collection`. The value can be `null` for reference types.</param>
  public void Add(T item);

  /// <summary>Removes all elements from the `System.Collections.ObjectModel.Collection`.</summary>
  public void Clear();

  /// <summary>Determines whether an element is in the `System.Collections.ObjectModel.Collection`.</summary>
  /// <param name="item">The object to locate in the `System.Collections.ObjectModel.Collection`. The value can be `null` for reference types.</param>
  /// <returns>`true` if `item` is found in the `System.Collections.ObjectModel.Collection`; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Copies the entire `System.Collections.ObjectModel.Collection` to a compatible one-dimensional `System.Array`, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.ObjectModel.Collection`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.ObjectModel.Collection` is greater than the available space from `index` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int index);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.ObjectModel.Collection`.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerator` for the `System.Collections.ObjectModel.Collection`.</returns>
  public IEnumerator<T> GetEnumerator();

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the entire `System.Collections.ObjectModel.Collection`.</summary>
  /// <param name="item">The object to locate in the `System.Collections.ObjectModel.Collection`. The value can be `null` for reference types.</param>
  /// <returns>The zero-based index of the first occurrence of `item` within the entire `System.Collections.ObjectModel.Collection`, if found; otherwise, -1.</returns>
  public int IndexOf(T item);

  /// <summary>Inserts an element into the `System.Collections.ObjectModel.Collection` at the specified index.</summary>
  /// <param name="index">The zero-based index at which `item` should be inserted.</param>
  /// <param name="item">The object to insert. The value can be `null` for reference types.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than `System.Collections.ObjectModel.Collection.Count`.</exception>
  public void Insert(int index, T item);

  /// <summary>Removes the first occurrence of a specific object from the `System.Collections.ObjectModel.Collection`.</summary>
  /// <param name="item">The object to remove from the `System.Collections.ObjectModel.Collection`. The value can be `null` for reference types.</param>
  /// <returns>`true` if `item` is successfully removed; otherwise, `false`. This method also returns `false` if `item` was not found in the original `System.Collections.ObjectModel.Collection`.</returns>
  public bool Remove(T item);

  /// <summary>Removes the element at the specified index of the `System.Collections.ObjectModel.Collection`.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.ObjectModel.Collection.Count`.</exception>
  public void RemoveAt(int index);
}
