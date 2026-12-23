using System.Runtime.CompilerServices;

/// <summary>The builder for read only collection.</summary>
public class ReadOnlyCollectionBuilder<T> {

  /// <summary>Gets or sets the capacity of this `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</summary>
  /// <returns>The capacity of this `ReadOnlyCollectionBuilder.`</returns>
  public int Capacity { get; set; }

  /// <summary>Gets the number of elements in the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</summary>
  /// <returns>The number of elements in the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <returns>The element at the specified index.</returns>
  public T Item { get; set; }

  /// <summary>Constructs a `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</summary>
  public ReadOnlyCollectionBuilder();

  /// <summary>Constructs a `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`, copying the contents of the given collection.</summary>
  /// <param name="collection">Collection to copy elements from.</param>
  public ReadOnlyCollectionBuilder(IEnumerable<T> collection);

  /// <summary>Constructs a `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder` with a given initial capacity. The contents are empty but builder will have reserved room for the given number of elements before any reallocations are required.</summary>
  /// <param name="capacity">Initial capacity.</param>
  public ReadOnlyCollectionBuilder(int capacity);

  /// <summary>Adds an item to the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</summary>
  /// <param name="item">The object to add to the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</param>
  public void Add(T item);

  /// <summary>Removes all items from the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder` contains a specific value.</summary>
  /// <param name="item">the object to locate in the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</param>
  /// <returns>`true` if item is found in the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Copies the elements of the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder` to an `System.Array`, starting at particular `System.Array` index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</param>
  /// <param name="arrayIndex">The zero-based index in array at which copying begins.</param>
  public void CopyTo(T[] array, int arrayIndex);

  /// <summary>Returns an enumerator that iterates through the collection.</summary>
  /// <returns>A `System.Collections.Generic.IEnumerator` that can be used to iterate through the collection.</returns>
  public IEnumerator<T> GetEnumerator();

  /// <summary>Returns the index of the first occurrence of a given value in the builder.</summary>
  /// <param name="item">An item to search for.</param>
  /// <returns>The index of the first occurrence of an item.</returns>
  public int IndexOf(T item);

  /// <summary>Inserts an item to the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder` at the specified index.</summary>
  /// <param name="index">The zero-based index at which item should be inserted.</param>
  /// <param name="item">The object to insert into the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</param>
  public void Insert(int index, T item);

  /// <summary>Removes the first occurrence of a specific object from the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</summary>
  /// <param name="item">The object to remove from the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</param>
  /// <returns>`true` if item was successfully removed from the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`; otherwise, false. This method also returns false if item is not found in the original `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</returns>
  public bool Remove(T item);

  /// <summary>Removes the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder` item at the specified index.</summary>
  /// <param name="index">The zero-based index of the item to remove.</param>
  public void RemoveAt(int index);

  /// <summary>Reverses the order of the elements in the entire `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</summary>
  public void Reverse();

  /// <summary>Reverses the order of the elements in the specified range.</summary>
  /// <param name="index">The zero-based starting index of the range to reverse.</param>
  /// <param name="count">The number of elements in the range to reverse.</param>
  public void Reverse(int index, int count);

  /// <summary>Copies the elements of the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder` to a new array.</summary>
  /// <returns>An array containing copies of the elements of the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`.</returns>
  public T[] ToArray();

  /// <summary>Creates a `System.Collections.ObjectModel.ReadOnlyCollection` containing all of the elements of the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder`, avoiding copying the elements to the new array if possible. Resets the `System.Runtime.CompilerServices.ReadOnlyCollectionBuilder` after the `System.Collections.ObjectModel.ReadOnlyCollection` has been created.</summary>
  /// <returns>A new instance of `System.Collections.ObjectModel.ReadOnlyCollection`.</returns>
  public ReadOnlyCollection<T> ToReadOnlyCollection();
}
