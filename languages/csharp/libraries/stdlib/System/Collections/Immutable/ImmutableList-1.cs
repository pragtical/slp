using System.Collections.Immutable;

/// <summary>Represents an immutable list, which is a strongly typed list of objects that can be accessed by index. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableList<T> {

  /// <summary>Gets an empty immutable list.</summary>
  public static ImmutableList<T> Empty;

  /// <summary>Gets the number of elements contained in the list.</summary>
  /// <returns>The number of elements in the list.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether this list is empty.</summary>
  /// <returns>`true` if the list is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the element at the specified index of the list.</summary>
  /// <param name="index">The index of the element to retrieve.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">In a get operation, `index` is negative or not less than `System.Collections.Immutable.ImmutableList.Count`.</exception>
  /// <returns>The element at the specified index.</returns>
  public T Item { get; }

  /// <summary>Adds the specified object to the end of the immutable list.</summary>
  /// <param name="value">The object to add.</param>
  /// <returns>A new immutable list with the object added.</returns>
  public ImmutableList<T> Add(T value);

  /// <summary>Adds the elements of the specified collection to the end of the immutable list.</summary>
  /// <param name="items">The collection whose elements will be added to the end of the list.</param>
  /// <returns>A new immutable list with the elements added.</returns>
  public ImmutableList<T> AddRange(IEnumerable<T> items);

  /// <summary>Searches a range of elements in the sorted list for an element using the specified comparer and returns the zero-based index of the element.</summary>
  /// <param name="index">The zero-based starting index of the range to search.</param>
  /// <param name="count">The length of the range to search.</param>
  /// <param name="item">The object to locate. The value can be null for reference types.</param>
  /// <param name="comparer">The comparer implementation to use when comparing elements, or `null` to use the default comparer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">index is less than 0 or `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">index and `count` do not denote a valid range in the list.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and the default comparer cannot find an comparer implementation for type T.</exception>
  /// <returns>The zero-based index of item in the sorted list, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than item or, if there is no larger element, the bitwise complement of `count`.</returns>
  public int BinarySearch(int index, int count, T item, IComparer<T> comparer);

  /// <summary>Searches the entire sorted list for an element using the default comparer and returns the zero-based index of the element.</summary>
  /// <param name="item">The object to locate. The value can be `null` for reference types.</param>
  /// <exception cref="T:System.InvalidOperationException">The default comparer cannot find a comparer implementation of the for type T.</exception>
  /// <returns>The zero-based index of item in the sorted List, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than item or, if there is no larger element, the bitwise complement of `System.Collections.ICollection.Count`.</returns>
  public int BinarySearch(T item);

  /// <summary>Searches the entire sorted list for an element using the specified comparer and returns the zero-based index of the element.</summary>
  /// <param name="item">The object to locate. The value can be null for reference types.</param>
  /// <param name="comparer">The comparer implementation to use when comparing elements or null to use the default comparer.</param>
  /// <exception cref="T:System.InvalidOperationException">comparer is `null`, and the default comparer cannot find an comparer implementation for type T.</exception>
  /// <returns>The zero-based index of item in the sorted List, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than item or, if there is no larger element, the bitwise complement of `System.Collections.ICollection.Count`.</returns>
  public int BinarySearch(T item, IComparer<T> comparer);

  /// <summary>Removes all elements from the immutable list.</summary>
  /// <returns>An empty list that retains the same sort or unordered semantics that this instance has.</returns>
  public ImmutableList<T> Clear();

  /// <summary>Determines whether this immutable list contains the specified value.</summary>
  /// <param name="value">The value to locate.</param>
  /// <returns>`true` if the list contains the specified value; otherwise, `false`.</returns>
  public bool Contains(T value);

  /// <summary>Converts the elements in the current immutable list to another type, and returns a list containing the converted elements.</summary>
  /// <param name="converter">A delegate that converts each element from one type to another type.</param>
  /// <returns>A list of the target type containing the converted elements from the current `System.Collections.Immutable.ImmutableList`.</returns>
  public ImmutableList<TOutput> ConvertAll<TOutput>(Func<T,TOutput> converter);

  /// <summary>Copies a range of elements from the immutable list to a compatible one-dimensional array, starting at the specified index of the target array.</summary>
  /// <param name="index">The zero-based index in the source immutable list at which copying begins.</param>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the immutable list. The array must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in array at which copying begins.</param>
  /// <param name="count">The number of elements to copy.</param>
  public void CopyTo(int index, T[] array, int arrayIndex, int count);

  /// <summary>Copies the entire immutable list to a compatible one-dimensional array, starting at the beginning of the target array.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the immutable list. The array must have zero-based indexing.</param>
  public void CopyTo(T[] array);

  /// <summary>Copies the entire immutable list to a compatible one-dimensional array, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the immutable list. The array must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  public void CopyTo(T[] array, int arrayIndex);

  /// <summary>Determines whether the immutable list contains elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="match">The delegate that defines the conditions of the elements to search for.</param>
  /// <returns>`true` if the immutable list contains one or more elements that match the conditions defined by the specified predicate; otherwise, `false`.</returns>
  public bool Exists(Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the first occurrence within the entire immutable list.</summary>
  /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The first element that matches the conditions defined by the specified predicate, if found; otherwise, the default value for type `T`.</returns>
  public T Find(Predicate<T> match);

  /// <summary>Retrieves all the elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="match">The delegate that defines the conditions of the elements to search for.</param>
  /// <returns>An immutable list that contains all the elements that match the conditions defined by the specified predicate, if found; otherwise, an empty immutable list.</returns>
  public ImmutableList<T> FindAll(Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the range of elements in the immutable list that starts at the specified index and contains the specified number of elements.</summary>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by match, if found; otherwise, ?1.</returns>
  public int FindIndex(int startIndex, int count, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the range of elements in the immutable list that extends from the specified index to the last element.</summary>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by match, if found; otherwise, ?1.</returns>
  public int FindIndex(int startIndex, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the entire immutable list.</summary>
  /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by match, if found; otherwise, -1.</returns>
  public int FindIndex(Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the last occurrence within the entire immutable list.</summary>
  /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The last element that matches the conditions defined by the specified predicate, if found; otherwise, the default value for type `T`.</returns>
  public T FindLast(Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the range of elements in the immutable list that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, ?1.</returns>
  public int FindLastIndex(int startIndex, int count, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the range of elements in the immutable list that extends from the first element to the specified index.</summary>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, ?1.</returns>
  public int FindLastIndex(int startIndex, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the entire immutable list.</summary>
  /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, ?1.</returns>
  public int FindLastIndex(Predicate<T> match);

  /// <summary>Performs the specified action on each element of the immutable list.</summary>
  /// <param name="action">The delegate to perform on each element of the immutable list.</param>
  public void ForEach(Action<T> action);

  /// <summary>Returns an enumerator that iterates through the immutable list.</summary>
  /// <returns>An enumerator that can be used to iterate through the immutable list.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Creates a shallow copy of a range of elements in the source immutable list.</summary>
  /// <param name="index">The zero-based index at which the range starts.</param>
  /// <param name="count">The number of elements in the range.</param>
  /// <returns>A shallow copy of a range of elements in the source immutable list.</returns>
  public ImmutableList<T> GetRange(int index, int count);

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the entire immutable list.</summary>
  /// <param name="value">The object to locate in the immutable list. The value can be `null` for reference types.</param>
  /// <returns>The zero-based index of the first occurrence of `value` within the entire immutable list, if found; otherwise, ?1.</returns>
  public int IndexOf(T value);

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the list that starts at the specified index and contains the specified number of elements.</summary>
  /// <param name="item">The object to locate in the list The value can be null for reference types.</param>
  /// <param name="index">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>The zero-based index of the first occurrence of item within the range of elements in the list that starts at index and contains count number of elements, if found; otherwise, -1.</returns>
  public int IndexOf(T item, int index, int count, IEqualityComparer<T> equalityComparer);

  /// <summary>Inserts the specified object into the immutable list at the specified index.</summary>
  /// <param name="index">The zero-based index at which to insert the object.</param>
  /// <param name="item">The object to insert.</param>
  /// <returns>The new immutable list after the object is inserted.</returns>
  public ImmutableList<T> Insert(int index, T item);

  /// <summary>Inserts the elements of a collection into the immutable list at the specified index.</summary>
  /// <param name="index">The zero-based index at which to insert the elements.</param>
  /// <param name="items">The collection whose elements should be inserted.</param>
  /// <returns>The new immutable list after the elements are inserted.</returns>
  public ImmutableList<T> InsertRange(int index, IEnumerable<T> items);

  /// <summary>Gets a read-only reference to the element of the set at the given `index`.</summary>
  /// <param name="index">The 0-based index of the element in the set to return.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is negative or not less than `System.Collections.Immutable.ImmutableList.Count`.</exception>
  /// <returns>A read-only reference to the element at the given position.</returns>
  public T ItemRef(int index);

  /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the range of elements in the list that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="item">The object to locate in the list. The value can be null for reference types.</param>
  /// <param name="index">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>The zero-based index of the last occurrence of item within the range of elements in the list that contains count number of elements and ends at index, if found; otherwise, -1.</returns>
  public int LastIndexOf(T item, int index, int count, IEqualityComparer<T> equalityComparer);

  /// <summary>Removes the first occurrence of the specified object from this immutable list.</summary>
  /// <param name="value">The object to remove.</param>
  /// <returns>A new list with the object removed, or this list if the specified object is not in this list.</returns>
  public ImmutableList<T> Remove(T value);

  /// <summary>Removes the first occurrence of the object that matches the specified value from this immutable list.</summary>
  /// <param name="value">The value of the element to remove from the list.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>A new list with the object removed, or this list if the specified object is not in this list.</returns>
  public ImmutableList<T> Remove(T value, IEqualityComparer<T> equalityComparer);

  /// <summary>Removes all the elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="match">The delegate that defines the conditions of the elements to remove.</param>
  /// <returns>The new list with the elements removed.</returns>
  public ImmutableList<T> RemoveAll(Predicate<T> match);

  /// <summary>Removes the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <returns>A new list with the element removed.</returns>
  public ImmutableList<T> RemoveAt(int index);

  /// <summary>Removes a range of elements from this immutable list.</summary>
  /// <param name="items">The collection whose elements should be removed if matches are found in this list.</param>
  /// <returns>A new list with the elements removed.</returns>
  public ImmutableList<T> RemoveRange(IEnumerable<T> items);

  /// <summary>Removes the specified values from this list.</summary>
  /// <param name="items">The items to remove if matches are found in this list.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>A new list with the elements removed.</returns>
  public ImmutableList<T> RemoveRange(IEnumerable<T> items, IEqualityComparer<T> equalityComparer);

  /// <summary>Removes a range of elements, starting from the specified index and containing the specified number of elements, from this immutable list.</summary>
  /// <param name="index">The starting index to begin removal.</param>
  /// <param name="count">The number of elements to remove.</param>
  /// <returns>A new list with the elements removed.</returns>
  public ImmutableList<T> RemoveRange(int index, int count);

  /// <summary>Replaces the specified element in the immutable list with a new element.</summary>
  /// <param name="oldValue">The element to replace.</param>
  /// <param name="newValue">The element to replace `oldValue` with.</param>
  /// <exception cref="T:System.ArgumentException">`oldValue` does not exist in the immutable list.</exception>
  /// <returns>The new list with the replaced element, even if it is equal to the old element.</returns>
  public ImmutableList<T> Replace(T oldValue, T newValue);

  /// <summary>Replaces the specified element in the immutable list with a new element.</summary>
  /// <param name="oldValue">The element to replace in the list.</param>
  /// <param name="newValue">The element to replace `oldValue` with.</param>
  /// <param name="equalityComparer">The comparer to use to check for equality.</param>
  /// <returns>A new list with the object replaced, or this list if the specified object is not in this list.</returns>
  public ImmutableList<T> Replace(T oldValue, T newValue, IEqualityComparer<T> equalityComparer);

  /// <summary>Reverses the order of the elements in the entire immutable list.</summary>
  /// <returns>The reversed list.</returns>
  public ImmutableList<T> Reverse();

  /// <summary>Reverses the order of the elements in the specified range of the immutable list.</summary>
  /// <param name="index">The zero-based starting index of the range to reverse.</param>
  /// <param name="count">The number of elements in the range to reverse.</param>
  /// <returns>The reversed list.</returns>
  public ImmutableList<T> Reverse(int index, int count);

  /// <summary>Replaces an element at a given position in the immutable list with the specified element.</summary>
  /// <param name="index">The position in the list of the element to replace.</param>
  /// <param name="value">The element to replace the old element with.</param>
  /// <returns>The new list with the replaced element, even if it is equal to the old element at that position.</returns>
  public ImmutableList<T> SetItem(int index, T value);

  /// <summary>Sorts the elements in the entire immutable list using the default comparer.</summary>
  /// <returns>The sorted list.</returns>
  public ImmutableList<T> Sort();

  /// <summary>Sorts the elements in the entire immutable list using the specified comparer.</summary>
  /// <param name="comparer">The implementation to use when comparing elements, or `null` to use the default comparer (`System.Collections.Generic.Comparer.Default`).</param>
  /// <returns>The sorted list.</returns>
  public ImmutableList<T> Sort(IComparer<T> comparer);

  /// <summary>Sorts the elements in the entire immutable list using the specified comparer.</summary>
  /// <param name="comparison">The delegate to use when comparing elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparison` is `null`.</exception>
  /// <returns>The sorted list.</returns>
  public ImmutableList<T> Sort(Comparison<T> comparison);

  /// <summary>Sorts a range of elements in the immutable list using the specified comparer.</summary>
  /// <param name="index">The zero-based starting index of the range to sort.</param>
  /// <param name="count">The length of the range to sort.</param>
  /// <param name="comparer">The implementation to use when comparing elements, or `null` to use the default comparer (`System.Collections.Generic.Comparer.Default`).</param>
  /// <returns>The sorted list.</returns>
  public ImmutableList<T> Sort(int index, int count, IComparer<T> comparer);

  /// <summary>Creates a list that has the same contents as this list and can be efficiently mutated across multiple operations using standard mutable interfaces.</summary>
  /// <returns>The created list with the same contents as this list.</returns>
  public Builder<T> ToBuilder();

  /// <summary>Determines whether every element in the immutable list matches the conditions defined by the specified predicate.</summary>
  /// <param name="match">The delegate that defines the conditions to check against the elements.</param>
  /// <returns>`true` if every element in the immutable list matches the conditions defined by the specified predicate; otherwise, `false`. If the list has no elements, the return value is `true`.</returns>
  public bool TrueForAll(Predicate<T> match);

  /// <summary>Represents a list that mutates with little or no memory allocations and that can produce or build on immutable list instances very efficiently. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public class Builder<T> {

    /// <summary>Gets the number of elements in this immutable list.</summary>
    /// <returns>The number of elements in this list.</returns>
    public int Count { get; }

    /// <summary>Gets or sets the value for a given index in the list.</summary>
    /// <param name="index">The index of the item to get or set.</param>
    /// <returns>The value at the specified index.</returns>
    public T Item { get; set; }

    /// <summary>Adds an item to the immutable list.</summary>
    /// <param name="item">The item to add to the list.</param>
    public void Add(T item);

    /// <summary>Adds a series of elements to the end of this list.</summary>
    /// <param name="items">The elements to add to the end of the list.</param>
    public void AddRange(IEnumerable<T> items);

    /// <summary>Searches the specified range of the `System.Collections.Immutable.ImmutableList.Builder` for an element using the specified comparer and returns the zero-based index of the element.</summary>
    /// <param name="index">The zero-based starting index of the range to search.</param>
    /// <param name="count">The length of the range to search.</param>
    /// <param name="item">The object to locate. This value can be null for reference types.</param>
    /// <param name="comparer">The implementation to use when comparing elements, or `null` for the default comparer.</param>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `count` is less than 0.</exception>
    /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range in the `System.Collections.Generic.List`.</exception>
    /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and the default comparer `System.Collections.Generic.Comparer.Default` cannot find an implementation of the `System.IComparable` generic interface or the `System.IComparable` interface for type T.</exception>
    /// <returns>The zero-based index of item in the `System.Collections.Immutable.ImmutableList.Builder`, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `item`.</returns>
    public int BinarySearch(int index, int count, T item, IComparer<T> comparer);

    /// <summary>Searches the entire `System.Collections.Immutable.ImmutableList.Builder` for an element using the default comparer and returns the zero-based index of the element.</summary>
    /// <param name="item">The object to locate. The value can be null for reference types.</param>
    /// <exception cref="T:System.InvalidOperationException">The default comparer `System.Collections.Generic.Comparer.Default` cannot find an implementation of the `System.IComparable` generic interface or the `System.IComparable` interface for type T.</exception>
    /// <returns>The zero-based index of item in the `System.Collections.Immutable.ImmutableList.Builder`, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `item`.</returns>
    public int BinarySearch(T item);

    /// <summary>Searches the entire `System.Collections.Immutable.ImmutableList.Builder` for an element using the specified comparer and returns the zero-based index of the element.</summary>
    /// <param name="item">The object to locate. This value can be null for reference types.</param>
    /// <param name="comparer">The implementation to use when comparing elements, or `null` for the default comparer.</param>
    /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and the default comparer `System.Collections.Generic.Comparer.Default` cannot find an implementation of the `System.IComparable` generic interface or the `System.IComparable` interface for type T.</exception>
    /// <returns>The zero-based index of item in the `System.Collections.Immutable.ImmutableList.Builder`, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `item`.</returns>
    public int BinarySearch(T item, IComparer<T> comparer);

    /// <summary>Removes all items from the immutable list.</summary>
    public void Clear();

    /// <summary>Determines whether the immutable list contains a specific value.</summary>
    /// <param name="item">The object to locate in the list.</param>
    /// <returns>`true` if item is found in the list; otherwise, `false`.</returns>
    public bool Contains(T item);

    /// <summary>Creates a new immutable list from the list represented by this builder by using the converter function.</summary>
    /// <param name="converter">The converter function.</param>
    /// <returns>A new immutable list from the list represented by this builder.</returns>
    public ImmutableList<TOutput> ConvertAll<TOutput>(Func<T,TOutput> converter);

    /// <summary>Copies the entire immutable list to a compatible one-dimensional array, starting at the specified index of the target array.</summary>
    /// <param name="index">The zero-based index in the source immutable list at which copying begins.</param>
    /// <param name="array">The one-dimensional array that is the destination of the elements copied from the immutable list. The array must have zero-based indexing.</param>
    /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
    /// <param name="count">The number of elements to copy.</param>
    public void CopyTo(int index, T[] array, int arrayIndex, int count);

    /// <summary>Copies the entire immutable list to a compatible one-dimensional array, starting at the beginning of the target array.</summary>
    /// <param name="array">The one-dimensional array that is the destination of the elements copied from the immutable list. The array must have zero-based indexing.</param>
    public void CopyTo(T[] array);

    /// <summary>Copies the entire immutable list to a compatible one-dimensional array, starting at the specified index of the target array.</summary>
    /// <param name="array">The one-dimensional array that is the destination of the elements copied from the immutable list. The array must have zero-based indexing.</param>
    /// <param name="arrayIndex">The zero-based index in array at which copying begins.</param>
    public void CopyTo(T[] array, int arrayIndex);

    /// <summary>Determines whether the immutable list contains elements that match the conditions defined by the specified predicate.</summary>
    /// <param name="match">The delegate that defines the conditions of the elements to search for.</param>
    /// <returns>`true` if the immutable list contains one or more elements that match the conditions defined by the specified predicate; otherwise, `false`.</returns>
    public bool Exists(Predicate<T> match);

    /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the first occurrence within the entire immutable list.</summary>
    /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
    /// <returns>The first element that matches the conditions defined by the specified predicate, if found; otherwise, the default value for type `T`.</returns>
    public T Find(Predicate<T> match);

    /// <summary>Retrieves all the elements that match the conditions defined by the specified predicate.</summary>
    /// <param name="match">The delegate that defines the conditions of the elements to search for.</param>
    /// <returns>An immutable list containing all the elements that match the conditions defined by the specified predicate, if found; otherwise, an empty immutable list.</returns>
    public ImmutableList<T> FindAll(Predicate<T> match);

    /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the range of elements in the immutable list that starts at the specified index and contains the specified number of elements.</summary>
    /// <param name="startIndex">The zero-based starting index of the search.</param>
    /// <param name="count">The number of elements in the section to search.</param>
    /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
    /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
    public int FindIndex(int startIndex, int count, Predicate<T> match);

    /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the range of elements in the immutable list that extends from the specified index to the last element.</summary>
    /// <param name="startIndex">The zero-based starting index of the search.</param>
    /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
    /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
    public int FindIndex(int startIndex, Predicate<T> match);

    /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the entire immutable list.</summary>
    /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
    /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
    public int FindIndex(Predicate<T> match);

    /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the last occurrence within the entire immutable list.</summary>
    /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
    /// <returns>The last element that matches the conditions defined by the specified predicate, found; otherwise, the default value for type `T`.</returns>
    public T FindLast(Predicate<T> match);

    /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the range of elements in the immutable list that contains the specified number of elements and ends at the specified index.</summary>
    /// <param name="startIndex">The zero-based starting index of the backward search.</param>
    /// <param name="count">The number of elements in the section to search.</param>
    /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
    /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
    public int FindLastIndex(int startIndex, int count, Predicate<T> match);

    /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the range of elements in the immutable list that extends from the first element to the specified index.</summary>
    /// <param name="startIndex">The zero-based starting index of the backward search.</param>
    /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
    /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
    public int FindLastIndex(int startIndex, Predicate<T> match);

    /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the entire immutable list.</summary>
    /// <param name="match">The delegate that defines the conditions of the element to search for.</param>
    /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
    public int FindLastIndex(Predicate<T> match);

    /// <summary>Performs the specified action on each element of the list.</summary>
    /// <param name="action">The delegate to perform on each element of the list.</param>
    public void ForEach(Action<T> action);

    /// <summary>Returns an enumerator that iterates through the collection.</summary>
    /// <returns>An enumerator that can be used to iterate through the list.</returns>
    public Enumerator<T> GetEnumerator();

    /// <summary>Creates a shallow copy of a range of elements in the source immutable list.</summary>
    /// <param name="index">The zero-based index at which the range starts.</param>
    /// <param name="count">The number of elements in the range.</param>
    /// <returns>A shallow copy of a range of elements in the source immutable list.</returns>
    public ImmutableList<T> GetRange(int index, int count);

    /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the immutable list.</summary>
    /// <param name="item">The object to locate in the immutable list. The value can be `null` for reference types.</param>
    /// <returns>The zero-based index of the first occurrence of `item` within the range of elements in the immutable list, if found; otherwise, -1.</returns>
    public int IndexOf(T item);

    /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the immutable list that extends from the specified index to the last element.</summary>
    /// <param name="item">The object to locate in the immutable list. The value can be `null` for reference types.</param>
    /// <param name="index">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
    /// <returns>The zero-based index of the first occurrence of item within the range of elements in the immutable list that extends from `index` to the last element, if found; otherwise, -1.</returns>
    public int IndexOf(T item, int index);

    /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the immutable list that starts at the specified index and contains the specified number of elements.</summary>
    /// <param name="item">The object to locate in the immutable list. The value can be `null` for reference types.</param>
    /// <param name="index">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
    /// <param name="count">The number of elements in the section to search.</param>
    /// <returns>The zero-based index of the first occurrence of item within the range of elements in the immutable list that starts at `index` and contains `count` number of elements, if found; otherwise, -1.</returns>
    public int IndexOf(T item, int index, int count);

    /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the `System.Collections.Immutable.ImmutableList.Builder` that starts at the specified index and contains the specified number of elements.</summary>
    /// <param name="item">The object to locate in the immutable list. The value can be `null` for reference types.</param>
    /// <param name="index">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
    /// <param name="count">The number of elements to search.</param>
    /// <param name="equalityComparer">The value comparer to use for comparing elements for equality.</param>
    /// <returns>The zero-based index of the first occurrence of item within the range of elements in the immutable list that starts at `index` and contains `count` number of elements, if found; otherwise, -1</returns>
    public int IndexOf(T item, int index, int count, IEqualityComparer<T> equalityComparer);

    /// <summary>Inserts an item to the immutable list at the specified index.</summary>
    /// <param name="index">The zero-based index at which `item` should be inserted.</param>
    /// <param name="item">The object to insert into the immutable list.</param>
    public void Insert(int index, T item);

    /// <summary>Inserts the elements of a collection into the immutable list at the specified index.</summary>
    /// <param name="index">The zero-based index at which the new elements should be inserted.</param>
    /// <param name="items">The collection whose elements should be inserted into the immutable list. The collection itself cannot be `null`, but it can contain elements that are null, if type `T` is a reference type.</param>
    public void InsertRange(int index, IEnumerable<T> items);

    /// <summary>Gets a read-only reference to the value for a given `index` into the list.</summary>
    /// <param name="index">The index of the desired element.</param>
    /// <returns>A read-only reference to the value at the specified `index`.</returns>
    public T ItemRef(int index);

    /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the entire immutable list.</summary>
    /// <param name="item">The object to locate in the immutable list. The value can be `null` for reference types.</param>
    /// <returns>The zero-based index of the last occurrence of `item` within the entire immutable list, if found; otherwise, -1.</returns>
    public int LastIndexOf(T item);

    /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the range of elements in the immutable list that extends from the first element to the specified index.</summary>
    /// <param name="item">The object to locate in the immutable list. The value can be `null` for reference types.</param>
    /// <param name="startIndex">The zero-based starting index of the backward search.</param>
    /// <returns>The zero-based index of the last occurrence of `item` within the range of elements in the immutable list that extends from the first element to `startIndex`, if found; otherwise, -1.</returns>
    public int LastIndexOf(T item, int startIndex);

    /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the range of elements in the immutable list that contains the specified number of elements and ends at the specified index.</summary>
    /// <param name="item">The object to locate in the immutable list. The value can be `null` for reference types.</param>
    /// <param name="startIndex">The zero-based starting index of the backward search.</param>
    /// <param name="count">The number of elements in the section to search.</param>
    /// <returns>The zero-based index of the last occurrence of `item` within the range of elements in the immutable list that contains `count` number of elements and ends at `startIndex`, if found; otherwise, -1.</returns>
    public int LastIndexOf(T item, int startIndex, int count);

    /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the range of elements in the immutable list that contains the specified number of elements and ends at the specified index.</summary>
    /// <param name="item">The object to locate in the immutable list. The value can be `null` for reference types.</param>
    /// <param name="startIndex">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
    /// <param name="count">The number of elements to search.</param>
    /// <param name="equalityComparer">The value comparer to use for comparing elements for equality.</param>
    /// <returns>The zero-based index of the first occurrence of item within the range of elements in the immutable list that starts at `startIndex` and contains `count` number of elements, if found; otherwise, -1</returns>
    public int LastIndexOf(T item, int startIndex, int count, IEqualityComparer<T> equalityComparer);

    /// <summary>Removes the first occurrence of a specific object from the immutable list.</summary>
    /// <param name="item">The object to remove from the list.</param>
    /// <returns>`true` if item was successfully removed from the list; otherwise, `false`. This method also returns `false` if item is not found in the list.</returns>
    public bool Remove(T item);

    /// <summary>Removes the first occurrence matching the specified value from this list.</summary>
    /// <param name="item">The item to remove.</param>
    /// <param name="equalityComparer">The equality comparer to use in the search. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
    /// <returns>A value indicating whether the specified element was found and removed from the collection.</returns>
    public bool Remove(T item, IEqualityComparer<T> equalityComparer);

    /// <summary>Removes all the elements that match the conditions defined by the specified predicate.</summary>
    /// <param name="match">The delegate that defines the conditions of the elements to remove.</param>
    /// <returns>The number of elements removed from the immutable list.</returns>
    public int RemoveAll(Predicate<T> match);

    /// <summary>Removes the item at the specified index of the immutable list.</summary>
    /// <param name="index">The zero-based index of the item to remove from the list.</param>
    public void RemoveAt(int index);

    /// <summary>Removes the specified range of values from this list.</summary>
    /// <param name="index">The starting index to begin removal.</param>
    /// <param name="count">The number of elements to remove.</param>
    public void RemoveRange(int index, int count);

    /// <summary>Removes any first occurrences of the specified values from this list.</summary>
    /// <param name="items">The items to remove if matches are found in this list.</param>
    public void RemoveRange(IEnumerable<T> items);

    /// <summary>Removes any first occurrences of the specified values from this list.</summary>
    /// <param name="items">The items to remove if matches are found in this list.</param>
    /// <param name="equalityComparer">The equality comparer to use in the search. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
    public void RemoveRange(IEnumerable<T> items, IEqualityComparer<T> equalityComparer);

    /// <summary>Replaces the first equal element in the list with the specified element.</summary>
    /// <param name="oldValue">The element to replace.</param>
    /// <param name="newValue">The element to replace the old element with.</param>
    /// <exception cref="T:System.ArgumentException">The old value does not exist in the list.</exception>
    public void Replace(T oldValue, T newValue);

    /// <summary>Replaces the first equal element in the list with the specified element.</summary>
    /// <param name="oldValue">The element to replace.</param>
    /// <param name="newValue">The element to replace the old element with.</param>
    /// <param name="equalityComparer">The equality comparer to use in the search. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
    /// <exception cref="T:System.ArgumentException">The old value does not exist in the list.</exception>
    public void Replace(T oldValue, T newValue, IEqualityComparer<T> equalityComparer);

    /// <summary>Reverses the order of the elements in the entire immutable list.</summary>
    public void Reverse();

    /// <summary>Reverses the order of the elements in the specified range of the immutable list.</summary>
    /// <param name="index">The zero-based starting index of the range to reverse.</param>
    /// <param name="count">The number of elements in the range to reverse.</param>
    public void Reverse(int index, int count);

    /// <summary>Sorts the elements in the entire immutable list by using the default comparer.</summary>
    public void Sort();

    /// <summary>Sorts the elements in the entire immutable list by using the specified comparer.</summary>
    /// <param name="comparer">The implementation to use when comparing elements, or `null` to use the default comparer (`System.Collections.Generic.Comparer.Default`).</param>
    public void Sort(IComparer<T> comparer);

    /// <summary>Sorts the elements in the entire immutable list by using the specified comparison object.</summary>
    /// <param name="comparison">The object to use when comparing elements.</param>
    /// <exception cref="T:System.ArgumentNullException">`comparison` is `null`.</exception>
    public void Sort(Comparison<T> comparison);

    /// <summary>Sorts the elements in a range of elements in the immutable list by using the specified comparer.</summary>
    /// <param name="index">The zero-based starting index of the range to sort.</param>
    /// <param name="count">The length of the range to sort.</param>
    /// <param name="comparer">The implementation to use when comparing elements, or `null` to use the default comparer (`System.Collections.Generic.Comparer.Default`).</param>
    public void Sort(int index, int count, IComparer<T> comparer);

    /// <summary>Creates an immutable list based on the contents of this instance.</summary>
    /// <returns>An immutable list.</returns>
    public ImmutableList<T> ToImmutable();

    /// <summary>Determines whether every element in the immutable list matches the conditions defined by the specified predicate.</summary>
    /// <param name="match">The delegate that defines the conditions to check against the elements.</param>
    /// <returns>`true` if every element in the immutable list matches the conditions defined by the specified predicate; otherwise, `false`. If the list has no elements, the return value is `true`.</returns>
    public bool TrueForAll(Predicate<T> match);
  }

  /// <summary>Enumerates the contents of a binary tree. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases the resources used by the current instance of the `System.Collections.Immutable.ImmutableList.Enumerator` class.</summary>
    public void Dispose();

    /// <summary>Advances enumeration to the next element of the immutable list.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the list.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the immutable list.</summary>
    public void Reset();
  }
}
