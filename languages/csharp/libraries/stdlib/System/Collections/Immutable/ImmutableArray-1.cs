using System.Collections.Immutable;

/// <summary>Represents an array that is immutable; meaning it cannot be changed once it is created. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public struct ImmutableArray<T> {

  /// <summary>Gets an empty immutable array.</summary>
  public static ImmutableArray<T> Empty;

  /// <summary>Gets a value indicating whether this array was declared but not initialized.</summary>
  /// <returns>`true` if the `System.Collections.Immutable.ImmutableArray` is `null`; otherwise, `false`.</returns>
  public bool IsDefault { get; }

  /// <summary>Gets a value indicating whether this `System.Collections.Immutable.ImmutableArray` is empty or is not initialized.</summary>
  /// <returns>`true` if the `System.Collections.Immutable.ImmutableArray` is `null` or `System.Collections.Immutable.ImmutableArray.Empty`; otherwise, `false`.</returns>
  public bool IsDefaultOrEmpty { get; }

  /// <summary>Gets a value indicating whether this `System.Collections.Immutable.ImmutableArray` is empty.</summary>
  /// <returns>`true` if the `System.Collections.Immutable.ImmutableArray` is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets the element at the specified index in the immutable array.</summary>
  /// <param name="index">The zero-based index of the element to get.</param>
  /// <returns>The element at the specified index in the immutable array.</returns>
  public T Item { get; }

  /// <summary>Gets the number of elements in the array.</summary>
  /// <returns>The number of elements in the array.</returns>
  public int Length { get; }

  /// <summary>Returns a copy of the original array with the specified item added to the end.</summary>
  /// <param name="item">The item to be added to the end of the array.</param>
  /// <returns>A new array with the specified item added to the end.</returns>
  public ImmutableArray<T> Add(T item);

  /// <summary>Returns a copy of the original array with the specified elements added to the end of the array.</summary>
  /// <param name="items">The elements to add to the array.</param>
  /// <returns>A new array with the elements added.</returns>
  public ImmutableArray<T> AddRange(IEnumerable<T> items);

  /// <summary>Returns a copy of the original array with the specified elements added to the end of the array.</summary>
  /// <param name="items">The elements to add to the array.</param>
  /// <returns>A new array with the elements added.</returns>
  public ImmutableArray<T> AddRange(ImmutableArray<T> items);

  /// <summary>Adds the specified items to the end of the array.</summary>
  /// <param name="items">The values to add.</param>
  /// <param name="length">The number of elements from the source array to add.</param>
  /// <returns>A new list with the elements added.</returns>
  public ImmutableArray<T> AddRange(T[] items, int length);

  /// <summary>Adds the specified items to the end of the array.</summary>
  /// <param name="items">The values to add.</param>
  /// <returns>A new list with the elements added.</returns>
  public ImmutableArray<T> AddRange<TDerived>(TDerived[] items);

  /// <summary>Adds the specified items to the end of the array.</summary>
  /// <param name="items">The values to add.</param>
  /// <param name="length">The number of elements from the source array to add.</param>
  /// <returns>A new list with the elements added.</returns>
  public ImmutableArray<T> AddRange(ImmutableArray<T> items, int length);

  /// <summary>Adds the specified items to the end of the array.</summary>
  /// <param name="items">The values to add.</param>
  /// <returns>A new list with the elements added.</returns>
  public ImmutableArray<T> AddRange<TDerived>(ImmutableArray<TDerived> items);

  /// <summary>Adds the specified values to this list.</summary>
  /// <param name="items">The values to add.</param>
  /// <returns>A new list with the elements added.</returns>
  public ImmutableArray<T> AddRange(ReadOnlySpan<T> items);

  /// <summary>Adds the specified values to this list.</summary>
  /// <param name="items">The values to add.</param>
  /// <returns>A new list with the elements added.</returns>
  public ImmutableArray<T> AddRange(params T[] items);

  /// <summary>Creates a new read-only memory region over this immutable array.</summary>
  /// <returns>The read-only memory representation of this immutable array.</returns>
  public ReadOnlyMemory<T> AsMemory();

  /// <summary>Creates a new read-only span over this immutable array.</summary>
  /// <returns>The read-only span representation of this immutable array.</returns>
  public ReadOnlySpan<T> AsSpan();

  /// <summary>Creates a `System.ReadOnlySpan` over the portion of the current `System.Collections.Immutable.ImmutableArray`, beginning at a specified position for a specified length.</summary>
  /// <param name="start">The index at which to begin the span.</param>
  /// <param name="length">The number of items in the span.</param>
  /// <returns>The `System.ReadOnlySpan` representation of the `System.Collections.Immutable.ImmutableArray`.</returns>
  public ReadOnlySpan<T> AsSpan(int start, int length);

  /// <summary>Returns a new immutable array that contains the elements of this array cast to a different type.</summary>
  /// <returns>An immutable array that contains the elements of this array, cast to a different type. If the cast fails, returns an array whose `System.Collections.Immutable.ImmutableArray.IsDefault` property returns `true`.</returns>
  public ImmutableArray<TOther> As<TOther>();

  /// <summary>Initializes a new instance of the `System.Collections.Immutable.ImmutableArray` struct by casting the underlying array to an array of type `TOther`.</summary>
  /// <exception cref="T:System.InvalidCastException">The cast is illegal.</exception>
  /// <returns>An immutable array instance with elements cast to the new type.</returns>
  public ImmutableArray<TOther> CastArray<TOther>();

  /// <summary>Initializes a new instance of the `System.Collections.Immutable.ImmutableArray` struct based on the contents of an existing instance, allowing a covariant static cast to efficiently reuse the existing array.</summary>
  /// <param name="items">The array to initialize the array with. No copy is made.</param>
  /// <returns>An immutable array instance with elements cast to the new type.</returns>
  public static ImmutableArray<T> CastUp<TDerived>(ImmutableArray<TDerived> items);

  /// <summary>Returns an array with all the elements removed.</summary>
  /// <returns>An array with all of the elements removed.</returns>
  public ImmutableArray<T> Clear();

  /// <summary>Determines whether the specified item exists in the array.</summary>
  /// <param name="item">The item to search for.</param>
  /// <returns>`true` if the specified item was found in the array; otherwise `false`.</returns>
  public bool Contains(T item);

  /// <summary>Determines whether the specified item exists in the array.</summary>
  /// <param name="item">The item to search for.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
  /// <returns>`true` if an equal value was found in the array; `false` otherwise.</returns>
  public bool Contains(T item, IEqualityComparer<T> equalityComparer);

  /// <summary>Copies the specified items in this array to the specified array at the specified starting index.</summary>
  /// <param name="sourceIndex">The index of this array where copying begins.</param>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="destinationIndex">The index in `destination` where copying begins.</param>
  /// <param name="length">The number of elements to copy from this array.</param>
  public void CopyTo(int sourceIndex, T[] destination, int destinationIndex, int length);

  /// <summary>Copies the contents of this array to the specified array.</summary>
  /// <param name="destination">The array to copy to.</param>
  public void CopyTo(T[] destination);

  /// <summary>Copies the contents of this array to the specified array starting at the specified destination index.</summary>
  /// <param name="destination">The array to copy to.</param>
  /// <param name="destinationIndex">The index in `destination` where copying begins.</param>
  public void CopyTo(T[] destination, int destinationIndex);

  /// <summary>Copies the elements of current `System.Collections.Immutable.ImmutableArray` to a `System.Span`.</summary>
  /// <param name="destination">The `System.Span` that is the destination of the elements copied from current `System.Collections.Immutable.ImmutableArray`.</param>
  public void CopyTo(Span<T> destination);

  /// <summary>Indicates whether specified array is equal to this array.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if `other` is equal to this array; otherwise, `false`.</returns>
  public bool Equals(ImmutableArray<T> other);

  /// <summary>Determines if this array is equal to the specified object.</summary>
  /// <param name="obj">The `System.Object` to compare with this array.</param>
  /// <returns>`true` if this array is equal to `obj`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns an enumerator that iterates through the contents of the array.</summary>
  /// <returns>An enumerator.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Returns a hash code for this instance.</summary>
  /// <returns>A hash code for this instance, suitable for use in hashing algorithms and data structures like a hash table.</returns>
  public int GetHashCode();

  /// <summary>Searches the array for the specified item.</summary>
  /// <param name="item">The item to search for.</param>
  /// <returns>The zero-based index position of the item if it is found, or -1 if it is not.</returns>
  public int IndexOf(T item);

  /// <summary>Searches the array for the specified item.</summary>
  /// <param name="item">The item to search for.</param>
  /// <param name="startIndex">The index at which to begin the search.</param>
  /// <returns>The zero-based index position of the item if it is found, or -1 if it is not.</returns>
  public int IndexOf(T item, int startIndex);

  /// <summary>Searches the array for the specified item.</summary>
  /// <param name="item">The item to search for.</param>
  /// <param name="startIndex">The index at which to begin the search.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>The zero-based index position of the item if it is found, or -1 if it is not.</returns>
  public int IndexOf(T item, int startIndex, IEqualityComparer<T> equalityComparer);

  /// <summary>Searches the array for the specified item.</summary>
  /// <param name="item">The item to search for.</param>
  /// <param name="startIndex">The index at which to begin the search.</param>
  /// <param name="count">The number of elements to search.</param>
  /// <returns>The zero-based index position of the item if it is found, or -1 if it is not.</returns>
  public int IndexOf(T item, int startIndex, int count);

  /// <summary>Searches the array for the specified item.</summary>
  /// <param name="item">The item to search for.</param>
  /// <param name="startIndex">The index at which to begin the search.</param>
  /// <param name="count">The number of elements to search.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>The zero-based index position of the item if it is found, or -1 if it is not.</returns>
  public int IndexOf(T item, int startIndex, int count, IEqualityComparer<T> equalityComparer);

  /// <summary>Returns a new array with the specified value inserted at the specified position.</summary>
  /// <param name="index">The 0-based index into the array at which the new item should be added.</param>
  /// <param name="item">The item to insert at the start of the array.</param>
  /// <returns>A new array with the item inserted at the specified index.</returns>
  public ImmutableArray<T> Insert(int index, T item);

  /// <summary>Inserts the specified values at the specified index.</summary>
  /// <param name="index">The index at which to insert the value.</param>
  /// <param name="items">The elements to insert.</param>
  /// <returns>A new immutable array with the items inserted at the specified index.</returns>
  public ImmutableArray<T> InsertRange(int index, IEnumerable<T> items);

  /// <summary>Inserts the specified values at the specified index.</summary>
  /// <param name="index">The index at which to insert the value.</param>
  /// <param name="items">The elements to insert.</param>
  /// <returns>A new immutable array with the items inserted at the specified index.</returns>
  public ImmutableArray<T> InsertRange(int index, ImmutableArray<T> items);

  /// <summary>Inserts the specified values at the specified index.</summary>
  /// <param name="index">The index at which to insert the value.</param>
  /// <param name="items">The elements to insert.</param>
  /// <returns>The new immutable collection.</returns>
  public ImmutableArray<T> InsertRange(int index, T[] items);

  /// <summary>Inserts the specified values at the specified index.</summary>
  /// <param name="index">The index at which to insert the value.</param>
  /// <param name="items">The elements to insert.</param>
  /// <returns>The new immutable collection.</returns>
  public ImmutableArray<T> InsertRange(int index, ReadOnlySpan<T> items);

  /// <summary>Gets a read-only reference to the element at the specified `index` in the read-only list.</summary>
  /// <param name="index">The zero-based index of the element to get a reference to.</param>
  /// <returns>A read-only reference to the element at the specified `index` in the read-only list.</returns>
  public T ItemRef(int index);

  /// <summary>Searches the array for the specified item; starting at the end of the array.</summary>
  /// <param name="item">The item to search for.</param>
  /// <returns>The 0-based index into the array where the item was found; or -1 if it could not be found.</returns>
  public int LastIndexOf(T item);

  /// <summary>Searches the array for the specified item; starting at the end of the array.</summary>
  /// <param name="item">The item to search for.</param>
  /// <param name="startIndex">The index at which to begin the search.</param>
  /// <returns>The 0-based index into the array where the item was found; or -1 if it could not be found.</returns>
  public int LastIndexOf(T item, int startIndex);

  /// <summary>Searches the array for the specified item; starting at the end of the array.</summary>
  /// <param name="item">The item to search for.</param>
  /// <param name="startIndex">The index at which to begin the search.</param>
  /// <param name="count">The number of elements to search.</param>
  /// <returns>The 0-based index into the array where the item was found; or -1 if it could not be found.</returns>
  public int LastIndexOf(T item, int startIndex, int count);

  /// <summary>Searches the array for the specified item; starting at the end of the array.</summary>
  /// <param name="item">The item to search for.</param>
  /// <param name="startIndex">The index at which to begin the search.</param>
  /// <param name="count">The number of elements to search.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>The 0-based index into the array where the item was found; or -1 if it could not be found.</returns>
  public int LastIndexOf(T item, int startIndex, int count, IEqualityComparer<T> equalityComparer);

  /// <summary>Filters the elements of this array to those assignable to the specified type.</summary>
  /// <returns>An `System.Collections.IEnumerable` that contains elements from the input sequence of type of `TResult`.</returns>
  public IEnumerable<TResult> OfType<TResult>();

  /// <summary>Returns an array with the first occurrence of the specified element removed from the array. If no match is found, the current array is returned.</summary>
  /// <param name="item">The item to remove.</param>
  /// <returns>A new array with the item removed.</returns>
  public ImmutableArray<T> Remove(T item);

  /// <summary>Returns an array with the first occurrence of the specified element removed from the array. If no match is found, the current array is returned.</summary>
  /// <param name="item">The item to remove.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>A new array with the specified item removed.</returns>
  public ImmutableArray<T> Remove(T item, IEqualityComparer<T> equalityComparer);

  /// <summary>Removes all the items from the array that meet the specified condition.</summary>
  /// <param name="match">The delegate that defines the conditions of the elements to remove.</param>
  /// <returns>A new array with items that meet the specified condition removed.</returns>
  public ImmutableArray<T> RemoveAll(Predicate<T> match);

  /// <summary>Returns an array with the element at the specified position removed.</summary>
  /// <param name="index">The 0-based index of the element to remove from the returned array.</param>
  /// <returns>A new array with the item at the specified index removed.</returns>
  public ImmutableArray<T> RemoveAt(int index);

  /// <summary>Removes the specified items from this array.</summary>
  /// <param name="items">The items to remove if matches are found in this list.</param>
  /// <returns>A new array with the elements removed.</returns>
  public ImmutableArray<T> RemoveRange(IEnumerable<T> items);

  /// <summary>Removes the specified items from this array.</summary>
  /// <param name="items">The items to remove if matches are found in this list.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>A new array with the elements removed.</returns>
  public ImmutableArray<T> RemoveRange(IEnumerable<T> items, IEqualityComparer<T> equalityComparer);

  /// <summary>Removes the specified values from this list.</summary>
  /// <param name="items">The items to remove if matches are found in this list.</param>
  /// <returns>A new list with the elements removed.</returns>
  public ImmutableArray<T> RemoveRange(ImmutableArray<T> items);

  /// <summary>Removes the specified items from this list.</summary>
  /// <param name="items">The items to remove if matches are found in this list.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>A new array with the elements removed.</returns>
  public ImmutableArray<T> RemoveRange(ImmutableArray<T> items, IEqualityComparer<T> equalityComparer);

  /// <summary>Returns an array with the elements at the specified position removed.</summary>
  /// <param name="index">The 0-based index of the starting element to remove from the array.</param>
  /// <param name="length">The number of elements to remove from the array.</param>
  /// <returns>The new array with the specified elements removed.</returns>
  public ImmutableArray<T> RemoveRange(int index, int length);

  /// <summary>Removes the specified values from this list.</summary>
  /// <param name="items">The items to remove if matches are found in this list.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>A new list with the elements removed.</returns>
  public ImmutableArray<T> RemoveRange(ReadOnlySpan<T> items, IEqualityComparer<T> equalityComparer = default);

  /// <summary>Removes the specified values from this list.</summary>
  /// <param name="items">The items to remove if matches are found in this list.</param>
  /// <param name="equalityComparer">The equality comparer to use in the search.</param>
  /// <returns>A new list with the elements removed.</returns>
  public ImmutableArray<T> RemoveRange(T[] items, IEqualityComparer<T> equalityComparer = default);

  /// <summary>Finds the first element in the array equal to the specified value and replaces the value with the specified new value.</summary>
  /// <param name="oldValue">The value to find and replace in the array.</param>
  /// <param name="newValue">The value to replace the `oldvalue` with.</param>
  /// <exception cref="T:System.ArgumentException">`oldValue` is not found in the array.</exception>
  /// <returns>A new array that contains `newValue` even if the new and old values are the same.</returns>
  public ImmutableArray<T> Replace(T oldValue, T newValue);

  /// <summary>Finds the first element in the array equal to the specified value and replaces the value with the specified new value.</summary>
  /// <param name="oldValue">The value to find and replace in the array.</param>
  /// <param name="newValue">The value to replace the `oldvalue` with.</param>
  /// <param name="equalityComparer">The equality comparer to use to compare values.</param>
  /// <exception cref="T:System.ArgumentException">`oldValue` is not found in the array.</exception>
  /// <returns>A new array that contains `newValue` even if the new and old values are the same.</returns>
  public ImmutableArray<T> Replace(T oldValue, T newValue, IEqualityComparer<T> equalityComparer);

  /// <summary>Replaces the item at the specified index with the specified item.</summary>
  /// <param name="index">The index of the item to replace.</param>
  /// <param name="item">The item to add to the list.</param>
  /// <returns>The new array that contains `item` at the specified index.</returns>
  public ImmutableArray<T> SetItem(int index, T item);

  /// <summary>Forms a slice out of the current `System.Collections.Immutable.ImmutableArray` starting at a specified index for a specified length.</summary>
  /// <param name="start">The index at which to begin this slice.</param>
  /// <param name="length">The desired length for the slice.</param>
  /// <returns>An `System.Collections.Immutable.ImmutableArray` that consists of `length` elements from the current `System.Collections.Immutable.ImmutableArray`, starting at `start`.</returns>
  public ImmutableArray<T> Slice(int start, int length);

  /// <summary>Sorts the elements in the immutable array using the default comparer.</summary>
  /// <returns>A new immutable array that contains the items in this array, in sorted order.</returns>
  public ImmutableArray<T> Sort();

  /// <summary>Sorts the elements in the immutable array using the specified comparer.</summary>
  /// <param name="comparer">The implementation to use when comparing elements, or `null` to use the default comparer.</param>
  /// <returns>A new immutable array that contains the items in this array, in sorted order.</returns>
  public ImmutableArray<T> Sort(IComparer<T> comparer);

  /// <summary>Sorts the elements in the entire `System.Collections.Immutable.ImmutableArray` using the specified `System.Comparison`.</summary>
  /// <param name="comparison">The `System.Comparison` to use when comparing elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparison` is null.</exception>
  /// <returns>The sorted list.</returns>
  public ImmutableArray<T> Sort(Comparison<T> comparison);

  /// <summary>Sorts the specified elements in the immutable array using the specified comparer.</summary>
  /// <param name="index">The index of the first element to sort.</param>
  /// <param name="count">The number of elements to include in the sort.</param>
  /// <param name="comparer">The implementation to use when comparing elements, or `null` to use the default comparer.</param>
  /// <returns>A new immutable array that contains the items in this array, in sorted order.</returns>
  public ImmutableArray<T> Sort(int index, int count, IComparer<T> comparer);

  /// <summary>Creates a mutable array that has the same contents as this array and can be efficiently mutated across multiple operations using standard mutable interfaces.</summary>
  /// <returns>The new builder with the same contents as this array.</returns>
  public Builder<T> ToBuilder();

  /// <summary>Creates a span over the portion of the current `System.Collections.Immutable.ImmutableArray` based on the specified `range`.</summary>
  /// <param name="range">A range in the current `System.Collections.Immutable.ImmutableArray`.</param>
  /// <returns>A span representation of the `System.Collections.Immutable.ImmutableArray`.</returns>
  public ReadOnlySpan<T> AsSpan(Range range);

  /// <summary>A writable array accessor that can be converted into an `System.Collections.Immutable.ImmutableArray` instance without allocating extra memory. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public class Builder<T> {

    /// <summary>Gets or sets the length of the internal array. When set, the internal array is reallocated to the given capacity if it is not already the specified length.</summary>
    /// <returns>The length of the internal array.</returns>
    public int Capacity { get; set; }

    /// <summary>Gets or sets the number of items in the array.</summary>
    /// <returns>The number of items in the array.</returns>
    public int Count { get; set; }

    /// <summary>Gets or sets the item at the specified index.</summary>
    /// <param name="index">The index of the item to get or set.</param>
    /// <exception cref="T:System.IndexOutOfRangeException">The specified index is not in the array.</exception>
    /// <returns>The item at the specified index.</returns>
    public T Item { get; set; }

    /// <summary>Adds the specified item to the array.</summary>
    /// <param name="item">The object to add to the array.</param>
    public void Add(T item);

    /// <summary>Adds the specified items to the end of the array.</summary>
    /// <param name="items">The items to add to the array.</param>
    public void AddRange(IEnumerable<T> items);

    /// <summary>Adds the specified items to the end of the array.</summary>
    /// <param name="items">The items to add to the array.</param>
    public void AddRange(ImmutableArray<T> items);

    /// <summary>Adds the specified items to the end of the array.</summary>
    /// <param name="items">The items to add to the array.</param>
    /// <param name="length">The number of elements from the source array to add.</param>
    public void AddRange(ImmutableArray<T> items, int length);

    /// <summary>Call `AddRange(items)`.</summary>
    public void AddRange(Builder<T> items);

    /// <summary>Adds the specified items to the end of the array.</summary>
    /// <param name="items">The items to add to the array.</param>
    public void AddRange(params T[] items);

    /// <summary>Adds the specified items to the end of the array.</summary>
    /// <param name="items">The items to add to the array.</param>
    /// <param name="length">The number of elements from the source array to add.</param>
    public void AddRange(T[] items, int length);

    /// <summary>Adds the specified items that derive from the type currently in the array, to the end of the array.</summary>
    /// <param name="items">The items to add to the end of the array.</param>
    public void AddRange<TDerived>(ImmutableArray<TDerived> items);

    /// <summary>Call `AddRange(items)`.</summary>
    public void AddRange<TDerived>(Builder<TDerived> items);

    /// <summary>Adds the specified items that derive from the type currently in the array, to the end of the array.</summary>
    /// <param name="items">The items to add to end of the array.</param>
    public void AddRange<TDerived>(TDerived[] items);

    /// <summary>Adds the specified items to the end of the array.</summary>
    /// <param name="items">The items to add at the end of the array.</param>
    public void AddRange(ReadOnlySpan<T> items);

    /// <summary>Adds the specified items to the end of the array.</summary>
    /// <param name="items">The items to add at the end of the array.</param>
    public void AddRange<TDerived>(ReadOnlySpan<TDerived> items);

    /// <summary>Removes all items from the array.</summary>
    public void Clear();

    /// <summary>Determines whether the array contains a specific value.</summary>
    /// <param name="item">The object to locate in the array.</param>
    /// <returns>`true` if the object is found; otherwise, `false`.</returns>
    public bool Contains(T item);

    /// <summary>Copies the current contents to the specified array.</summary>
    /// <param name="array">The array to copy to.</param>
    /// <param name="index">The index to start the copy operation.</param>
    public void CopyTo(T[] array, int index);

    /// <summary>Copies the contents of this array to the specified array.</summary>
    /// <param name="destination">The array to copy to.</param>
    public void CopyTo(T[] destination);

    /// <summary>Copies the contents of this array to the specified array.</summary>
    /// <param name="sourceIndex">The index into this collection of the first element to copy.</param>
    /// <param name="destination">The array to copy to.</param>
    /// <param name="destinationIndex">The index into the destination array to which the first copied element is written.</param>
    /// <param name="length">The number of elements to copy.</param>
    public void CopyTo(int sourceIndex, T[] destination, int destinationIndex, int length);

    /// <summary>Copies the current contents to the specified `System.Span`.</summary>
    /// <param name="destination">The `System.Span` to copy to.</param>
    public void CopyTo(Span<T> destination);

    /// <summary>Returns the current contents as an `System.Collections.Immutable.ImmutableArray` and sets the collection to a zero length array.</summary>
    /// <returns>An immutable array.</returns>
    public ImmutableArray<T> DrainToImmutable();

    /// <summary>Gets an object that can be used to iterate through the collection.</summary>
    /// <returns>An object that can be used to iterate through the collection.</returns>
    public IEnumerator<T> GetEnumerator();

    /// <summary>Determines the index of a specific item in the array.</summary>
    /// <param name="item">The item to locate in the array.</param>
    /// <returns>The index of `item` if it's found in the list; otherwise, -1.</returns>
    public int IndexOf(T item);

    /// <summary>Determines the index of the specified item.</summary>
    /// <param name="item">The item to locate in the array.</param>
    /// <param name="startIndex">The starting position of the search.</param>
    /// <returns>The index of `item` if it's found in the list; otherwise, -1.</returns>
    public int IndexOf(T item, int startIndex);

    /// <summary>Determines the index of the specified item.</summary>
    /// <param name="item">The item to locate in the array.</param>
    /// <param name="startIndex">The starting position of the search.</param>
    /// <param name="count">The number of elements to search.</param>
    /// <returns>The index of `item` if it's found in the list; otherwise, -1.</returns>
    public int IndexOf(T item, int startIndex, int count);

    /// <summary>Searches the array for the specified item.</summary>
    /// <param name="item">The item to search for.</param>
    /// <param name="startIndex">The index at which to begin the search.</param>
    /// <param name="equalityComparer">The equality comparer to use in the search. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
    /// <returns>The 0-based index into the array where the item was found; or -1 if it could not be found.</returns>
    public int IndexOf(T item, int startIndex, IEqualityComparer<T> equalityComparer);

    /// <summary>Determines the index for the specified item.</summary>
    /// <param name="item">The item to locate in the array.</param>
    /// <param name="startIndex">The index at which to begin the search.</param>
    /// <param name="count">The starting position of the search.</param>
    /// <param name="equalityComparer">The equality comparer to use in the search.</param>
    /// <returns>The index of `item` if it's found in the list; otherwise, -1.</returns>
    public int IndexOf(T item, int startIndex, int count, IEqualityComparer<T> equalityComparer);

    /// <summary>Inserts an item in the array at the specified index.</summary>
    /// <param name="index">The zero-based index at which to insert the item.</param>
    /// <param name="item">The object to insert into the array.</param>
    public void Insert(int index, T item);

    /// <summary>Inserts the specified values at the specified index.</summary>
    /// <param name="index">The index at which to insert the value.</param>
    /// <param name="items">The elements to insert.</param>
    public void InsertRange(int index, IEnumerable<T> items);

    /// <summary>Inserts the specified values at the specified index.</summary>
    /// <param name="index">The index at which to insert the value.</param>
    /// <param name="items">The elements to insert.</param>
    public void InsertRange(int index, ImmutableArray<T> items);

    /// <summary>Gets a read-only reference to the element at the specified index.</summary>
    /// <param name="index">The item index.</param>
    /// <exception cref="T:System.IndexOutOfRangeException">`index` is greater or equal to the array count.</exception>
    /// <returns>The read-only reference to the element at the specified index.</returns>
    public T ItemRef(int index);

    /// <summary>Determines the 0-based index of the last occurrence of the specified item in this array.</summary>
    /// <param name="item">The item to search for.</param>
    /// <returns>The 0-based index where the item was found; or -1 if it could not be found.</returns>
    public int LastIndexOf(T item);

    /// <summary>Determines the 0-based index of the last occurrence of the specified item in this array.</summary>
    /// <param name="item">The item to search for.</param>
    /// <param name="startIndex">The starting position of the search.</param>
    /// <returns>The 0-based index into the array where the item was found; or -1 if it could not be found.</returns>
    public int LastIndexOf(T item, int startIndex);

    /// <summary>Determines the 0-based index of the last occurrence of the specified item in this array.</summary>
    /// <param name="item">The item to search for.</param>
    /// <param name="startIndex">The starting position of the search.</param>
    /// <param name="count">The number of elements to search.</param>
    /// <returns>The 0-based index into the array where the item was found; or -1 if it could not be found.</returns>
    public int LastIndexOf(T item, int startIndex, int count);

    /// <summary>Determines the 0-based index of the last occurrence of the specified item in this array.</summary>
    /// <param name="item">The item to search for.</param>
    /// <param name="startIndex">The starting position of the search.</param>
    /// <param name="count">The number of elements to search.</param>
    /// <param name="equalityComparer">The equality comparer to use in the search.</param>
    /// <returns>The 0-based index into the array where the item was found; or -1 if it could not be found.</returns>
    public int LastIndexOf(T item, int startIndex, int count, IEqualityComparer<T> equalityComparer);

    /// <summary>Extracts the internal array as an `System.Collections.Immutable.ImmutableArray` and replaces it with a zero length array.</summary>
    /// <exception cref="T:System.InvalidOperationException">When `System.Collections.Immutable.ImmutableArray.Builder.Count` doesn't equal `System.Collections.Immutable.ImmutableArray.Builder.Capacity`.</exception>
    /// <returns>An immutable array containing the elements of the builder.</returns>
    public ImmutableArray<T> MoveToImmutable();

    /// <summary>Removes the specified element.</summary>
    /// <param name="element">The item to remove.</param>
    /// <returns>`true` if `element` was found and removed; otherwise, `false`.</returns>
    public bool Remove(T element);

    /// <summary>Removes the first occurrence of the specified element from the builder. If no match is found, the builder remains unchanged.</summary>
    /// <param name="element">The element to remove.</param>
    /// <param name="equalityComparer">The equality comparer to use in the search. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
    /// <returns>A value indicating whether the specified element was found and removed from the collection.</returns>
    public bool Remove(T element, IEqualityComparer<T> equalityComparer);

    /// <summary>Removes all the elements that match the conditions defined by the specified predicate.</summary>
    /// <param name="match">The `System.Predicate` delegate that defines the conditions of the elements to remove.</param>
    public void RemoveAll(Predicate<T> match);

    /// <summary>Removes the item at the specified index from the array.</summary>
    /// <param name="index">The zero-based index of the item to remove.</param>
    public void RemoveAt(int index);

    /// <summary>Removes the specified values from this list.</summary>
    /// <param name="index">The 0-based index into the array for the element to omit from the returned array.</param>
    /// <param name="length">The number of elements to remove.</param>
    public void RemoveRange(int index, int length);

    /// <summary>Removes the specified values from this list.</summary>
    /// <param name="items">The items to remove if matches are found in this list.</param>
    public void RemoveRange(IEnumerable<T> items);

    /// <summary>Removes the specified values from this list.</summary>
    /// <param name="items">The items to remove if matches are found in this list.</param>
    /// <param name="equalityComparer">The equality comparer to use in the search. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
    public void RemoveRange(IEnumerable<T> items, IEqualityComparer<T> equalityComparer);

    /// <summary>Replaces the first equal element in the list with the specified element.</summary>
    /// <param name="oldValue">The element to replace.</param>
    /// <param name="newValue">The element to replace the old element with.</param>
    public void Replace(T oldValue, T newValue);

    /// <summary>Replaces the first equal element in the list with the specified element.</summary>
    /// <param name="oldValue">The element to replace.</param>
    /// <param name="newValue">The element to replace the old element with.</param>
    /// <param name="equalityComparer">The equality comparer to use in the search. If `null`, `System.Collections.Generic.EqualityComparer.Default` is used.</param>
    public void Replace(T oldValue, T newValue, IEqualityComparer<T> equalityComparer);

    /// <summary>Reverses the order of elements in the collection.</summary>
    public void Reverse();

    /// <summary>Sorts the contents of the array.</summary>
    public void Sort();

    /// <summary>Sorts the contents of the array.</summary>
    /// <param name="comparer">The comparer to use for sorting. If comparer is `null`, the default comparer for the elements type in the array is used.</param>
    public void Sort(IComparer<T> comparer);

    /// <summary>Sorts the elements in the entire array using the specified `System.Comparison`.</summary>
    /// <param name="comparison">The `System.Comparison` to use when comparing elements.</param>
    /// <exception cref="T:System.ArgumentNullException">`comparison` is null.</exception>
    public void Sort(Comparison<T> comparison);

    /// <summary>Sorts the contents of the array.</summary>
    /// <param name="index">The starting index for the sort.</param>
    /// <param name="count">The number of elements to include in the sort.</param>
    /// <param name="comparer">The comparer to use for sorting. If comparer is `null`, the default comparer for the elements type in the array is used.</param>
    public void Sort(int index, int count, IComparer<T> comparer);

    /// <summary>Creates a new array with the current contents of this `System.Collections.Immutable.ImmutableArray.Builder`.</summary>
    /// <returns>A new array with the contents of this `System.Collections.Immutable.ImmutableArray.Builder`.</returns>
    public T[] ToArray();

    /// <summary>Returns an immutable array that contains the current contents of this `System.Collections.Immutable.ImmutableArray.Builder`.</summary>
    /// <returns>An immutable array that contains the current contents of this `System.Collections.Immutable.ImmutableArray.Builder`.</returns>
    public ImmutableArray<T> ToImmutable();
  }

  /// <summary>An array enumerator. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the current item.</summary>
    /// <returns>The current item.</returns>
    public T Current { get; }

    /// <summary>Advances to the next value in the array.</summary>
    /// <returns>`true` if another item exists in the array; otherwise, `false`.</returns>
    public bool MoveNext();
  }
}
