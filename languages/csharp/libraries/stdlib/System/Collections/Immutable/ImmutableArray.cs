using System.Collections.Immutable;

/// <summary>Provides methods for creating an array that is immutable; meaning it cannot be changed once it is created. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableArray {

  /// <summary>Searches a sorted immutable array for a specified element and returns the zero-based index of the element, if it's found.</summary>
  /// <param name="array">The sorted array to search.</param>
  /// <param name="index">The starting index of the range to search.</param>
  /// <param name="length">The length of the range to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <exception cref="T:System.InvalidOperationException">`value` does not implement `System.IComparable` or the search encounters an element that does not implement `System.IComparable`.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <returns>The zero-based index of the item in the array, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `value` or, if there is no larger element, the bitwise complement of `System.Collections.Generic.ICollection.Count`.</returns>
  public static int BinarySearch<T>(ImmutableArray<T> array, int index, int length, T value);

  /// <summary>Searches a sorted immutable array for a specified element and returns the zero-based index of the element.</summary>
  /// <param name="array">The sorted array to search.</param>
  /// <param name="index">The starting index of the range to search.</param>
  /// <param name="length">The length of the range to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <param name="comparer">The comparer to use when comparing elements for equality or `null` to use the default comparer.</param>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is null and `value` does not implement `System.IComparable` or the search encounters an element that does not implement `System.IComparable`.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `length` do not specify a valid range in `array`. -or- `comparer` is `null`, and `value` is of a type that is not compatible with the elements of `array`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than the lower bound of `array`. -or- `length` is less than zero.</exception>
  /// <returns>The zero-based index of the item in the array, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `value` or, if there is no larger element, the bitwise complement of `System.Collections.Generic.ICollection.Count`.</returns>
  public static int BinarySearch<T>(ImmutableArray<T> array, int index, int length, T value, IComparer<T> comparer);

  /// <summary>Searches the sorted immutable array for a specified element using the default comparer and returns the zero-based index of the element, if it's found.</summary>
  /// <param name="array">The sorted array to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <exception cref="T:System.InvalidOperationException">`value` does not implement `System.IComparable` or the search encounters an element that does not implement `System.IComparable`.</exception>
  /// <returns>The zero-based index of the item in the array, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `value` or, if there is no larger element, the bitwise complement of `System.Collections.Generic.ICollection.Count`.</returns>
  public static int BinarySearch<T>(ImmutableArray<T> array, T value);

  /// <summary>Searches a sorted immutable array for a specified element and returns the zero-based index of the element, if it's found.</summary>
  /// <param name="array">The sorted array to search.</param>
  /// <param name="value">The object to search for.</param>
  /// <param name="comparer">The comparer implementation to use when comparing elements, or null to use the default comparer.</param>
  /// <exception cref="T:System.InvalidOperationException">`comparer` is null and `value` does not implement `System.IComparable` or the search encounters an element that does not implement `System.IComparable`.</exception>
  /// <returns>The zero-based index of the item in the array, if item is found; otherwise, a negative number that is the bitwise complement of the index of the next element that is larger than `value` or, if there is no larger element, the bitwise complement of `System.Collections.Generic.ICollection.Count`.</returns>
  public static int BinarySearch<T>(ImmutableArray<T> array, T value, IComparer<T> comparer);

  /// <summary>Creates a mutable array that can be converted to an `System.Collections.Immutable.ImmutableArray` without allocating new memory.</summary>
  /// <returns>A mutable array of the specified type that can be efficiently converted to an immutable array.</returns>
  public static Builder<T> CreateBuilder<T>();

  /// <summary>Creates a mutable array that can be converted to an `System.Collections.Immutable.ImmutableArray` without allocating new memory.</summary>
  /// <param name="initialCapacity">The initial capacity of the builder.</param>
  /// <returns>A mutable array of the specified type that can be efficiently converted to an immutable array.</returns>
  public static Builder<T> CreateBuilder<T>(int initialCapacity);

  /// <summary>Creates a new `System.Collections.Immutable.ImmutableArray` populated with the specified items.</summary>
  /// <param name="items">The elements to add to the array.</param>
  /// <returns>An immutable array that contains the specified items.</returns>
  public static ImmutableArray<T> CreateRange<T>(IEnumerable<T> items);

  /// <summary>Initializes a new instance of the `System.Collections.Immutable.ImmutableArray` struct.</summary>
  /// <param name="items">The source array to initialize the resulting array with.</param>
  /// <param name="selector">The function to apply to each element from the source array.</param>
  /// <returns>An immutable array that contains the specified items.</returns>
  public static ImmutableArray<TResult> CreateRange<TSource,TResult>(ImmutableArray<TSource> items, Func<TSource,TResult> selector);

  /// <summary>Initializes a new instance of the `System.Collections.Immutable.ImmutableArray` struct.</summary>
  /// <param name="items">The source array to initialize the resulting array with.</param>
  /// <param name="start">The index of the first element in the source array to include in the resulting array.</param>
  /// <param name="length">The number of elements from the source array to include in the resulting array.</param>
  /// <param name="selector">The function to apply to each element from the source array included in the resulting array.</param>
  /// <returns>An immutable array that contains the specified items.</returns>
  public static ImmutableArray<TResult> CreateRange<TSource,TResult>(ImmutableArray<TSource> items, int start, int length, Func<TSource,TResult> selector);

  /// <summary>Initializes a new instance of the `System.Collections.Immutable.ImmutableArray` struct.</summary>
  /// <param name="items">The source array to initialize the resulting array with.</param>
  /// <param name="selector">The function to apply to each element from the source array.</param>
  /// <param name="arg">An argument to be passed to the selector mapping function.</param>
  /// <returns>An immutable array that contains the specified items.</returns>
  public static ImmutableArray<TResult> CreateRange<TSource,TArg,TResult>(ImmutableArray<TSource> items, Func<TSource,TArg,TResult> selector, TArg arg);

  /// <summary>Initializes a new instance of the `System.Collections.Immutable.ImmutableArray` struct.</summary>
  /// <param name="items">The source array to initialize the resulting array with.</param>
  /// <param name="start">The index of the first element in the source array to include in the resulting array.</param>
  /// <param name="length">The number of elements from the source array to include in the resulting array.</param>
  /// <param name="selector">The function to apply to each element from the source array included in the resulting array.</param>
  /// <param name="arg">An argument to be passed to the selector mapping function.</param>
  /// <returns>An immutable array that contains the specified items.</returns>
  public static ImmutableArray<TResult> CreateRange<TSource,TArg,TResult>(ImmutableArray<TSource> items, int start, int length, Func<TSource,TArg,TResult> selector, TArg arg);

  /// <summary>Creates an empty immutable array.</summary>
  /// <returns>An empty immutable array.</returns>
  public static ImmutableArray<T> Create<T>();

  /// <summary>Creates an immutable array with the specified objects from another immutable array.</summary>
  /// <param name="items">The source array of objects.</param>
  /// <param name="start">The index of the first element to copy from `items`.</param>
  /// <param name="length">The number of elements from `items` to include in this immutable array.</param>
  /// <returns>An immutable array that contains the specified objects from the source array.</returns>
  public static ImmutableArray<T> Create<T>(ImmutableArray<T> items, int start, int length);

  /// <summary>Creates an immutable array that contains the specified object.</summary>
  /// <param name="item">The object to store in the array.</param>
  /// <returns>An immutable array that contains the specified object.</returns>
  public static ImmutableArray<T> Create<T>(T item);

  /// <summary>Creates an immutable array that contains the specified objects.</summary>
  /// <param name="item1">The first object to store in the array.</param>
  /// <param name="item2">The second object to store in the array.</param>
  /// <returns>An immutable array that contains the specified objects.</returns>
  public static ImmutableArray<T> Create<T>(T item1, T item2);

  /// <summary>Creates an immutable array that contains the specified objects.</summary>
  /// <param name="item1">The first object to store in the array.</param>
  /// <param name="item2">The second object to store in the array.</param>
  /// <param name="item3">The third object to store in the array.</param>
  /// <returns>An immutable array that contains the specified objects.</returns>
  public static ImmutableArray<T> Create<T>(T item1, T item2, T item3);

  /// <summary>Creates an immutable array that contains the specified objects.</summary>
  /// <param name="item1">The first object to store in the array.</param>
  /// <param name="item2">The second object to store in the array.</param>
  /// <param name="item3">The third object to store in the array.</param>
  /// <param name="item4">The fourth object to store in the array.</param>
  /// <returns>An immutable array that contains the specified objects.</returns>
  public static ImmutableArray<T> Create<T>(T item1, T item2, T item3, T item4);

  /// <summary>Creates an immutable array from the specified array of objects.</summary>
  /// <param name="items">The array of objects to populate the array with.</param>
  /// <returns>An immutable array that contains the array of items.</returns>
  public static ImmutableArray<T> Create<T>(params T[] items);

  /// <summary>Creates an immutable array with specified objects from another array.</summary>
  /// <param name="items">The source array of objects.</param>
  /// <param name="start">The index of the first element to copy from `items`.</param>
  /// <param name="length">The number of elements from `items` to include in this immutable array.</param>
  /// <returns>An immutable array that contains the specified objects from the source array.</returns>
  public static ImmutableArray<T> Create<T>(T[] items, int start, int length);

  /// <summary>Creates an `System.Collections.Immutable.ImmutableArray` with the specified elements.</summary>
  /// <param name="items">The elements to store in the array.</param>
  /// <returns>An immutable array containing the specified items.</returns>
  public static ImmutableArray<T> Create<T>(ReadOnlySpan<T> items);

  /// <summary>Creates an `System.Collections.Immutable.ImmutableArray` with the specified elements.</summary>
  /// <param name="items">The elements to store in the array.</param>
  /// <returns>An immutable array containing the specified items.</returns>
  public static ImmutableArray<T> Create<T>(Span<T> items);

  /// <summary>Creates an immutable array from the specified collection.</summary>
  /// <param name="items">The collection of objects to copy to the immutable array.</param>
  /// <returns>An immutable array that contains the specified collection of objects.</returns>
  public static ImmutableArray<TSource> ToImmutableArray<TSource>(IEnumerable<TSource> items);

  /// <summary>Call `ImmutableArray.ToImmutableArray(builder)` to obtain a `ImmutableArray&lt;TSource&gt;` value.</summary>
  public static ImmutableArray<TSource> ToImmutableArray<TSource>(Builder<TSource> builder);

  /// <summary>Produce an immutable array of contents from specified elements.</summary>
  /// <param name="items">The elements to store in the array.</param>
  /// <returns>An immutable array containing the items in the span.</returns>
  public static ImmutableArray<T> ToImmutableArray<T>(ReadOnlySpan<T> items);

  /// <summary>Converts the span to an immutable array.</summary>
  /// <param name="items">The elements to store in the array.</param>
  /// <returns>An immutable array containing the items in the span.</returns>
  public static ImmutableArray<T> ToImmutableArray<T>(Span<T> items);
}
