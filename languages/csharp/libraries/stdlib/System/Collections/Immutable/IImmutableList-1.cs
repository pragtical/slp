using System.Collections.Immutable;

/// <summary>Represents a list of elements that cannot be modified. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public interface IImmutableList<T> {

  /// <summary>Makes a copy of the list, and adds the specified object to the end of the copied list.</summary>
  /// <param name="value">The object to add to the list.</param>
  /// <returns>A new list with the object added.</returns>
  public IImmutableList<T> Add(T value);

  /// <summary>Makes a copy of the list and adds the specified objects to the end of the copied list.</summary>
  /// <param name="items">The objects to add to the list.</param>
  /// <returns>A new list with the elements added.</returns>
  public IImmutableList<T> AddRange(IEnumerable<T> items);

  /// <summary>Creates a list with all the items removed, but with the same sorting and ordering semantics as this list.</summary>
  /// <returns>An empty list that has the same sorting and ordering semantics as this instance.</returns>
  public IImmutableList<T> Clear();

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the `System.Collections.Immutable.IImmutableList` that starts at the specified index and contains the specified number of elements.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Immutable.IImmutableList`. This value can be null for reference types.</param>
  /// <param name="index">The zero-based starting indexes of the search. 0 (zero) is valid in an empty list.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="equalityComparer">The equality comparer to use to locate `item`.</param>
  /// <returns>The zero-based index of the first occurrence of `item` within the range of elements in the `System.Collections.Immutable.IImmutableList` that starts at `index` and contains `count` number of elements if found; otherwise -1.</returns>
  public int IndexOf(T item, int index, int count, IEqualityComparer<T> equalityComparer);

  /// <summary>Inserts the specified element at the specified index in the immutable list.</summary>
  /// <param name="index">The zero-based index at which to insert the value.</param>
  /// <param name="element">The object to insert.</param>
  /// <returns>A new immutable list that includes the specified element.</returns>
  public IImmutableList<T> Insert(int index, T element);

  /// <summary>Inserts the specified elements at the specified index in the immutable list.</summary>
  /// <param name="index">The zero-based index at which the new elements should be inserted.</param>
  /// <param name="items">The elements to insert.</param>
  /// <returns>A new immutable list that includes the specified elements.</returns>
  public IImmutableList<T> InsertRange(int index, IEnumerable<T> items);

  /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the range of elements in the `System.Collections.Immutable.IImmutableList` that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="item">The object to locate in the list. The value can be `null` for reference types.</param>
  /// <param name="index">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="equalityComparer">The equality comparer to match `item`.</param>
  /// <returns>Returns `System.Int32`.</returns>
  public int LastIndexOf(T item, int index, int count, IEqualityComparer<T> equalityComparer);

  /// <summary>Removes the first occurrence of a specified object from this immutable list.</summary>
  /// <param name="value">The object to remove from the list.</param>
  /// <param name="equalityComparer">The equality comparer to use to locate `value`.</param>
  /// <returns>A new list with the specified object removed.</returns>
  public IImmutableList<T> Remove(T value, IEqualityComparer<T> equalityComparer);

  /// <summary>Removes all the elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="match">The delegate that defines the conditions of the elements to remove.</param>
  /// <returns>A new immutable list with the elements removed.</returns>
  public IImmutableList<T> RemoveAll(Predicate<T> match);

  /// <summary>Removes the element at the specified index of the immutable list.</summary>
  /// <param name="index">The index of the element to remove.</param>
  /// <returns>A new list with the element removed.</returns>
  public IImmutableList<T> RemoveAt(int index);

  /// <summary>Removes the specified object from the list.</summary>
  /// <param name="items">The objects to remove from the list.</param>
  /// <param name="equalityComparer">The equality comparer to use to determine if `items` match any objects in the list.</param>
  /// <returns>A new immutable list with the specified objects removed, if `items` matched objects in the list.</returns>
  public IImmutableList<T> RemoveRange(IEnumerable<T> items, IEqualityComparer<T> equalityComparer);

  /// <summary>Removes a range of elements from the `System.Collections.Immutable.IImmutableList`.</summary>
  /// <param name="index">The zero-based starting index of the range of elements to remove.</param>
  /// <param name="count">The number of elements to remove.</param>
  /// <returns>A new immutable list with the elements removed.</returns>
  public IImmutableList<T> RemoveRange(int index, int count);

  /// <summary>Returns a new list with the first matching element in the list replaced with the specified element.</summary>
  /// <param name="oldValue">The element to be replaced.</param>
  /// <param name="newValue">The element to replace the first occurrence of `oldValue` with.</param>
  /// <param name="equalityComparer">The equality comparer to use for matching `oldValue`.</param>
  /// <exception cref="T:System.ArgumentException">`oldValue` does not exist in the list.</exception>
  /// <returns>A new list that contains `newValue`, even if `oldValue` is the same as `newValue`.</returns>
  public IImmutableList<T> Replace(T oldValue, T newValue, IEqualityComparer<T> equalityComparer);

  /// <summary>Replaces an element in the list at a given position with the specified element.</summary>
  /// <param name="index">The position in the list of the element to replace.</param>
  /// <param name="value">The element to replace the old element with.</param>
  /// <returns>A new list that contains the new element, even if the element at the specified location is the same as the new element.</returns>
  public IImmutableList<T> SetItem(int index, T value);
}
