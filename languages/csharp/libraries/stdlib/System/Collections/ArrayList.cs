using System.Collections;

/// <summary>Implements the `System.Collections.IList` interface using an array whose size is dynamically increased as required.</summary>
public class ArrayList {

  /// <summary>Gets or sets the number of elements that the `System.Collections.ArrayList` can contain.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`System.Collections.ArrayList.Capacity` is set to a value that is less than `System.Collections.ArrayList.Count`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory available on the system.</exception>
  /// <returns>The number of elements that the `System.Collections.ArrayList` can contain.</returns>
  public int Capacity { get; set; }

  /// <summary>Gets the number of elements actually contained in the `System.Collections.ArrayList`.</summary>
  /// <returns>The number of elements actually contained in the `System.Collections.ArrayList`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.ArrayList` has a fixed size.</summary>
  /// <returns>`true` if the `System.Collections.ArrayList` has a fixed size; otherwise, `false`. The default is `false`.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.ArrayList` is read-only.</summary>
  /// <returns>`true` if the `System.Collections.ArrayList` is read-only; otherwise, `false`. The default is `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether access to the `System.Collections.ArrayList` is synchronized (thread safe).</summary>
  /// <returns>`true` if access to the `System.Collections.ArrayList` is synchronized (thread safe); otherwise, `false`. The default is `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.ArrayList.Count`.</exception>
  /// <returns>The element at the specified index.</returns>
  public object Item { get; set; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.ArrayList`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Collections.ArrayList`.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Collections.ArrayList` class that is empty and has the default initial capacity.</summary>
  public ArrayList();

  /// <summary>Initializes a new instance of the `System.Collections.ArrayList` class that contains elements copied from the specified collection and that has the same initial capacity as the number of elements copied.</summary>
  /// <param name="c">The `System.Collections.ICollection` whose elements are copied to the new list.</param>
  /// <exception cref="T:System.ArgumentNullException">`c` is `null`.</exception>
  /// <exception cref="T:System.RankException">`c` is a multidimensional array.</exception>
  public ArrayList(ICollection c);

  /// <summary>Initializes a new instance of the `System.Collections.ArrayList` class that is empty and has the specified initial capacity.</summary>
  /// <param name="capacity">The number of elements that the new list can initially store.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public ArrayList(int capacity);

  /// <summary>Creates an `System.Collections.ArrayList` wrapper for a specific `System.Collections.IList`.</summary>
  /// <param name="list">The `System.Collections.IList` to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  /// <returns>The `System.Collections.ArrayList` wrapper around the `System.Collections.IList`.</returns>
  public static ArrayList Adapter(IList list);

  /// <summary>Adds an object to the end of the `System.Collections.ArrayList`.</summary>
  /// <param name="value">The `System.Object` to be added to the end of the `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only. -or- The `System.Collections.ArrayList` has a fixed size.</exception>
  /// <returns>The `System.Collections.ArrayList` index at which the `value` has been added.</returns>
  public int Add(object value);

  /// <summary>Adds the elements of an `System.Collections.ICollection` to the end of the `System.Collections.ArrayList`.</summary>
  /// <param name="c">The `System.Collections.ICollection` whose elements should be added to the end of the `System.Collections.ArrayList`. The collection itself cannot be `null`, but it can contain elements that are `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`c` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only. -or- The `System.Collections.ArrayList` has a fixed size.</exception>
  public void AddRange(ICollection c);

  /// <summary>Searches a range of elements in the sorted `System.Collections.ArrayList` for an element using the specified comparer and returns the zero-based index of the element.</summary>
  /// <param name="index">The zero-based starting index of the range to search.</param>
  /// <param name="count">The length of the range to search.</param>
  /// <param name="value">The `System.Object` to locate. The value can be `null`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing elements. -or- `null` to use the default comparer that is the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range in the `System.Collections.ArrayList`. -or- `comparer` is `null` and neither `value` nor the elements of `System.Collections.ArrayList` implement the `System.IComparable` interface.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null` and `value` is not of the same type as the elements of the `System.Collections.ArrayList`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `count` is less than zero.</exception>
  /// <returns>The zero-based index of `value` in the sorted `System.Collections.ArrayList`, if `value` is found; otherwise, a negative number, which is the bitwise complement of the index of the next element that is larger than `value` or, if there is no larger element, the bitwise complement of `System.Collections.ArrayList.Count`.</returns>
  public int BinarySearch(int index, int count, object value, IComparer comparer);

  /// <summary>Searches the entire sorted `System.Collections.ArrayList` for an element using the default comparer and returns the zero-based index of the element.</summary>
  /// <param name="value">The `System.Object` to locate. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentException">Neither `value` nor the elements of `System.Collections.ArrayList` implement the `System.IComparable` interface.</exception>
  /// <exception cref="T:System.InvalidOperationException">`value` is not of the same type as the elements of the `System.Collections.ArrayList`.</exception>
  /// <returns>The zero-based index of `value` in the sorted `System.Collections.ArrayList`, if `value` is found; otherwise, a negative number, which is the bitwise complement of the index of the next element that is larger than `value` or, if there is no larger element, the bitwise complement of `System.Collections.ArrayList.Count`.</returns>
  public int BinarySearch(object value);

  /// <summary>Searches the entire sorted `System.Collections.ArrayList` for an element using the specified comparer and returns the zero-based index of the element.</summary>
  /// <param name="value">The `System.Object` to locate. The value can be `null`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing elements. -or- `null` to use the default comparer that is the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentException">`comparer` is `null` and neither `value` nor the elements of `System.Collections.ArrayList` implement the `System.IComparable` interface.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null` and `value` is not of the same type as the elements of the `System.Collections.ArrayList`.</exception>
  /// <returns>The zero-based index of `value` in the sorted `System.Collections.ArrayList`, if `value` is found; otherwise, a negative number, which is the bitwise complement of the index of the next element that is larger than `value` or, if there is no larger element, the bitwise complement of `System.Collections.ArrayList.Count`.</returns>
  public int BinarySearch(object value, IComparer comparer);

  /// <summary>Removes all elements from the `System.Collections.ArrayList`.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only. -or- The `System.Collections.ArrayList` has a fixed size.</exception>
  public void Clear();

  /// <summary>Creates a shallow copy of the `System.Collections.ArrayList`.</summary>
  /// <returns>A shallow copy of the `System.Collections.ArrayList`.</returns>
  public object Clone();

  /// <summary>Determines whether an element is in the `System.Collections.ArrayList`.</summary>
  /// <param name="item">The `System.Object` to locate in the `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <returns>`true` if `item` is found in the `System.Collections.ArrayList`; otherwise, `false`.</returns>
  public bool Contains(object item);

  /// <summary>Copies the entire `System.Collections.ArrayList` to a compatible one-dimensional `System.Array`, starting at the beginning of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.ArrayList`. The `System.Array` must have zero-based indexing.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.ArrayList` is greater than the number of elements that the destination `array` can contain.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.ArrayList` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array);

  /// <summary>Copies the entire `System.Collections.ArrayList` to a compatible one-dimensional `System.Array`, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.ArrayList`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.ArrayList` is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.ArrayList` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int arrayIndex);

  /// <summary>Copies a range of elements from the `System.Collections.ArrayList` to a compatible one-dimensional `System.Array`, starting at the specified index of the target array.</summary>
  /// <param name="index">The zero-based index in the source `System.Collections.ArrayList` at which copying begins.</param>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.ArrayList`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <param name="count">The number of elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `arrayIndex` is less than zero. -or- `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- `index` is equal to or greater than the `System.Collections.ArrayList.Count` of the source `System.Collections.ArrayList`. -or- The number of elements from `index` to the end of the source `System.Collections.ArrayList` is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.ArrayList` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(int index, Array array, int arrayIndex, int count);

  /// <summary>Returns an `System.Collections.ArrayList` wrapper with a fixed size.</summary>
  /// <param name="list">The `System.Collections.ArrayList` to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  /// <returns>An `System.Collections.ArrayList` wrapper with a fixed size.</returns>
  public static ArrayList FixedSize(ArrayList list);

  /// <summary>Returns an `System.Collections.IList` wrapper with a fixed size.</summary>
  /// <param name="list">The `System.Collections.IList` to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  /// <returns>An `System.Collections.IList` wrapper with a fixed size.</returns>
  public static IList FixedSize(IList list);

  /// <summary>Returns an enumerator for the entire `System.Collections.ArrayList`.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the entire `System.Collections.ArrayList`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Returns an enumerator for a range of elements in the `System.Collections.ArrayList`.</summary>
  /// <param name="index">The zero-based starting index of the `System.Collections.ArrayList` section that the enumerator should refer to.</param>
  /// <param name="count">The number of elements in the `System.Collections.ArrayList` section that the enumerator should refer to.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not specify a valid range in the `System.Collections.ArrayList`.</exception>
  /// <returns>An `System.Collections.IEnumerator` for the specified range of elements in the `System.Collections.ArrayList`.</returns>
  public IEnumerator GetEnumerator(int index, int count);

  /// <summary>Returns an `System.Collections.ArrayList` that represents a subset of the elements in the source `System.Collections.ArrayList`.</summary>
  /// <param name="index">The zero-based `System.Collections.ArrayList` index at which the range starts.</param>
  /// <param name="count">The number of elements in the range.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range of elements in the `System.Collections.ArrayList`.</exception>
  /// <returns>An `System.Collections.ArrayList` that represents a subset of the elements in the source `System.Collections.ArrayList`.</returns>
  public ArrayList GetRange(int index, int count);

  /// <summary>Searches for the specified `System.Object` and returns the zero-based index of the first occurrence within the entire `System.Collections.ArrayList`.</summary>
  /// <param name="value">The `System.Object` to locate in the `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <returns>The zero-based index of the first occurrence of `value` within the entire `System.Collections.ArrayList`, if found; otherwise, -1.</returns>
  public int IndexOf(object value);

  /// <summary>Searches for the specified `System.Object` and returns the zero-based index of the first occurrence within the range of elements in the `System.Collections.ArrayList` that extends from the specified index to the last element.</summary>
  /// <param name="value">The `System.Object` to locate in the `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <param name="startIndex">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for the `System.Collections.ArrayList`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value` within the range of elements in the `System.Collections.ArrayList` that extends from `startIndex` to the last element, if found; otherwise, -1.</returns>
  public int IndexOf(object value, int startIndex);

  /// <summary>Searches for the specified `System.Object` and returns the zero-based index of the first occurrence within the range of elements in the `System.Collections.ArrayList` that starts at the specified index and contains the specified number of elements.</summary>
  /// <param name="value">The `System.Object` to locate in the `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <param name="startIndex">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for the `System.Collections.ArrayList`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in the `System.Collections.ArrayList`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value` within the range of elements in the `System.Collections.ArrayList` that starts at `startIndex` and contains `count` number of elements, if found; otherwise, -1.</returns>
  public int IndexOf(object value, int startIndex, int count);

  /// <summary>Inserts an element into the `System.Collections.ArrayList` at the specified index.</summary>
  /// <param name="index">The zero-based index at which `value` should be inserted.</param>
  /// <param name="value">The `System.Object` to insert. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than `System.Collections.ArrayList.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only. -or- The `System.Collections.ArrayList` has a fixed size.</exception>
  public void Insert(int index, object value);

  /// <summary>Inserts the elements of a collection into the `System.Collections.ArrayList` at the specified index.</summary>
  /// <param name="index">The zero-based index at which the new elements should be inserted.</param>
  /// <param name="c">The `System.Collections.ICollection` whose elements should be inserted into the `System.Collections.ArrayList`. The collection itself cannot be `null`, but it can contain elements that are `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`c` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than `System.Collections.ArrayList.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only. -or- The `System.Collections.ArrayList` has a fixed size.</exception>
  public void InsertRange(int index, ICollection c);

  /// <summary>Searches for the specified `System.Object` and returns the zero-based index of the last occurrence within the entire `System.Collections.ArrayList`.</summary>
  /// <param name="value">The `System.Object` to locate in the `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <returns>The zero-based index of the last occurrence of `value` within the entire the `System.Collections.ArrayList`, if found; otherwise, -1.</returns>
  public int LastIndexOf(object value);

  /// <summary>Searches for the specified `System.Object` and returns the zero-based index of the last occurrence within the range of elements in the `System.Collections.ArrayList` that extends from the first element to the specified index.</summary>
  /// <param name="value">The `System.Object` to locate in the `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for the `System.Collections.ArrayList`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value` within the range of elements in the `System.Collections.ArrayList` that extends from the first element to `startIndex`, if found; otherwise, -1.</returns>
  public int LastIndexOf(object value, int startIndex);

  /// <summary>Searches for the specified `System.Object` and returns the zero-based index of the last occurrence within the range of elements in the `System.Collections.ArrayList` that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="value">The `System.Object` to locate in the `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for the `System.Collections.ArrayList`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in the `System.Collections.ArrayList`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value` within the range of elements in the `System.Collections.ArrayList` that contains `count` number of elements and ends at `startIndex`, if found; otherwise, -1.</returns>
  public int LastIndexOf(object value, int startIndex, int count);

  /// <summary>Returns a read-only `System.Collections.ArrayList` wrapper.</summary>
  /// <param name="list">The `System.Collections.ArrayList` to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  /// <returns>A read-only `System.Collections.ArrayList` wrapper around `list`.</returns>
  public static ArrayList ReadOnly(ArrayList list);

  /// <summary>Returns a read-only `System.Collections.IList` wrapper.</summary>
  /// <param name="list">The `System.Collections.IList` to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  /// <returns>A read-only `System.Collections.IList` wrapper around `list`.</returns>
  public static IList ReadOnly(IList list);

  /// <summary>Removes the first occurrence of a specific object from the `System.Collections.ArrayList`.</summary>
  /// <param name="obj">The `System.Object` to remove from the `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only. -or- The `System.Collections.ArrayList` has a fixed size.</exception>
  public void Remove(object obj);

  /// <summary>Removes the element at the specified index of the `System.Collections.ArrayList`.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is equal to or greater than `System.Collections.ArrayList.Count`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only. -or- The `System.Collections.ArrayList` has a fixed size.</exception>
  public void RemoveAt(int index);

  /// <summary>Removes a range of elements from the `System.Collections.ArrayList`.</summary>
  /// <param name="index">The zero-based starting index of the range of elements to remove.</param>
  /// <param name="count">The number of elements to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range of elements in the `System.Collections.ArrayList`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only. -or- The `System.Collections.ArrayList` has a fixed size.</exception>
  public void RemoveRange(int index, int count);

  /// <summary>Returns an `System.Collections.ArrayList` whose elements are copies of the specified value.</summary>
  /// <param name="value">The `System.Object` to copy multiple times in the new `System.Collections.ArrayList`. The value can be `null`.</param>
  /// <param name="count">The number of times `value` should be copied.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than zero.</exception>
  /// <returns>An `System.Collections.ArrayList` with `count` number of elements, all of which are copies of `value`.</returns>
  public static ArrayList Repeat(object value, int count);

  /// <summary>Reverses the order of the elements in the entire `System.Collections.ArrayList`.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only.</exception>
  public void Reverse();

  /// <summary>Reverses the order of the elements in the specified range.</summary>
  /// <param name="index">The zero-based starting index of the range to reverse.</param>
  /// <param name="count">The number of elements in the range to reverse.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range of elements in the `System.Collections.ArrayList`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only.</exception>
  public void Reverse(int index, int count);

  /// <summary>Copies the elements of a collection over a range of elements in the `System.Collections.ArrayList`.</summary>
  /// <param name="index">The zero-based `System.Collections.ArrayList` index at which to start copying the elements of `c`.</param>
  /// <param name="c">The `System.Collections.ICollection` whose elements to copy to the `System.Collections.ArrayList`. The collection itself cannot be `null`, but it can contain elements that are `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` plus the number of elements in `c` is greater than `System.Collections.ArrayList.Count`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`c` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only.</exception>
  public void SetRange(int index, ICollection c);

  /// <summary>Sorts the elements in the entire `System.Collections.ArrayList`.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only.</exception>
  public void Sort();

  /// <summary>Sorts the elements in the entire `System.Collections.ArrayList` using the specified comparer.</summary>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing elements. -or- A null reference (`Nothing` in Visual Basic) to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only.</exception>
  /// <exception cref="T:System.InvalidOperationException">An error occurred while comparing two elements.</exception>
  /// <exception cref="T:System.ArgumentException">`null` is passed for `comparer`, and the elements in the list do not implement `System.IComparable`.</exception>
  public void Sort(IComparer comparer);

  /// <summary>Sorts the elements in a range of elements in `System.Collections.ArrayList` using the specified comparer.</summary>
  /// <param name="index">The zero-based starting index of the range to sort.</param>
  /// <param name="count">The length of the range to sort.</param>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing elements. -or- A null reference (`Nothing` in Visual Basic) to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `count` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not specify a valid range in the `System.Collections.ArrayList`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only.</exception>
  /// <exception cref="T:System.InvalidOperationException">An error occurred while comparing two elements.</exception>
  public void Sort(int index, int count, IComparer comparer);

  /// <summary>Returns an `System.Collections.ArrayList` wrapper that is synchronized (thread safe).</summary>
  /// <param name="list">The `System.Collections.ArrayList` to synchronize.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  /// <returns>An `System.Collections.ArrayList` wrapper that is synchronized (thread safe).</returns>
  public static ArrayList Synchronized(ArrayList list);

  /// <summary>Returns an `System.Collections.IList` wrapper that is synchronized (thread safe).</summary>
  /// <param name="list">The `System.Collections.IList` to synchronize.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  /// <returns>An `System.Collections.IList` wrapper that is synchronized (thread safe).</returns>
  public static IList Synchronized(IList list);

  /// <summary>Copies the elements of the `System.Collections.ArrayList` to a new `System.Object` array.</summary>
  /// <returns>An `System.Object` array containing copies of the elements of the `System.Collections.ArrayList`.</returns>
  public object[] ToArray();

  /// <summary>Copies the elements of the `System.Collections.ArrayList` to a new array of the specified element type.</summary>
  /// <param name="type">The element `System.Type` of the destination array to create and copy elements to.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.ArrayList` cannot be cast automatically to the specified type.</exception>
  /// <returns>An array of the specified element type containing copies of the elements of the `System.Collections.ArrayList`.</returns>
  public Array ToArray(Type type);

  /// <summary>Sets the capacity to the actual number of elements in the `System.Collections.ArrayList`.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.ArrayList` is read-only. -or- The `System.Collections.ArrayList` has a fixed size.</exception>
  public void TrimToSize();
}
