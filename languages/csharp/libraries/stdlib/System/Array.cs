using System;

/// <summary>Provides methods for creating, manipulating, searching, and sorting arrays, thereby serving as the base class for all arrays in the common language runtime.</summary>
public class Array {

  /// <summary>Gets a value indicating whether the `System.Array` has a fixed size.</summary>
  /// <returns>This property is always `true` for all arrays.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Gets a value indicating whether the `System.Array` is read-only.</summary>
  /// <returns>This property is always `false` for all arrays.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether access to the `System.Array` is synchronized (thread safe).</summary>
  /// <returns>This property is always `false` for all arrays.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets the total number of elements in all the dimensions of the `System.Array`.</summary>
  /// <exception cref="T:System.OverflowException">The array is multidimensional and contains more than `System.Int32.MaxValue` elements.</exception>
  /// <returns>The total number of elements in all the dimensions of the `System.Array`; zero if there are no elements in the array.</returns>
  public int Length { get; }

  /// <summary>Gets a 64-bit integer that represents the total number of elements in all the dimensions of the `System.Array`.</summary>
  /// <returns>A 64-bit integer that represents the total number of elements in all the dimensions of the `System.Array`.</returns>
  public long LongLength { get; }

  /// <summary>Gets the maximum number of elements that may be contained in an array.</summary>
  /// <returns>The maximum count of elements allowed in any array.</returns>
  public static int MaxLength { get; }

  /// <summary>Gets the rank (number of dimensions) of the `System.Array`. For example, a one-dimensional array returns 1, a two-dimensional array returns 2, and so on.</summary>
  /// <returns>The rank (number of dimensions) of the `System.Array`.</returns>
  public int Rank { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Array`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Array`.</returns>
  public object SyncRoot { get; }

  /// <summary>Returns a read-only wrapper for the specified array.</summary>
  /// <param name="array">The one-dimensional, zero-based array to wrap in a read-only `System.Collections.ObjectModel.ReadOnlyCollection` wrapper.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <returns>A read-only `System.Collections.ObjectModel.ReadOnlyCollection` wrapper for the specified array.</returns>
  public static ReadOnlyCollection<T> AsReadOnly<T>(T[] array);

  /// <summary>Searches a range of elements in a one-dimensional sorted array for a value, using the `System.IComparable` interface implemented by each element of the array and by the specified value.</summary>
  /// <param name="array">The sorted one-dimensional `System.Array` to search.</param>
  /// <param name="index">The starting index of the range to search.</param>
  /// <param name="length">The length of the range to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`. -or- `value` is of a type that is not compatible with the elements of `array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`value` does not implement the `System.IComparable` interface, and the search encounters an element that does not implement the `System.IComparable` interface.</exception>
  /// <returns>The index of the specified `value` in the specified `array`, if `value` is found; otherwise, a negative number. If `value` is not found and `value` is less than one or more elements in `array`, the negative number returned is the bitwise complement of the index of the first element that is larger than `value`. If `value` is not found and `value` is greater than all elements in `array`, the negative number returned is the bitwise complement of (the index of the last element plus 1). If this method is called with a non-sorted `array`, the return value can be incorrect and a negative number could be returned, even if `value` is present in `array`.</returns>
  public static int BinarySearch(Array array, int index, int length, object value);

  /// <summary>Searches a range of elements in a one-dimensional sorted array for a value, using the specified `System.Collections.IComparer` interface.</summary>
  /// <param name="array">The sorted one-dimensional `System.Array` to search.</param>
  /// <param name="index">The starting index of the range to search.</param>
  /// <param name="length">The length of the range to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing elements. -or- `null` to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`. -or- `comparer` is `null`, and `value` is of a type that is not compatible with the elements of `array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, `value` does not implement the `System.IComparable` interface, and the search encounters an element that does not implement the `System.IComparable` interface.</exception>
  /// <returns>The index of the specified `value` in the specified `array`, if `value` is found; otherwise, a negative number. If `value` is not found and `value` is less than one or more elements in `array`, the negative number returned is the bitwise complement of the index of the first element that is larger than `value`. If `value` is not found and `value` is greater than all elements in `array`, the negative number returned is the bitwise complement of (the index of the last element plus 1). If this method is called with a non-sorted `array`, the return value can be incorrect and a negative number could be returned, even if `value` is present in `array`.</returns>
  public static int BinarySearch(Array array, int index, int length, object value, IComparer comparer);

  /// <summary>Searches an entire one-dimensional sorted array for a specific element, using the `System.IComparable` interface implemented by each element of the array and by the specified object.</summary>
  /// <param name="array">The sorted one-dimensional `System.Array` to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is of a type that is not compatible with the elements of `array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`value` does not implement the `System.IComparable` interface, and the search encounters an element that does not implement the `System.IComparable` interface.</exception>
  /// <returns>The index of the specified `value` in the specified `array`, if `value` is found; otherwise, a negative number. If `value` is not found and `value` is less than one or more elements in `array`, the negative number returned is the bitwise complement of the index of the first element that is larger than `value`. If `value` is not found and `value` is greater than all elements in `array`, the negative number returned is the bitwise complement of (the index of the last element plus 1). If this method is called with a non-sorted `array`, the return value can be incorrect and a negative number could be returned, even if `value` is present in `array`.</returns>
  public static int BinarySearch(Array array, object value);

  /// <summary>Searches an entire one-dimensional sorted array for a value using the specified `System.Collections.IComparer` interface.</summary>
  /// <param name="array">The sorted one-dimensional `System.Array` to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing elements. -or- `null` to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentException">`comparer` is `null`, and `value` is of a type that is not compatible with the elements of `array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, `value` does not implement the `System.IComparable` interface, and the search encounters an element that does not implement the `System.IComparable` interface.</exception>
  /// <returns>The index of the specified `value` in the specified `array`, if `value` is found; otherwise, a negative number. If `value` is not found and `value` is less than one or more elements in `array`, the negative number returned is the bitwise complement of the index of the first element that is larger than `value`. If `value` is not found and `value` is greater than all elements in `array`, the negative number returned is the bitwise complement of (the index of the last element plus 1). If this method is called with a non-sorted `array`, the return value can be incorrect and a negative number could be returned, even if `value` is present in `array`.</returns>
  public static int BinarySearch(Array array, object value, IComparer comparer);

  /// <summary>Searches a range of elements in a one-dimensional sorted array for a value, using the `System.IComparable` generic interface implemented by each element of the `System.Array` and by the specified value.</summary>
  /// <param name="array">The sorted one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="index">The starting index of the range to search.</param>
  /// <param name="length">The length of the range to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`. -or- `value` is of a type that is not compatible with the elements of `array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`T` does not implement the `System.IComparable` generic interface.</exception>
  /// <returns>The index of the specified `value` in the specified `array`, if `value` is found; otherwise, a negative number. If `value` is not found and `value` is less than one or more elements in `array`, the negative number returned is the bitwise complement of the index of the first element that is larger than `value`. If `value` is not found and `value` is greater than all elements in `array`, the negative number returned is the bitwise complement of (the index of the last element plus 1). If this method is called with a non-sorted `array`, the return value can be incorrect and a negative number could be returned, even if `value` is present in `array`.</returns>
  public static int BinarySearch<T>(T[] array, int index, int length, T value);

  /// <summary>Searches a range of elements in a one-dimensional sorted array for a value, using the specified `System.Collections.Generic.IComparer` generic interface.</summary>
  /// <param name="array">The sorted one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="index">The starting index of the range to search.</param>
  /// <param name="length">The length of the range to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing elements. -or- `null` to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`. -or- `comparer` is `null`, and `value` is of a type that is not compatible with the elements of `array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and `T` does not implement the `System.IComparable` generic interface.</exception>
  /// <returns>The index of the specified `value` in the specified `array`, if `value` is found; otherwise, a negative number. If `value` is not found and `value` is less than one or more elements in `array`, the negative number returned is the bitwise complement of the index of the first element that is larger than `value`. If `value` is not found and `value` is greater than all elements in `array`, the negative number returned is the bitwise complement of (the index of the last element plus 1). If this method is called with a non-sorted `array`, the return value can be incorrect and a negative number could be returned, even if `value` is present in `array`.</returns>
  public static int BinarySearch<T>(T[] array, int index, int length, T value, IComparer<T> comparer);

  /// <summary>Searches an entire one-dimensional sorted array for a specific element, using the `System.IComparable` generic interface implemented by each element of the `System.Array` and by the specified object.</summary>
  /// <param name="array">The sorted one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`T` does not implement the `System.IComparable` generic interface.</exception>
  /// <returns>The index of the specified `value` in the specified `array`, if `value` is found; otherwise, a negative number. If `value` is not found and `value` is less than one or more elements in `array`, the negative number returned is the bitwise complement of the index of the first element that is larger than `value`. If `value` is not found and `value` is greater than all elements in `array`, the negative number returned is the bitwise complement of (the index of the last element plus 1). If this method is called with a non-sorted `array`, the return value can be incorrect and a negative number could be returned, even if `value` is present in `array`.</returns>
  public static int BinarySearch<T>(T[] array, T value);

  /// <summary>Searches an entire one-dimensional sorted array for a value using the specified `System.Collections.Generic.IComparer` generic interface.</summary>
  /// <param name="array">The sorted one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` implementation to use when comparing elements. -or- `null` to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`comparer` is `null`, and `value` is of a type that is not compatible with the elements of `array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and `T` does not implement the `System.IComparable` generic interface</exception>
  /// <returns>The index of the specified `value` in the specified `array`, if `value` is found; otherwise, a negative number. If `value` is not found and `value` is less than one or more elements in `array`, the negative number returned is the bitwise complement of the index of the first element that is larger than `value`. If `value` is not found and `value` is greater than all elements in `array`, the negative number returned is the bitwise complement of (the index of the last element plus 1). If this method is called with a non-sorted `array`, the return value can be incorrect and a negative number could be returned, even if `value` is present in `array`.</returns>
  public static int BinarySearch<T>(T[] array, T value, IComparer<T> comparer);

  /// <summary>Clears the contents of an array.</summary>
  /// <param name="array">The array to clear.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  public static void Clear(Array array);

  /// <summary>Sets a range of elements in an array to the default value of each element type.</summary>
  /// <param name="array">The array whose elements need to be cleared.</param>
  /// <param name="index">The starting index of the range of elements to clear.</param>
  /// <param name="length">The number of elements to clear.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero. -or- The sum of `index` and `length` is greater than the size of `array`.</exception>
  public static void Clear(Array array, int index, int length);

  /// <summary>Creates a shallow copy of the `System.Array`.</summary>
  /// <returns>A shallow copy of the `System.Array`.</returns>
  public object Clone();

  /// <summary>Copies a range of elements from an `System.Array` starting at the specified source index and pastes them to another `System.Array` starting at the specified destination index. Guarantees that all changes are undone if the copy does not succeed completely.</summary>
  /// <param name="sourceArray">The `System.Array` that contains the data to copy.</param>
  /// <param name="sourceIndex">A 32-bit integer that represents the index in `sourceArray` at which copying begins.</param>
  /// <param name="destinationArray">The `System.Array` that receives the data.</param>
  /// <param name="destinationIndex">A 32-bit integer that represents the index in `destinationArray` at which storing begins.</param>
  /// <param name="length">A 32-bit integer that represents the number of elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceArray` is `null`. -or- `destinationArray` is `null`.</exception>
  /// <exception cref="T:System.RankException">`sourceArray` and `destinationArray` have different ranks.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">The `sourceArray` type is neither the same as nor derived from the `destinationArray` type.</exception>
  /// <exception cref="T:System.InvalidCastException">At least one element in `sourceArray` cannot be cast to the type of `destinationArray`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sourceIndex` is less than the lower bound of the first dimension of `sourceArray`. -or- `destinationIndex` is less than the lower bound of the first dimension of `destinationArray`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`length` is greater than the number of elements from `sourceIndex` to the end of `sourceArray`. -or- `length` is greater than the number of elements from `destinationIndex` to the end of `destinationArray`.</exception>
  public static void ConstrainedCopy(Array sourceArray, int sourceIndex, Array destinationArray, int destinationIndex, int length);

  /// <summary>Converts an array of one type to an array of another type.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to convert to a target type.</param>
  /// <param name="converter">A `System.Converter` that converts each element from one type to another type.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `converter` is `null`.</exception>
  /// <returns>An array of the target type containing the converted elements from the source array.</returns>
  public static TOutput[] ConvertAll<TInput,TOutput>(TInput[] array, Converter<TInput,TOutput> converter);

  /// <summary>Copies a range of elements from an `System.Array` starting at the first element and pastes them into another `System.Array` starting at the first element. The length is specified as a 32-bit integer.</summary>
  /// <param name="sourceArray">The `System.Array` that contains the data to copy.</param>
  /// <param name="destinationArray">The `System.Array` that receives the data.</param>
  /// <param name="length">A 32-bit integer that represents the number of elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceArray` is `null`. -or- `destinationArray` is `null`.</exception>
  /// <exception cref="T:System.RankException">`sourceArray` and `destinationArray` have different ranks.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">`sourceArray` and `destinationArray` are of incompatible types.</exception>
  /// <exception cref="T:System.InvalidCastException">At least one element in `sourceArray` cannot be cast to the type of `destinationArray`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`length` is greater than the number of elements in `sourceArray`. -or- `length` is greater than the number of elements in `destinationArray`.</exception>
  public static void Copy(Array sourceArray, Array destinationArray, int length);

  /// <summary>Copies a range of elements from an `System.Array` starting at the first element and pastes them into another `System.Array` starting at the first element. The length is specified as a 64-bit integer.</summary>
  /// <param name="sourceArray">The `System.Array` that contains the data to copy.</param>
  /// <param name="destinationArray">The `System.Array` that receives the data.</param>
  /// <param name="length">A 64-bit integer that represents the number of elements to copy. The integer must be between zero and `System.Int32.MaxValue`, inclusive.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceArray` is `null`. -or- `destinationArray` is `null`.</exception>
  /// <exception cref="T:System.RankException">`sourceArray` and `destinationArray` have different ranks.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">`sourceArray` and `destinationArray` are of incompatible types.</exception>
  /// <exception cref="T:System.InvalidCastException">At least one element in `sourceArray` cannot be cast to the type of `destinationArray`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is less than 0 or greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentException">`length` is greater than the number of elements in `sourceArray`. -or- `length` is greater than the number of elements in `destinationArray`.</exception>
  public static void Copy(Array sourceArray, Array destinationArray, long length);

  /// <summary>Copies a range of elements from an `System.Array` starting at the specified source index and pastes them to another `System.Array` starting at the specified destination index. The length and the indexes are specified as 32-bit integers.</summary>
  /// <param name="sourceArray">The `System.Array` that contains the data to copy.</param>
  /// <param name="sourceIndex">A 32-bit integer that represents the index in `sourceArray` at which copying begins.</param>
  /// <param name="destinationArray">The `System.Array` that receives the data.</param>
  /// <param name="destinationIndex">A 32-bit integer that represents the index in `destinationArray` at which storing begins.</param>
  /// <param name="length">A 32-bit integer that represents the number of elements to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceArray` is `null`. -or- `destinationArray` is `null`.</exception>
  /// <exception cref="T:System.RankException">`sourceArray` and `destinationArray` have different ranks.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">`sourceArray` and `destinationArray` are of incompatible types.</exception>
  /// <exception cref="T:System.InvalidCastException">At least one element in `sourceArray` cannot be cast to the type of `destinationArray`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sourceIndex` is less than the lower bound of the first dimension of `sourceArray`. -or- `destinationIndex` is less than the lower bound of the first dimension of `destinationArray`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`length` is greater than the number of elements from `sourceIndex` to the end of `sourceArray`. -or- `length` is greater than the number of elements from `destinationIndex` to the end of `destinationArray`.</exception>
  public static void Copy(Array sourceArray, int sourceIndex, Array destinationArray, int destinationIndex, int length);

  /// <summary>Copies a range of elements from an `System.Array` starting at the specified source index and pastes them to another `System.Array` starting at the specified destination index. The length and the indexes are specified as 64-bit integers.</summary>
  /// <param name="sourceArray">The `System.Array` that contains the data to copy.</param>
  /// <param name="sourceIndex">A 64-bit integer that represents the index in `sourceArray` at which copying begins.</param>
  /// <param name="destinationArray">The `System.Array` that receives the data.</param>
  /// <param name="destinationIndex">A 64-bit integer that represents the index in `destinationArray` at which storing begins.</param>
  /// <param name="length">A 64-bit integer that represents the number of elements to copy. The integer must be between zero and `System.Int32.MaxValue`, inclusive.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceArray` is `null`. -or- `destinationArray` is `null`.</exception>
  /// <exception cref="T:System.RankException">`sourceArray` and `destinationArray` have different ranks.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">`sourceArray` and `destinationArray` are of incompatible types.</exception>
  /// <exception cref="T:System.InvalidCastException">At least one element in `sourceArray` cannot be cast to the type of `destinationArray`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`sourceIndex` is outside the range of valid indexes for the `sourceArray`. -or- `destinationIndex` is outside the range of valid indexes for the `destinationArray`. -or- `length` is less than 0 or greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentException">`length` is greater than the number of elements from `sourceIndex` to the end of `sourceArray`. -or- `length` is greater than the number of elements from `destinationIndex` to the end of `destinationArray`.</exception>
  public static void Copy(Array sourceArray, long sourceIndex, Array destinationArray, long destinationIndex, long length);

  /// <summary>Copies all the elements of the current one-dimensional array to the specified one-dimensional array starting at the specified destination array index. The index is specified as a 32-bit integer.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the current array.</param>
  /// <param name="index">A 32-bit integer that represents the index in the destination array at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source array is greater than the available number of elements from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">The type of the source `System.Array` cannot be cast automatically to the type of the destination `array`.</exception>
  /// <exception cref="T:System.RankException">The source array is multidimensional.</exception>
  /// <exception cref="T:System.InvalidCastException">At least one element in the source `System.Array` cannot be cast to the type of destination `array`.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Copies all the elements of the current one-dimensional array to the specified one-dimensional array starting at the specified destination array index. The index is specified as a 64-bit integer.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the current array.</param>
  /// <param name="index">A 64-bit integer that represents the index in the destination array at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for `array`.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source array is greater than the available number of elements from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">The type of the source `System.Array` cannot be cast automatically to the type of the destination `array`.</exception>
  /// <exception cref="T:System.RankException">The source `System.Array` is multidimensional.</exception>
  /// <exception cref="T:System.InvalidCastException">At least one element in the source `System.Array` cannot be cast to the type of destination `array`.</exception>
  public void CopyTo(Array array, long index);

  /// <summary>Creates a one-dimensional `System.Array` of the specified `System.Type` and length, with zero-based indexing.</summary>
  /// <param name="elementType">The `System.Type` of the `System.Array` to create.</param>
  /// <param name="length">The size of the `System.Array` to create.</param>
  /// <exception cref="T:System.ArgumentNullException">`elementType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`elementType` is not a valid `System.Type`.</exception>
  /// <exception cref="T:System.NotSupportedException">`elementType` is not supported. For example, `System.Void` is not supported. -or- `elementType` is an open generic type.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is less than zero.</exception>
  /// <returns>A new one-dimensional `System.Array` of the specified `System.Type` with the specified length, using zero-based indexing.</returns>
  public static Array CreateInstance(Type elementType, int length);

  /// <summary>Creates a two-dimensional `System.Array` of the specified `System.Type` and dimension lengths, with zero-based indexing.</summary>
  /// <param name="elementType">The `System.Type` of the `System.Array` to create.</param>
  /// <param name="length1">The size of the first dimension of the `System.Array` to create.</param>
  /// <param name="length2">The size of the second dimension of the `System.Array` to create.</param>
  /// <exception cref="T:System.ArgumentNullException">`elementType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`elementType` is not a valid `System.Type`.</exception>
  /// <exception cref="T:System.NotSupportedException">`elementType` is not supported. For example, `System.Void` is not supported. -or- `elementType` is an open generic type.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length1` is less than zero. -or- `length2` is less than zero.</exception>
  /// <returns>A new two-dimensional `System.Array` of the specified `System.Type` with the specified length for each dimension, using zero-based indexing.</returns>
  public static Array CreateInstance(Type elementType, int length1, int length2);

  /// <summary>Creates a three-dimensional `System.Array` of the specified `System.Type` and dimension lengths, with zero-based indexing.</summary>
  /// <param name="elementType">The `System.Type` of the `System.Array` to create.</param>
  /// <param name="length1">The size of the first dimension of the `System.Array` to create.</param>
  /// <param name="length2">The size of the second dimension of the `System.Array` to create.</param>
  /// <param name="length3">The size of the third dimension of the `System.Array` to create.</param>
  /// <exception cref="T:System.ArgumentNullException">`elementType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`elementType` is not a valid `System.Type`.</exception>
  /// <exception cref="T:System.NotSupportedException">`elementType` is not supported. For example, `System.Void` is not supported. -or- `elementType` is an open generic type.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length1` is less than zero. -or- `length2` is less than zero. -or- `length3` is less than zero.</exception>
  /// <returns>A new three-dimensional `System.Array` of the specified `System.Type` with the specified length for each dimension, using zero-based indexing.</returns>
  public static Array CreateInstance(Type elementType, int length1, int length2, int length3);

  /// <summary>Creates a multidimensional `System.Array` of the specified `System.Type` and dimension lengths, with zero-based indexing. The dimension lengths are specified in an array of 32-bit integers.</summary>
  /// <param name="elementType">The `System.Type` of the `System.Array` to create.</param>
  /// <param name="lengths">An array of 32-bit integers that represent the size of each dimension of the `System.Array` to create.</param>
  /// <exception cref="T:System.ArgumentNullException">`elementType` is `null`. -or- `lengths` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`elementType` is not a valid `System.Type`. -or- The `lengths` array contains less than one element.</exception>
  /// <exception cref="T:System.NotSupportedException">`elementType` is not supported. For example, `System.Void` is not supported. -or- `elementType` is an open generic type.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Any value in `lengths` is less than zero.</exception>
  /// <returns>A new multidimensional `System.Array` of the specified `System.Type` with the specified length for each dimension, using zero-based indexing.</returns>
  public static Array CreateInstance(Type elementType, params int[] lengths);

  /// <summary>Creates a multidimensional `System.Array` of the specified `System.Type` and dimension lengths, with the specified lower bounds.</summary>
  /// <param name="elementType">The `System.Type` of the `System.Array` to create.</param>
  /// <param name="lengths">A one-dimensional array that contains the size of each dimension of the `System.Array` to create.</param>
  /// <param name="lowerBounds">A one-dimensional array that contains the lower bound (starting index) of each dimension of the `System.Array` to create.</param>
  /// <exception cref="T:System.ArgumentNullException">`elementType` is `null`. -or- `lengths` is `null`. -or- `lowerBounds` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`elementType` is not a valid `System.Type`. -or- The `lengths` array contains less than one element. -or- The `lengths` and `lowerBounds` arrays do not contain the same number of elements.</exception>
  /// <exception cref="T:System.NotSupportedException">`elementType` is not supported. For example, `System.Void` is not supported. -or- `elementType` is an open generic type.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Any value in `lengths` is less than zero. -or- Any value in `lowerBounds` is very large, such that the sum of a dimension's lower bound and length is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A new multidimensional `System.Array` of the specified `System.Type` with the specified length and lower bound for each dimension.</returns>
  public static Array CreateInstance(Type elementType, int[] lengths, int[] lowerBounds);

  /// <summary>Creates a multidimensional `System.Array` of the specified `System.Type` and dimension lengths, with zero-based indexing. The dimension lengths are specified in an array of 64-bit integers.</summary>
  /// <param name="elementType">The `System.Type` of the `System.Array` to create.</param>
  /// <param name="lengths">An array of 64-bit integers that represent the size of each dimension of the `System.Array` to create. Each integer in the array must be between zero and `System.Int32.MaxValue`, inclusive.</param>
  /// <exception cref="T:System.ArgumentNullException">`elementType` is `null`. -or- `lengths` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`elementType` is not a valid `System.Type`. -or- The `lengths` array contains less than one element.</exception>
  /// <exception cref="T:System.NotSupportedException">`elementType` is not supported. For example, `System.Void` is not supported. -or- `elementType` is an open generic type.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Any value in `lengths` is less than zero or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A new multidimensional `System.Array` of the specified `System.Type` with the specified length for each dimension, using zero-based indexing.</returns>
  public static Array CreateInstance(Type elementType, params long[] lengths);

  /// <summary>Creates a one-dimensional `System.Array` of the specified array type and length, with zero-based indexing.</summary>
  /// <param name="arrayType">The type of the array (not of the array element type).</param>
  /// <param name="length">The size of the `System.Array` to create.</param>
  /// <exception cref="T:System.ArgumentNullException">`arrayType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`length` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">`arrayType` is not an array type. -or- `arrayType` is not one-dimensional array.</exception>
  /// <returns>A new one-dimensional `System.Array` of the specified `System.Type` with the specified length.</returns>
  public static Array CreateInstanceFromArrayType(Type arrayType, int length);

  /// <summary>Creates a multidimensional `System.Array` of the specified `System.Type` and dimension lengths, with zero-based indexing.</summary>
  /// <param name="arrayType">The type of the array (not of the array element type).</param>
  /// <param name="lengths">The dimension lengths, specified in an array of 32-bit integers.</param>
  /// <exception cref="T:System.ArgumentNullException">`arrayType` is `null`. -or- `lengths` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Any value in `lengths` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The lengths array is empty. -or- `arrayType` is not an array type. -or- `arrayType` rank does not match `lengths` length.</exception>
  /// <returns>A new multidimensional `System.Array` of the specified Type with the specified length for each dimension, using zero-based indexing.</returns>
  public static Array CreateInstanceFromArrayType(Type arrayType, params int[] lengths);

  /// <summary>Creates a multidimensional `System.Array` of the specified `System.Type` and dimension lengths, with the specified lower bounds.</summary>
  /// <param name="arrayType">The type of the array (not of the array element type).</param>
  /// <param name="lengths">The dimension lengths, specified in an array of 32-bit integers.</param>
  /// <param name="lowerBounds">A one-dimensional array that contains the lower bound (starting index) of each dimension of the `System.Array` to create.</param>
  /// <exception cref="T:System.ArgumentNullException">`arrayType` is `null`. -or- `lengths` is `null`. -or- `lowerBounds` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `lengths` and `lowerBounds` arrays do not contain the same number of elements. -or- The lengths array is empty. -or- `arrayType` is not an array type. -or- `arrayType` rank does not match `lengths` length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Any value in `lengths` is less than zero.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Native AOT: any value in `lowerBounds` is different than zero.</exception>
  /// <returns>A new multidimensional `System.Array` of the specified `System.Type` with the specified length and lower bound for each dimension.</returns>
  public static Array CreateInstanceFromArrayType(Type arrayType, int[] lengths, int[] lowerBounds);

  /// <summary>Returns an empty array.</summary>
  /// <returns>An empty array.</returns>
  public static T[] Empty<T>();

  /// <summary>Determines whether the specified array contains elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="match">The `System.Predicate` that defines the conditions of the elements to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <returns>`true` if `array` contains one or more elements that match the conditions defined by the specified predicate; otherwise, `false`.</returns>
  public static bool Exists<T>(T[] array, Predicate<T> match);

  /// <summary>Assigns the given `value` of type `T` to each element of the specified `array`.</summary>
  /// <param name="array">The array to be filled.</param>
  /// <param name="value">The value to assign to each array element.</param>
  public static void Fill<T>(T[] array, T value);

  /// <summary>Assigns the given `value` of type `T` to the elements of the specified `array` that are within the range of `startIndex` (inclusive) and the next `count` number of indices.</summary>
  /// <param name="array">The array to be filled.</param>
  /// <param name="value">The new value for the elements in the specified range.</param>
  /// <param name="startIndex">A 32-bit integer that represents the index in `array` at which filling begins.</param>
  /// <param name="count">The number of elements to copy.</param>
  public static void Fill<T>(T[] array, T value, int startIndex, int count);

  /// <summary>Retrieves all the elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="match">The `System.Predicate` that defines the conditions of the elements to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <returns>An `System.Array` containing all the elements that match the conditions defined by the specified predicate, if found; otherwise, an empty `System.Array`.</returns>
  public static T[] FindAll<T>(T[] array, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the range of elements in the `System.Array` that starts at the specified index and contains the specified number of elements.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="match">The `System.Predicate` that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `array`.</exception>
  /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public static int FindIndex<T>(T[] array, int startIndex, int count, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the range of elements in the `System.Array` that extends from the specified index to the last element.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="startIndex">The zero-based starting index of the search.</param>
  /// <param name="match">The `System.Predicate` that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`.</exception>
  /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public static int FindIndex<T>(T[] array, int startIndex, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the first occurrence within the entire `System.Array`.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="match">The `System.Predicate` that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <returns>The zero-based index of the first occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public static int FindIndex<T>(T[] array, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the range of elements in the `System.Array` that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <param name="match">The `System.Predicate` that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `array`.</exception>
  /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public static int FindLastIndex<T>(T[] array, int startIndex, int count, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the range of elements in the `System.Array` that extends from the first element to the specified index.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="match">The `System.Predicate` that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`.</exception>
  /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public static int FindLastIndex<T>(T[] array, int startIndex, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the zero-based index of the last occurrence within the entire `System.Array`.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="match">The `System.Predicate` that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <returns>The zero-based index of the last occurrence of an element that matches the conditions defined by `match`, if found; otherwise, -1.</returns>
  public static int FindLastIndex<T>(T[] array, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the last occurrence within the entire `System.Array`.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="match">The `System.Predicate` that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <returns>The last element that matches the conditions defined by the specified predicate, if found; otherwise, the default value for type `T`.</returns>
  public static T FindLast<T>(T[] array, Predicate<T> match);

  /// <summary>Searches for an element that matches the conditions defined by the specified predicate, and returns the first occurrence within the entire `System.Array`.</summary>
  /// <param name="array">The one-dimensional, zero-based array to search.</param>
  /// <param name="match">The predicate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <returns>The first element that matches the conditions defined by the specified predicate, if found; otherwise, the default value for type `T`.</returns>
  public static T Find<T>(T[] array, Predicate<T> match);

  /// <summary>Performs the specified action on each element of the specified array.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` on whose elements the action is to be performed.</param>
  /// <param name="action">The `System.Action` to perform on each element of `array`.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `action` is `null`.</exception>
  public static void ForEach<T>(T[] array, Action<T> action);

  /// <summary>Returns an `System.Collections.IEnumerator` for the `System.Array`.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the `System.Array`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Gets a 32-bit integer that represents the number of elements in the specified dimension of the `System.Array`.</summary>
  /// <param name="dimension">A zero-based dimension of the `System.Array` whose length needs to be determined.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`dimension` is less than zero. -or- `dimension` is equal to or greater than `System.Array.Rank`.</exception>
  /// <returns>A 32-bit integer that represents the number of elements in the specified dimension.</returns>
  public int GetLength(int dimension);

  /// <summary>Gets a 64-bit integer that represents the number of elements in the specified dimension of the `System.Array`.</summary>
  /// <param name="dimension">A zero-based dimension of the `System.Array` whose length needs to be determined.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`dimension` is less than zero. -or- `dimension` is equal to or greater than `System.Array.Rank`.</exception>
  /// <returns>A 64-bit integer that represents the number of elements in the specified dimension.</returns>
  public long GetLongLength(int dimension);

  /// <summary>Gets the index of the first element of the specified dimension in the array.</summary>
  /// <param name="dimension">A zero-based dimension of the array whose starting index needs to be determined.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`dimension` is less than zero. -or- `dimension` is equal to or greater than `System.Array.Rank`.</exception>
  /// <returns>The index of the first element of the specified dimension in the array.</returns>
  public int GetLowerBound(int dimension);

  /// <summary>Gets the index of the last element of the specified dimension in the array.</summary>
  /// <param name="dimension">A zero-based dimension of the array whose upper bound needs to be determined.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`dimension` is less than zero. -or- `dimension` is equal to or greater than `System.Array.Rank`.</exception>
  /// <returns>The index of the last element of the specified dimension in the array, or -1 if the specified dimension is empty.</returns>
  public int GetUpperBound(int dimension);

  /// <summary>Gets the value at the specified position in the one-dimensional `System.Array`. The index is specified as a 32-bit integer.</summary>
  /// <param name="index">A 32-bit integer that represents the position of the `System.Array` element to get.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly one dimension.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is outside the range of valid indexes for the current `System.Array`.</exception>
  /// <returns>The value at the specified position in the one-dimensional `System.Array`.</returns>
  public object GetValue(int index);

  /// <summary>Gets the value at the specified position in the two-dimensional `System.Array`. The indexes are specified as 32-bit integers.</summary>
  /// <param name="index1">A 32-bit integer that represents the first-dimension index of the `System.Array` element to get.</param>
  /// <param name="index2">A 32-bit integer that represents the second-dimension index of the `System.Array` element to get.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly two dimensions.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">Either `index1` or `index2` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  /// <returns>The value at the specified position in the two-dimensional `System.Array`.</returns>
  public object GetValue(int index1, int index2);

  /// <summary>Gets the value at the specified position in the three-dimensional `System.Array`. The indexes are specified as 32-bit integers.</summary>
  /// <param name="index1">A 32-bit integer that represents the first-dimension index of the `System.Array` element to get.</param>
  /// <param name="index2">A 32-bit integer that represents the second-dimension index of the `System.Array` element to get.</param>
  /// <param name="index3">A 32-bit integer that represents the third-dimension index of the `System.Array` element to get.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly three dimensions.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`index1` or `index2` or `index3` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  /// <returns>The value at the specified position in the three-dimensional `System.Array`.</returns>
  public object GetValue(int index1, int index2, int index3);

  /// <summary>Gets the value at the specified position in the multidimensional `System.Array`. The indexes are specified as an array of 32-bit integers.</summary>
  /// <param name="indices">A one-dimensional array of 32-bit integers that represent the indexes specifying the position of the `System.Array` element to get.</param>
  /// <exception cref="T:System.ArgumentNullException">`indices` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of dimensions in the current `System.Array` is not equal to the number of elements in `indices`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">Any element in `indices` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  /// <returns>The value at the specified position in the multidimensional `System.Array`.</returns>
  public object GetValue(params int[] indices);

  /// <summary>Gets the value at the specified position in the one-dimensional `System.Array`. The index is specified as a 64-bit integer.</summary>
  /// <param name="index">A 64-bit integer that represents the position of the `System.Array` element to get.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly one dimension.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the current `System.Array`.</exception>
  /// <returns>The value at the specified position in the one-dimensional `System.Array`.</returns>
  public object GetValue(long index);

  /// <summary>Gets the value at the specified position in the two-dimensional `System.Array`. The indexes are specified as 64-bit integers.</summary>
  /// <param name="index1">A 64-bit integer that represents the first-dimension index of the `System.Array` element to get.</param>
  /// <param name="index2">A 64-bit integer that represents the second-dimension index of the `System.Array` element to get.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly two dimensions.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Either `index1` or `index2` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  /// <returns>The value at the specified position in the two-dimensional `System.Array`.</returns>
  public object GetValue(long index1, long index2);

  /// <summary>Gets the value at the specified position in the three-dimensional `System.Array`. The indexes are specified as 64-bit integers.</summary>
  /// <param name="index1">A 64-bit integer that represents the first-dimension index of the `System.Array` element to get.</param>
  /// <param name="index2">A 64-bit integer that represents the second-dimension index of the `System.Array` element to get.</param>
  /// <param name="index3">A 64-bit integer that represents the third-dimension index of the `System.Array` element to get.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly three dimensions.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index1` or `index2` or `index3` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  /// <returns>The value at the specified position in the three-dimensional `System.Array`.</returns>
  public object GetValue(long index1, long index2, long index3);

  /// <summary>Gets the value at the specified position in the multidimensional `System.Array`. The indexes are specified as an array of 64-bit integers.</summary>
  /// <param name="indices">A one-dimensional array of 64-bit integers that represent the indexes specifying the position of the `System.Array` element to get.</param>
  /// <exception cref="T:System.ArgumentNullException">`indices` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of dimensions in the current `System.Array` is not equal to the number of elements in `indices`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Any element in `indices` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  /// <returns>The value at the specified position in the multidimensional `System.Array`.</returns>
  public object GetValue(params long[] indices);

  /// <summary>Searches for the specified object and returns the index of its first occurrence in a one-dimensional array.</summary>
  /// <param name="array">The one-dimensional array to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <returns>The index of the first occurrence of `value` in `array`, if found; otherwise, the lower bound of the array minus 1.</returns>
  public static int IndexOf(Array array, object value);

  /// <summary>Searches for the specified object in a range of elements of a one-dimensional array, and returns the index of its first occurrence. The range extends from a specified index to the end of the array.</summary>
  /// <param name="array">The one-dimensional array to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <param name="startIndex">The starting index of the search. 0 (zero) is valid in an empty array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <returns>The index of the first occurrence of `value`, if it's found, within the range of elements in `array` that extends from `startIndex` to the last element; otherwise, the lower bound of the array minus 1.</returns>
  public static int IndexOf(Array array, object value, int startIndex);

  /// <summary>Searches for the specified object in a range of elements of a one-dimensional array, and returns the index of ifs first occurrence. The range extends from a specified index for a specified number of elements.</summary>
  /// <param name="array">The one-dimensional array to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <param name="startIndex">The starting index of the search. 0 (zero) is valid in an empty array.</param>
  /// <param name="count">The number of elements to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `array`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <returns>The index of the first occurrence of `value`, if it's found in the `array` from index `startIndex` to `startIndex` + `count` - 1; otherwise, the lower bound of the array minus 1.</returns>
  public static int IndexOf(Array array, object value, int startIndex, int count);

  /// <summary>Searches for the specified object and returns the index of its first occurrence in a one-dimensional array.</summary>
  /// <param name="array">The one-dimensional, zero-based array to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value` in the entire `array`, if found; otherwise, -1.</returns>
  public static int IndexOf<T>(T[] array, T value);

  /// <summary>Searches for the specified object in a range of elements of a one dimensional array, and returns the index of its first occurrence. The range extends from a specified index to the end of the array.</summary>
  /// <param name="array">The one-dimensional, zero-based array to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <param name="startIndex">The zero-based starting index of the search. 0 (zero) is valid in an empty array.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value` within the range of elements in `array` that extends from `startIndex` to the last element, if found; otherwise, -1.</returns>
  public static int IndexOf<T>(T[] array, T value, int startIndex);

  /// <summary>Searches for the specified object in a range of elements of a one-dimensional array, and returns the index of its first occurrence. The range extends from a specified index for a specified number of elements.</summary>
  /// <param name="array">The one-dimensional, zero-based array to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <param name="startIndex">The zero-based starting index of the search. 0 (zero) is valid in an empty array.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `array`.</exception>
  /// <returns>The zero-based index of the first occurrence of `value` within the range of elements in `array` that starts at `startIndex` and contains the number of elements specified in `count`, if found; otherwise, -1.</returns>
  public static int IndexOf<T>(T[] array, T value, int startIndex, int count);

  /// <summary>Initializes every element of the value-type `System.Array` by calling the parameterless constructor of the value type.</summary>
  public void Initialize();

  /// <summary>Searches for the specified object and returns the index of the last occurrence within the entire one-dimensional `System.Array`.</summary>
  /// <param name="array">The one-dimensional `System.Array` to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <returns>The index of the last occurrence of `value` within the entire `array`, if found; otherwise, the lower bound of the array minus 1.</returns>
  public static int LastIndexOf(Array array, object value);

  /// <summary>Searches for the specified object and returns the index of the last occurrence within the range of elements in the one-dimensional `System.Array` that extends from the first element to the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <param name="startIndex">The starting index of the backward search.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <returns>The index of the last occurrence of `value` within the range of elements in `array` that extends from the first element to `startIndex`, if found; otherwise, the lower bound of the array minus 1.</returns>
  public static int LastIndexOf(Array array, object value, int startIndex);

  /// <summary>Searches for the specified object and returns the index of the last occurrence within the range of elements in the one-dimensional `System.Array` that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <param name="startIndex">The starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `array`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <returns>The index of the last occurrence of `value` within the range of elements in `array` that contains the number of elements specified in `count` and ends at `startIndex`, if found; otherwise, the lower bound of the array minus 1.</returns>
  public static int LastIndexOf(Array array, object value, int startIndex, int count);

  /// <summary>Searches for the specified object and returns the index of the last occurrence within the entire `System.Array`.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value` within the entire `array`, if found; otherwise, -1.</returns>
  public static int LastIndexOf<T>(T[] array, T value);

  /// <summary>Searches for the specified object and returns the index of the last occurrence within the range of elements in the `System.Array` that extends from the first element to the specified index.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value` within the range of elements in `array` that extends from the first element to `startIndex`, if found; otherwise, -1.</returns>
  public static int LastIndexOf<T>(T[] array, T value, int startIndex);

  /// <summary>Searches for the specified object and returns the index of the last occurrence within the range of elements in the `System.Array` that contains the specified number of elements and ends at the specified index.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to search.</param>
  /// <param name="value">The object to locate in `array`.</param>
  /// <param name="startIndex">The zero-based starting index of the backward search.</param>
  /// <param name="count">The number of elements in the section to search.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` is outside the range of valid indexes for `array`. -or- `count` is less than zero. -or- `startIndex` and `count` do not specify a valid section in `array`.</exception>
  /// <returns>The zero-based index of the last occurrence of `value` within the range of elements in `array` that contains the number of elements specified in `count` and ends at `startIndex`, if found; otherwise, -1.</returns>
  public static int LastIndexOf<T>(T[] array, T value, int startIndex, int count);

  /// <summary>Changes the number of elements of a one-dimensional array to the specified new size.</summary>
  /// <param name="array">The one-dimensional, zero-based array to resize, or `null` to create a new array with the specified size.</param>
  /// <param name="newSize">The size of the new array.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`newSize` is less than zero.</exception>
  public static void Resize<T>(ref T[] array, int newSize);

  /// <summary>Reverses the sequence of the elements in the entire one-dimensional `System.Array`.</summary>
  /// <param name="array">The one-dimensional `System.Array` to reverse.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  public static void Reverse(Array array);

  /// <summary>Reverses the sequence of a subset of the elements in the one-dimensional `System.Array`.</summary>
  /// <param name="array">The one-dimensional `System.Array` to reverse.</param>
  /// <param name="index">The starting index of the section to reverse.</param>
  /// <param name="length">The number of elements in the section to reverse.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`.</exception>
  public static void Reverse(Array array, int index, int length);

  /// <summary>Reverses the sequence of the elements in the one-dimensional generic array.</summary>
  /// <param name="array">The one-dimensional array of elements to reverse.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  public static void Reverse<T>(T[] array);

  /// <summary>Reverses the sequence of a subset of the elements in the one-dimensional generic array.</summary>
  /// <param name="array">The one-dimensional array of elements to reverse.</param>
  /// <param name="index">The starting index of the section to reverse.</param>
  /// <param name="length">The number of elements in the section to reverse.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`.</exception>
  public static void Reverse<T>(T[] array, int index, int length);

  /// <summary>Sets a value to the element at the specified position in the one-dimensional `System.Array`. The index is specified as a 32-bit integer.</summary>
  /// <param name="value">The new value for the specified element.</param>
  /// <param name="index">A 32-bit integer that represents the position of the `System.Array` element to set.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly one dimension.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` cannot be cast to the element type of the current `System.Array`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`index` is outside the range of valid indexes for the current `System.Array`.</exception>
  public void SetValue(object value, int index);

  /// <summary>Sets a value to the element at the specified position in the two-dimensional `System.Array`. The indexes are specified as 32-bit integers.</summary>
  /// <param name="value">The new value for the specified element.</param>
  /// <param name="index1">A 32-bit integer that represents the first-dimension index of the `System.Array` element to set.</param>
  /// <param name="index2">A 32-bit integer that represents the second-dimension index of the `System.Array` element to set.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly two dimensions.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` cannot be cast to the element type of the current `System.Array`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">Either `index1` or `index2` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  public void SetValue(object value, int index1, int index2);

  /// <summary>Sets a value to the element at the specified position in the three-dimensional `System.Array`. The indexes are specified as 32-bit integers.</summary>
  /// <param name="value">The new value for the specified element.</param>
  /// <param name="index1">A 32-bit integer that represents the first-dimension index of the `System.Array` element to set.</param>
  /// <param name="index2">A 32-bit integer that represents the second-dimension index of the `System.Array` element to set.</param>
  /// <param name="index3">A 32-bit integer that represents the third-dimension index of the `System.Array` element to set.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly three dimensions.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` cannot be cast to the element type of the current `System.Array`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`index1` or `index2` or `index3` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  public void SetValue(object value, int index1, int index2, int index3);

  /// <summary>Sets a value to the element at the specified position in the multidimensional `System.Array`. The indexes are specified as an array of 32-bit integers.</summary>
  /// <param name="value">The new value for the specified element.</param>
  /// <param name="indices">A one-dimensional array of 32-bit integers that represent the indexes specifying the position of the element to set.</param>
  /// <exception cref="T:System.ArgumentNullException">`indices` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of dimensions in the current `System.Array` is not equal to the number of elements in `indices`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` cannot be cast to the element type of the current `System.Array`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">Any element in `indices` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  public void SetValue(object value, params int[] indices);

  /// <summary>Sets a value to the element at the specified position in the one-dimensional `System.Array`. The index is specified as a 64-bit integer.</summary>
  /// <param name="value">The new value for the specified element.</param>
  /// <param name="index">A 64-bit integer that represents the position of the `System.Array` element to set.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly one dimension.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` cannot be cast to the element type of the current `System.Array`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of valid indexes for the current `System.Array`.</exception>
  public void SetValue(object value, long index);

  /// <summary>Sets a value to the element at the specified position in the two-dimensional `System.Array`. The indexes are specified as 64-bit integers.</summary>
  /// <param name="value">The new value for the specified element.</param>
  /// <param name="index1">A 64-bit integer that represents the first-dimension index of the `System.Array` element to set.</param>
  /// <param name="index2">A 64-bit integer that represents the second-dimension index of the `System.Array` element to set.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly two dimensions.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` cannot be cast to the element type of the current `System.Array`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Either `index1` or `index2` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  public void SetValue(object value, long index1, long index2);

  /// <summary>Sets a value to the element at the specified position in the three-dimensional `System.Array`. The indexes are specified as 64-bit integers.</summary>
  /// <param name="value">The new value for the specified element.</param>
  /// <param name="index1">A 64-bit integer that represents the first-dimension index of the `System.Array` element to set.</param>
  /// <param name="index2">A 64-bit integer that represents the second-dimension index of the `System.Array` element to set.</param>
  /// <param name="index3">A 64-bit integer that represents the third-dimension index of the `System.Array` element to set.</param>
  /// <exception cref="T:System.ArgumentException">The current `System.Array` does not have exactly three dimensions.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` cannot be cast to the element type of the current `System.Array`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index1` or `index2` or `index3` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  public void SetValue(object value, long index1, long index2, long index3);

  /// <summary>Sets a value to the element at the specified position in the multidimensional `System.Array`. The indexes are specified as an array of 64-bit integers.</summary>
  /// <param name="value">The new value for the specified element.</param>
  /// <param name="indices">A one-dimensional array of 64-bit integers that represent the indexes specifying the position of the element to set.</param>
  /// <exception cref="T:System.ArgumentNullException">`indices` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of dimensions in the current `System.Array` is not equal to the number of elements in `indices`.</exception>
  /// <exception cref="T:System.InvalidCastException">`value` cannot be cast to the element type of the current `System.Array`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Any element in `indices` is outside the range of valid indexes for the corresponding dimension of the current `System.Array`.</exception>
  public void SetValue(object value, params long[] indices);

  /// <summary>Sorts the elements in an entire one-dimensional `System.Array` using the `System.IComparable` implementation of each element of the `System.Array`.</summary>
  /// <param name="array">The one-dimensional `System.Array` to sort.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in `array` do not implement the `System.IComparable` interface.</exception>
  public static void Sort(Array array);

  /// <summary>Sorts a pair of one-dimensional `System.Array` objects (one contains the keys and the other contains the corresponding items) based on the keys in the first `System.Array` using the `System.IComparable` implementation of each key.</summary>
  /// <param name="keys">The one-dimensional `System.Array` that contains the keys to sort.</param>
  /// <param name="items">The one-dimensional `System.Array` that contains the items that correspond to each of the keys in the `keys``System.Array`. -or- `null` to sort only the `keys``System.Array`.</param>
  /// <exception cref="T:System.ArgumentNullException">`keys` is `null`.</exception>
  /// <exception cref="T:System.RankException">The `keys``System.Array` is multidimensional. -or- The `items``System.Array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentException">`items` is not `null`, and the length of `keys` is greater than the length of `items`.</exception>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in the `keys``System.Array` do not implement the `System.IComparable` interface.</exception>
  public static void Sort(Array keys, Array items);

  /// <summary>Sorts a pair of one-dimensional `System.Array` objects (one contains the keys and the other contains the corresponding items) based on the keys in the first `System.Array` using the specified `System.Collections.IComparer`.</summary>
  /// <param name="keys">The one-dimensional `System.Array` that contains the keys to sort.</param>
  /// <param name="items">The one-dimensional `System.Array` that contains the items that correspond to each of the keys in the `keys``System.Array`. -or- `null` to sort only the `keys``System.Array`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing elements. -or- `null` to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`keys` is `null`.</exception>
  /// <exception cref="T:System.RankException">The `keys``System.Array` is multidimensional. -or- The `items``System.Array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentException">`items` is not `null`, and the length of `keys` is greater than the length of `items`. -or- The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in the `keys``System.Array` do not implement the `System.IComparable` interface.</exception>
  public static void Sort(Array keys, Array items, IComparer comparer);

  /// <summary>Sorts a range of elements in a pair of one-dimensional `System.Array` objects (one contains the keys and the other contains the corresponding items) based on the keys in the first `System.Array` using the `System.IComparable` implementation of each key.</summary>
  /// <param name="keys">The one-dimensional `System.Array` that contains the keys to sort.</param>
  /// <param name="items">The one-dimensional `System.Array` that contains the items that correspond to each of the keys in the `keys``System.Array`. -or- `null` to sort only the `keys``System.Array`.</param>
  /// <param name="index">The starting index of the range to sort.</param>
  /// <param name="length">The number of elements in the range to sort.</param>
  /// <exception cref="T:System.ArgumentNullException">`keys` is `null`.</exception>
  /// <exception cref="T:System.RankException">The `keys``System.Array` is multidimensional. -or- The `items``System.Array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `keys`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`items` is not `null`, and the length of `keys` is greater than the length of `items`. -or- `index` and `length` do not specify a valid range in the `keys``System.Array`. -or- `items` is not `null`, and `index` and `length` do not specify a valid range in the `items``System.Array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in the `keys``System.Array` do not implement the `System.IComparable` interface.</exception>
  public static void Sort(Array keys, Array items, int index, int length);

  /// <summary>Sorts a range of elements in a pair of one-dimensional `System.Array` objects (one contains the keys and the other contains the corresponding items) based on the keys in the first `System.Array` using the specified `System.Collections.IComparer`.</summary>
  /// <param name="keys">The one-dimensional `System.Array` that contains the keys to sort.</param>
  /// <param name="items">The one-dimensional `System.Array` that contains the items that correspond to each of the keys in the `keys``System.Array`. -or- `null` to sort only the `keys``System.Array`.</param>
  /// <param name="index">The starting index of the range to sort.</param>
  /// <param name="length">The number of elements in the range to sort.</param>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing elements. -or- `null` to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`keys` is `null`.</exception>
  /// <exception cref="T:System.RankException">The `keys``System.Array` is multidimensional. -or- The `items``System.Array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `keys`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`items` is not `null`, and the lower bound of `keys` does not match the lower bound of `items`. -or- `items` is not `null`, and the length of `keys` is greater than the length of `items`. -or- `index` and `length` do not specify a valid range in the `keys``System.Array`. -or- `items` is not `null`, and `index` and `length` do not specify a valid range in the `items``System.Array`. -or- The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in the `keys``System.Array` do not implement the `System.IComparable` interface.</exception>
  public static void Sort(Array keys, Array items, int index, int length, IComparer comparer);

  /// <summary>Sorts the elements in a one-dimensional `System.Array` using the specified `System.Collections.IComparer`.</summary>
  /// <param name="array">The one-dimensional array to sort.</param>
  /// <param name="comparer">The implementation to use when comparing elements. -or- `null` to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in `array` do not implement the `System.IComparable` interface.</exception>
  /// <exception cref="T:System.ArgumentException">The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  public static void Sort(Array array, IComparer comparer);

  /// <summary>Sorts the elements in a range of elements in a one-dimensional `System.Array` using the `System.IComparable` implementation of each element of the `System.Array`.</summary>
  /// <param name="array">The one-dimensional `System.Array` to sort.</param>
  /// <param name="index">The starting index of the range to sort.</param>
  /// <param name="length">The number of elements in the range to sort.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in `array` do not implement the `System.IComparable` interface.</exception>
  public static void Sort(Array array, int index, int length);

  /// <summary>Sorts the elements in a range of elements in a one-dimensional `System.Array` using the specified `System.Collections.IComparer`.</summary>
  /// <param name="array">The one-dimensional `System.Array` to sort.</param>
  /// <param name="index">The starting index of the range to sort.</param>
  /// <param name="length">The number of elements in the range to sort.</param>
  /// <param name="comparer">The `System.Collections.IComparer` implementation to use when comparing elements. -or- `null` to use the `System.IComparable` implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.RankException">`array` is multidimensional.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`. -or- The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in `array` do not implement the `System.IComparable` interface.</exception>
  public static void Sort(Array array, int index, int length, IComparer comparer);

  /// <summary>Sorts the elements in an entire `System.Array` using the `System.IComparable` generic interface implementation of each element of the `System.Array`.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to sort.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in `array` do not implement the `System.IComparable` generic interface.</exception>
  public static void Sort<T>(T[] array);

  /// <summary>Sorts the elements in an `System.Array` using the specified `System.Collections.Generic.IComparer` generic interface.</summary>
  /// <param name="array">The one-dimensional, zero-base `System.Array` to sort.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` generic interface implementation to use when comparing elements, or `null` to use the `System.IComparable` generic interface implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in `array` do not implement the `System.IComparable` generic interface.</exception>
  /// <exception cref="T:System.ArgumentException">The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  public static void Sort<T>(T[] array, IComparer<T> comparer);

  /// <summary>Sorts the elements in an `System.Array` using the specified `System.Comparison`.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to sort.</param>
  /// <param name="comparison">The `System.Comparison` to use when comparing elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `comparison` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The implementation of `comparison` caused an error during the sort. For example, `comparison` might not return 0 when comparing an item with itself.</exception>
  public static void Sort<T>(T[] array, Comparison<T> comparison);

  /// <summary>Sorts the elements in a range of elements in an `System.Array` using the `System.IComparable` generic interface implementation of each element of the `System.Array`.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to sort.</param>
  /// <param name="index">The starting index of the range to sort.</param>
  /// <param name="length">The number of elements in the range to sort.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in `array` do not implement the `System.IComparable` generic interface.</exception>
  public static void Sort<T>(T[] array, int index, int length);

  /// <summary>Sorts the elements in a range of elements in an `System.Array` using the specified `System.Collections.Generic.IComparer` generic interface.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to sort.</param>
  /// <param name="index">The starting index of the range to sort.</param>
  /// <param name="length">The number of elements in the range to sort.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` generic interface implementation to use when comparing elements, or `null` to use the `System.IComparable` generic interface implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`. -or- The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in `array` do not implement the `System.IComparable` generic interface.</exception>
  public static void Sort<T>(T[] array, int index, int length, IComparer<T> comparer);

  /// <summary>Sorts a pair of `System.Array` objects (one contains the keys and the other contains the corresponding items) based on the keys in the first `System.Array` using the `System.IComparable` generic interface implementation of each key.</summary>
  /// <param name="keys">The one-dimensional, zero-based `System.Array` that contains the keys to sort.</param>
  /// <param name="items">The one-dimensional, zero-based `System.Array` that contains the items that correspond to the keys in `keys`, or `null` to sort only `keys`.</param>
  /// <exception cref="T:System.ArgumentNullException">`keys` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`items` is not `null`, and the lower bound of `keys` does not match the lower bound of `items`. -or- `items` is not `null`, and the length of `keys` is greater than the length of `items`.</exception>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in the `keys``System.Array` do not implement the `System.IComparable` generic interface.</exception>
  public static void Sort<TKey,TValue>(TKey[] keys, TValue[] items);

  /// <summary>Sorts a pair of `System.Array` objects (one contains the keys and the other contains the corresponding items) based on the keys in the first `System.Array` using the specified `System.Collections.Generic.IComparer` generic interface.</summary>
  /// <param name="keys">The one-dimensional, zero-based `System.Array` that contains the keys to sort.</param>
  /// <param name="items">The one-dimensional, zero-based `System.Array` that contains the items that correspond to the keys in `keys`, or `null` to sort only `keys`.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` generic interface implementation to use when comparing elements, or `null` to use the `System.IComparable` generic interface implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`keys` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`items` is not `null`, and the lower bound of `keys` does not match the lower bound of `items`. -or- `items` is not `null`, and the length of `keys` is greater than the length of `items`. -or- The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in the `keys``System.Array` do not implement the `System.IComparable` generic interface.</exception>
  public static void Sort<TKey,TValue>(TKey[] keys, TValue[] items, IComparer<TKey> comparer);

  /// <summary>Sorts a range of elements in a pair of `System.Array` objects (one contains the keys and the other contains the corresponding items) based on the keys in the first `System.Array` using the `System.IComparable` generic interface implementation of each key.</summary>
  /// <param name="keys">The one-dimensional, zero-based `System.Array` that contains the keys to sort.</param>
  /// <param name="items">The one-dimensional, zero-based `System.Array` that contains the items that correspond to the keys in `keys`, or `null` to sort only `keys`.</param>
  /// <param name="index">The starting index of the range to sort.</param>
  /// <param name="length">The number of elements in the range to sort.</param>
  /// <exception cref="T:System.ArgumentNullException">`keys` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `keys`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`items` is not `null`, and the lower bound of `keys` does not match the lower bound of `items`. -or- `items` is not `null`, and the length of `keys` is greater than the length of `items`. -or- `index` and `length` do not specify a valid range in the `keys``System.Array`. -or- `items` is not `null`, and `index` and `length` do not specify a valid range in the `items``System.Array`.</exception>
  /// <exception cref="T:System.InvalidOperationException">One or more elements in the `keys``System.Array` do not implement the `System.IComparable` generic interface.</exception>
  public static void Sort<TKey,TValue>(TKey[] keys, TValue[] items, int index, int length);

  /// <summary>Sorts a range of elements in a pair of `System.Array` objects (one contains the keys and the other contains the corresponding items) based on the keys in the first `System.Array` using the specified `System.Collections.Generic.IComparer` generic interface.</summary>
  /// <param name="keys">The one-dimensional, zero-based `System.Array` that contains the keys to sort.</param>
  /// <param name="items">The one-dimensional, zero-based `System.Array` that contains the items that correspond to the keys in `keys`, or `null` to sort only `keys`.</param>
  /// <param name="index">The starting index of the range to sort.</param>
  /// <param name="length">The number of elements in the range to sort.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` generic interface implementation to use when comparing elements, or `null` to use the `System.IComparable` generic interface implementation of each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`keys` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `keys`. -or- `length` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`items` is not `null`, and the lower bound of `keys` does not match the lower bound of `items`. -or- `items` is not `null`, and the length of `keys` is greater than the length of `items`. -or- `index` and `length` do not specify a valid range in the `keys``System.Array`. -or- `items` is not `null`, and `index` and `length` do not specify a valid range in the `items``System.Array`. -or- The implementation of `comparer` caused an error during the sort. For example, `comparer` might not return 0 when comparing an item with itself.</exception>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is `null`, and one or more elements in the `keys``System.Array` do not implement the `System.IComparable` generic interface.</exception>
  public static void Sort<TKey,TValue>(TKey[] keys, TValue[] items, int index, int length, IComparer<TKey> comparer);

  /// <summary>Determines whether every element in the array matches the conditions defined by the specified predicate.</summary>
  /// <param name="array">The one-dimensional, zero-based `System.Array` to check against the conditions.</param>
  /// <param name="match">The predicate that defines the conditions to check against the elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`. -or- `match` is `null`.</exception>
  /// <returns>`true` if every element in `array` matches the conditions defined by the specified predicate; otherwise, `false`. If there are no elements in the array, the return value is `true`.</returns>
  public static bool TrueForAll<T>(T[] array, Predicate<T> match);
}
