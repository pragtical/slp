using System.Collections.Generic;

/// <summary>Represents a strongly typed list of objects that can be accessed by index. Provides methods to search, sort, and manipulate lists.</summary>
public class List<T> {

  /// <summary>Gets or sets the total number of elements the internal data structure can hold without resizing.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`System.Collections.Generic.List.Capacity` is set to a value that is less than `System.Collections.Generic.List.Count`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory available on the system.</exception>
  /// <returns>The number of elements that the `System.Collections.Generic.List` can contain before resizing is required.</returns>
  public int Capacity { get; set; }

  /// <summary>Gets the number of elements contained in the `System.Collections.Generic.List`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.List`.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `index` is equal to or greater than `System.Collections.Generic.List.Count`.</exception>
  /// <returns>The element at the specified index.</returns>
  public T Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.List` class that is empty and has the default initial capacity.</summary>
  public List();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.List` class that contains elements copied from the specified collection and has sufficient capacity to accommodate the number of elements copied.</summary>
  /// <param name="collection">The collection whose elements are copied to the new list.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public List(IEnumerable<T> collection);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.List` class that is empty and has the specified initial capacity.</summary>
  /// <param name="capacity">The number of elements that the new list can initially store.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than 0.</exception>
  public List(int capacity);

  /// <summary>Adds an object to the end of the `System.Collections.Generic.List`.</summary>
  /// <param name="item">The object to be added to the end of the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  public void Add(T item);

  /// <summary>Adds the elements of the specified collection to the end of the `System.Collections.Generic.List`.</summary>
  /// <param name="collection">The collection whose elements should be added to the end of the `System.Collections.Generic.List`. The collection itself cannot be `null`, but it can contain elements that are `null`, if type `T` is a reference type.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public void AddRange(IEnumerable<T> collection);

  /// <summary>Returns a read-only `System.Collections.ObjectModel.ReadOnlyCollection` wrapper for the current collection.</summary>
  /// <returns>An object that acts as a read-only wrapper around the current `System.Collections.Generic.List`.</returns>
  public ReadOnlyCollection<T> AsReadOnly();

  /// <summary>Searches a range of elements in the sorted `System.Collections.Generic.List` for an element using the specified comparer and returns the zero-based index of the element.</summary>
  /// <param name="index">The zero-based starting index of the range to search.</param>
  /// <param name="count">The length of the range to search.</param>
  /// <param name="item">The object to locate. The value can be `null` for reference types.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing elements, or `null` to use the default comparer `System.Collections.Generic.Comparer.Default`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range in the `System.Collections.Generic.List`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and the default comparer `System.Collections.Generic.Comparer.Default` cannot find an implementation of the `System.IComparable` generic interface or the `System.IComparable` interface for type `T`.</exception>
  /// <returns>The zero-based index of `item` in the sorted `System.Collections.Generic.List`, if `item` is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `item` or, if there is no larger element, the bitwise complement of `System.Collections.Generic.List.Count`.</returns>
  public int BinarySearch(int index, int count, T item, IComparer<T> comparer);

  /// <summary>Searches the entire sorted `System.Collections.Generic.List` for an element using the default comparer and returns the zero-based index of the element.</summary>
  /// <param name="item">The object to locate. The value can be `null` for reference types.</param>
  /// <exception cref="T:System.InvalidOperationException">The default comparer `System.Collections.Generic.Comparer.Default` cannot find an implementation of the `System.IComparable` generic interface or the `System.IComparable` interface for type `T`.</exception>
  /// <returns>The zero-based index of `item` in the sorted `System.Collections.Generic.List`, if `item` is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `item` or, if there is no larger element, the bitwise complement of `System.Collections.Generic.List.Count`.</returns>
  public int BinarySearch(T item);

  /// <summary>Searches the entire sorted `System.Collections.Generic.List` for an element using the specified comparer and returns the zero-based index of the element.</summary>
  /// <param name="item">The object to locate. The value can be `null` for reference types.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing elements. -or- `null` to use the default comparer `System.Collections.Generic.Comparer.Default`.</param>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and the default comparer `System.Collections.Generic.Comparer.Default` cannot find an implementation of the `System.IComparable` generic interface or the `System.IComparable` interface for type `T`.</exception>
  /// <returns>The zero-based index of `item` in the sorted `System.Collections.Generic.List`, if `item` is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `item` or, if there is no larger element, the bitwise complement of `System.Collections.Generic.List.Count`.</returns>
  public int BinarySearch(T item, IComparer<T> comparer);

  /// <summary>Removes all elements from the `System.Collections.Generic.List`.</summary>
  public void Clear();

  /// <summary>Determines whether an element is in the `System.Collections.Generic.List`.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  /// <returns>`true` if `item` is found in the `System.Collections.Generic.List`; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Converts the elements in the current `System.Collections.Generic.List` to another type, and returns a list containing the converted elements.</summary>
  /// <param name="converter">A `System.Converter` delegate that converts each element from one type to another type.</param>
  /// <exception cref="T:System.ArgumentNullException">`converter` is `null`.</exception>
  /// <returns>A `System.Collections.Generic.List` of the target type containing the converted elements from the current `System.Collections.Generic.List`.</returns>
  public List<TOutput> ConvertAll<TOutput>(Converter<T,TOutput> converter);

  /// <summary>Copies a range of elements from the `System.Collections.Generic.List` to a compatible one-dimensional array, starting at the specified index of the target array.</summary>
  /// <param name="index">The zero-based index in the source `System.Collections.Generic.List` at which copying begins.</param>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.List`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <param name="count">The number of elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `arrayIndex` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`index` is equal to or greater than the `System.Collections.Generic.List.Count` of the source `System.Collections.Generic.List`. -or- The number of elements from `index` to the end of the source `System.Collections.Generic.List` is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  public void CopyTo(int index, T[] array, int arrayIndex, int count);

  /// <summary>Copies the entire `System.Collections.Generic.List` to a compatible one-dimensional array, starting at the beginning of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.List`. The `System.Array` must have zero-based indexing.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.List` is greater than the number of elements that the destination `array` can contain.</exception>
  public void CopyTo(T[] array);

  /// <summary>Copies the entire `System.Collections.Generic.List` to a compatible one-dimensional array, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.List`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.List` is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int arrayIndex);

  /// <summary>Ensures that the capacity of this list is at least the specified `capacity`. If the current capacity is less than `capacity`, it is increased to at least the specified `capacity`.</summary>
  /// <param name="capacity">The minimum capacity to ensure.</param>
  /// <returns>The new capacity of this list.</returns>
  public int EnsureCapacity(int capacity);

  /// <summary>Determines whether the `System.Collections.Generic.List` contains elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the elements to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Generic.List` contains one or more elements that match the conditions defined by the specified predicate; otherwise, `false`.</returns>
  public bool Exists(Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the first occurrence within the entire `System.Collections.Generic.List`.</summary>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The first element that matches the conditions defined by the specified predicate, if found; otherwise, the default value for type `T`.</returns>
  public T Find(Predicate<T> match);

  /// <summary>Retrieves all the elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the elements to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>A `System.Collections.Generic.List` containing all the elements that match the conditions defined by the specified predicate, if found; otherwise, an empty `System.Collections.Generic.List`.</returns>
  public List<T> FindAll(Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the range of elements in the `System.Collections.Generic.List` that starts at the specified index and contains the specified number of elements.</summary>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for the `System.Collections.Generic.List`. -or- `count` is less than 0. -or- `startIndex` and `count` do not specify a valid section in the `System.Collections.Generic.List`.</exception>
  /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public int FindIndex(int startIndex, int count, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the range of elements in the `System.Collections.Generic.List` that extends from the specified index to the last element.</summary>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for the `System.Collections.Generic.List`.</exception>
  /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public int FindIndex(int startIndex, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the entire `System.Collections.Generic.List`.</summary>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public int FindIndex(Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the last occurrence within the entire `System.Collections.Generic.List`.</summary>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The last element that matches the conditions defined by the specified predicate, if found; otherwise, the default value for type `T`.</returns>
  public T FindLast(Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the range of elements in the `System.Collections.Generic.List` that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for the `System.Collections.Generic.List`. -or- `count` is less than 0. -or- `startIndex` and `count` do not specify a valid section in the `System.Collections.Generic.List`.</exception>
  /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public int FindLastIndex(int startIndex, int count, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the range of elements in the `System.Collections.Generic.List` that extends from the first element to the specified index.</summary>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for the `System.Collections.Generic.List`.</exception>
  /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public int FindLastIndex(int startIndex, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the entire `System.Collections.Generic.List`.</summary>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public int FindLastIndex(Predicate<T> match);

  /// <summary>Performs the specified action on each element of the `System.Collections.Generic.List`.</summary>
  /// <param name="action">The `System.Action` delegate to perform on each element of the `System.Collections.Generic.List`.</param>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An element in the collection has been modified.</exception>
  public void ForEach(Action<T> action);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.List`.</summary>
  /// <returns>A `System.Collections.Generic.List.Enumerator` for the `System.Collections.Generic.List`.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Creates a shallow copy of a range of elements in the source `System.Collections.Generic.List`.</summary>
  /// <param name="index">The zero-based `System.Collections.Generic.List` index at which the range starts.</param>
  /// <param name="count">The number of elements in the range.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range of elements in the `System.Collections.Generic.List`.</exception>
  /// <returns>A shallow copy of a range of elements in the source `System.Collections.Generic.List`.</returns>
  public List<T> GetRange(int index, int count);

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the entire `System.Collections.Generic.List`.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  /// <returns>The zero-based index of the first occurrence of `item` within the entire `System.Collections.Generic.List`, if found; otherwise, -1.</returns>
  public int IndexOf(T item);

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the `System.Collections.Generic.List` that extends from the specified index to the last element.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  /// <param name="index">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the `System.Collections.Generic.List`.</exception>
  /// <returns>The zero-based index of the first occurrence of `item` within the range of elements in the `System.Collections.Generic.List` that extends from `index` to the last element, if found; otherwise, -1.</returns>
  public int IndexOf(T item, int index);

  /// <summary>Searches for the specified object and returns the zero-based index of the first occurrence within the range of elements in the `System.Collections.Generic.List` that starts at the specified index and contains the specified number of elements.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  /// <param name="index">The zero-based starting index of the search. 0 (zero) is valid in an empty list.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the `System.Collections.Generic.List`. -or- `count` is less than 0. -or- `index` and `count` do not specify a valid section in the `System.Collections.Generic.List`.</exception>
  /// <returns>The zero-based index of the first occurrence of `item` within the range of elements in the `System.Collections.Generic.List` that starts at `index` and contains `count` number of elements, if found; otherwise, -1.</returns>
  public int IndexOf(T item, int index, int count);

  /// <summary>Inserts an element into the `System.Collections.Generic.List` at the specified index.</summary>
  /// <param name="index">The zero-based index at which `item` should be inserted.</param>
  /// <param name="item">The object to insert. The value can be `null` for reference types.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `index` is greater than `System.Collections.Generic.List.Count`.</exception>
  public void Insert(int index, T item);

  /// <summary>Inserts the elements of a collection into the `System.Collections.Generic.List` at the specified index.</summary>
  /// <param name="index">The zero-based index at which the new elements should be inserted.</param>
  /// <param name="collection">The collection whose elements should be inserted into the `System.Collections.Generic.List`. The collection itself cannot be `null`, but it can contain elements that are `null`, if type `T` is a reference type.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `index` is greater than `System.Collections.Generic.List.Count`.</exception>
  public void InsertRange(int index, IEnumerable<T> collection);

  /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the entire `System.Collections.Generic.List`.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  /// <returns>The zero-based index of the last occurrence of `item` within the entire the `System.Collections.Generic.List`, if found; otherwise, -1.</returns>
  public int LastIndexOf(T item);

  /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the range of elements in the `System.Collections.Generic.List` that extends from the first element to the specified index.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  /// <param name="index">The zero-based starting index of the backward search.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the `System.Collections.Generic.List`.</exception>
  /// <returns>The zero-based index of the last occurrence of `item` within the range of elements in the `System.Collections.Generic.List` that extends from the first element to `index`, if found; otherwise, -1.</returns>
  public int LastIndexOf(T item, int index);

  /// <summary>Searches for the specified object and returns the zero-based index of the last occurrence within the range of elements in the `System.Collections.Generic.List` that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  /// <param name="index">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the `System.Collections.Generic.List`. -or- `count` is less than 0. -or- `index` and `count` do not specify a valid section in the `System.Collections.Generic.List`.</exception>
  /// <returns>The zero-based index of the last occurrence of `item` within the range of elements in the `System.Collections.Generic.List` that contains `count` number of elements and ends at `index`, if found; otherwise, -1.</returns>
  public int LastIndexOf(T item, int index, int count);

  /// <summary>Removes the first occurrence of a specific object from the `System.Collections.Generic.List`.</summary>
  /// <param name="item">The object to remove from the `System.Collections.Generic.List`. The value can be `null` for reference types.</param>
  /// <returns>`true` if `item` is successfully removed; otherwise, `false`. This method also returns `false` if `item` was not found in the `System.Collections.Generic.List`.</returns>
  public bool Remove(T item);

  /// <summary>Removes all the elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions of the elements to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The number of elements removed from the `System.Collections.Generic.List`.</returns>
  public int RemoveAll(Predicate<T> match);

  /// <summary>Removes the element at the specified index of the `System.Collections.Generic.List`.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `index` is equal to or greater than `System.Collections.Generic.List.Count`.</exception>
  public void RemoveAt(int index);

  /// <summary>Removes a range of elements from the `System.Collections.Generic.List`.</summary>
  /// <param name="index">The zero-based starting index of the range of elements to remove.</param>
  /// <param name="count">The number of elements to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range of elements in the `System.Collections.Generic.List`.</exception>
  public void RemoveRange(int index, int count);

  /// <summary>Reverses the order of the elements in the entire `System.Collections.Generic.List`.</summary>
  public void Reverse();

  /// <summary>Reverses the order of the elements in the specified range.</summary>
  /// <param name="index">The zero-based starting index of the range to reverse.</param>
  /// <param name="count">The number of elements in the range to reverse.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range of elements in the `System.Collections.Generic.List`.</exception>
  public void Reverse(int index, int count);

  /// <summary>Creates a shallow copy of a range of elements in the source `System.Collections.Generic.List`.</summary>
  /// <param name="start">The zero-based `System.Collections.Generic.List` index at which the range starts.</param>
  /// <param name="length">The length of the range.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is less than 0. -or- `length` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`start` and `length` do not denote a valid range of elements in the `System.Collections.Generic.List`.</exception>
  /// <returns>A shallow copy of a range of elements in the source `System.Collections.Generic.List`.</returns>
  public List<T> Slice(int start, int length);

  /// <summary>Sorts the elements in the entire `System.Collections.Generic.List` using the default comparer.</summary>
  /// <exception cref="T:System.InvalidOperationException">The default comparer `System.Collections.Generic.Comparer.Default` cannot find an implementation of the `System.IComparable` generic interface or the `System.IComparable` interface for type `T`.</exception>
  public void Sort();

  /// <summary>Sorts the elements in the entire `System.Collections.Generic.List` using the specified comparer.</summary>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing elements, or `null` to use the default comparer `System.Collections.Generic.Comparer.Default`.</param>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and the default comparer `System.Collections.Generic.Comparer.Default` cannot find implementation of the `System.IComparable` generic interface or the `System.IComparable` interface for type `T`.</exception>
  /// <exception cref="T:System.ArgumentException">The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  public void Sort(IComparer<T> comparer);

  /// <summary>Sorts the elements in the entire `System.Collections.Generic.List` using the specified `System.Comparison`.</summary>
  /// <param name="comparison">The `System.Comparison` to use when comparing elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`comparison` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The implementation of `comparison` caused an error during the sort. For example, `comparison` might not return 0 when comparing an item with itself.</exception>
  public void Sort(Comparison<T> comparison);

  /// <summary>Sorts the elements in a range of elements in `System.Collections.Generic.List` using the specified comparer.</summary>
  /// <param name="index">The zero-based starting index of the range to sort.</param>
  /// <param name="count">The length of the range to sort.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing elements, or `null` to use the default comparer `System.Collections.Generic.Comparer.Default`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0. -or- `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not specify a valid range in the `System.Collections.Generic.List`. -or- The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and the default comparer `System.Collections.Generic.Comparer.Default` cannot find implementation of the `System.IComparable` generic interface or the `System.IComparable` interface for type `T`.</exception>
  public void Sort(int index, int count, IComparer<T> comparer);

  /// <summary>Copies the elements of the `System.Collections.Generic.List` to a new array.</summary>
  /// <returns>An array containing copies of the elements of the `System.Collections.Generic.List`.</returns>
  public T[] ToArray();

  /// <summary>Sets the capacity to the actual number of elements in the `System.Collections.Generic.List`, if that number is less than a threshold value.</summary>
  public void TrimExcess();

  /// <summary>Determines whether every element in the `System.Collections.Generic.List` matches the conditions defined by the specified predicate.</summary>
  /// <param name="match">The `System.Predicate` delegate that defines the conditions to check against the elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>`true` if every element in the `System.Collections.Generic.List` matches the conditions defined by the specified predicate; otherwise, `false`. If the list has no elements, the return value is `true`.</returns>
  public bool TrueForAll(Predicate<T> match);

  /// <summary>Enumerates the elements of a `System.Collections.Generic.List`.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element in the `System.Collections.Generic.List` at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases all resources used by the `System.Collections.Generic.List.Enumerator`.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.List`.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
