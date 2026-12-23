using System.Linq;

/// <summary>LINQ extension method overrides that offer greater efficiency for `System.Collections.Immutable.ImmutableArray` than the standard LINQ methods NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableArrayExtensions {

  /// <summary>Applies a function to a sequence of elements in a cumulative way.</summary>
  /// <param name="immutableArray">The collection to apply the function to.</param>
  /// <param name="func">A function to be invoked on each element, in a cumulative way.</param>
  /// <returns>The final value after the cumulative function has been applied to all elements.</returns>
  public static T Aggregate<T>(ImmutableArray<T> immutableArray, Func<T,T,T> func);

  /// <summary>Applies a function to a sequence of elements in a cumulative way.</summary>
  /// <param name="immutableArray">The collection to apply the function to.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">A function to be invoked on each element, in a cumulative way.</param>
  /// <returns>The final accumulator value.</returns>
  public static TAccumulate Aggregate<TAccumulate,T>(ImmutableArray<T> immutableArray, TAccumulate seed, Func<TAccumulate,T,TAccumulate> func);

  /// <summary>Applies a function to a sequence of elements in a cumulative way.</summary>
  /// <param name="immutableArray">The collection to apply the function to.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">A function to be invoked on each element, in a cumulative way.</param>
  /// <param name="resultSelector">A function to transform the final accumulator value into the result type.</param>
  /// <returns>The final accumulator value.</returns>
  public static TResult Aggregate<TAccumulate,TResult,T>(ImmutableArray<T> immutableArray, TAccumulate seed, Func<TAccumulate,T,TAccumulate> func, Func<TAccumulate,TResult> resultSelector);

  /// <summary>Gets a value indicating whether all elements in this array match a given condition.</summary>
  /// <param name="immutableArray">The array to check for matches.</param>
  /// <param name="predicate">The predicate.</param>
  /// <returns>`true` if every element of the source sequence passes the test in the specified predicate; otherwise, `false`.</returns>
  public static bool All<T>(ImmutableArray<T> immutableArray, Func<T,bool> predicate);

  /// <summary>Gets a value indicating whether the array contains any elements.</summary>
  /// <param name="immutableArray">The array to check for elements.</param>
  /// <returns>`true` if the array contains an elements; otherwise, `false`.</returns>
  public static bool Any<T>(ImmutableArray<T> immutableArray);

  /// <summary>Gets a value indicating whether the array contains any elements that match a specified condition.</summary>
  /// <param name="immutableArray">The array to check for elements.</param>
  /// <param name="predicate">The delegate that defines the condition to match to an element.</param>
  /// <returns>`true` if an element matches the specified condition; otherwise, `false`.</returns>
  public static bool Any<T>(ImmutableArray<T> immutableArray, Func<T,bool> predicate);

  /// <summary>Call `ImmutableArrayExtensions.Any(builder)` to obtain a `bool` value.</summary>
  public static bool Any<T>(Builder<T> builder);

  /// <summary>Returns the element at a specified index in a sequence or a default value if the index is out of range.</summary>
  /// <param name="immutableArray">The array to find an element in.</param>
  /// <param name="index">The index for the element to retrieve.</param>
  /// <returns>The item at the specified index, or the default value if the index is not found.</returns>
  public static T ElementAtOrDefault<T>(ImmutableArray<T> immutableArray, int index);

  /// <summary>Returns the element at a specified index in the array.</summary>
  /// <param name="immutableArray">The array to find an element in.</param>
  /// <param name="index">The index for the element to retrieve.</param>
  /// <returns>The item at the specified index.</returns>
  public static T ElementAt<T>(ImmutableArray<T> immutableArray, int index);

  /// <summary>Returns the first element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="immutableArray">The array to retrieve items from.</param>
  /// <returns>The first item in the list, if found; otherwise the default value for the item type.</returns>
  public static T FirstOrDefault<T>(ImmutableArray<T> immutableArray);

  /// <summary>Returns the first element of the sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="immutableArray">The array to retrieve elements from.</param>
  /// <param name="predicate">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The first item in the list, if found; otherwise the default value for the item type.</returns>
  public static T FirstOrDefault<T>(ImmutableArray<T> immutableArray, Func<T,bool> predicate);

  /// <summary>Call `ImmutableArrayExtensions.FirstOrDefault(builder)` to obtain a `T` value.</summary>
  public static T FirstOrDefault<T>(Builder<T> builder);

  /// <summary>Returns the first element in an array.</summary>
  /// <param name="immutableArray">The array to get an item from.</param>
  /// <exception cref="T:System.InvalidOperationException">If the array is empty.</exception>
  /// <returns>The first item in the array.</returns>
  public static T First<T>(ImmutableArray<T> immutableArray);

  /// <summary>Returns the first element in a sequence that satisfies a specified condition.</summary>
  /// <param name="immutableArray">The array to get an item from.</param>
  /// <param name="predicate">The delegate that defines the conditions of the element to search for.</param>
  /// <exception cref="T:System.InvalidOperationException">If the array is empty.</exception>
  /// <returns>The first item in the list if it meets the condition specified by `predicate`.</returns>
  public static T First<T>(ImmutableArray<T> immutableArray, Func<T,bool> predicate);

  /// <summary>Call `ImmutableArrayExtensions.First(builder)` to obtain a `T` value.</summary>
  public static T First<T>(Builder<T> builder);

  /// <summary>Returns the last element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="immutableArray">The array to retrieve items from.</param>
  /// <returns>The last element of a sequence, or a default value if the sequence contains no elements.</returns>
  public static T LastOrDefault<T>(ImmutableArray<T> immutableArray);

  /// <summary>Returns the last element of a sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="immutableArray">The array to retrieve an element from.</param>
  /// <param name="predicate">The delegate that defines the conditions of the element to search for.</param>
  /// <returns>The last element of a sequence, or a default value if the sequence contains no elements.</returns>
  public static T LastOrDefault<T>(ImmutableArray<T> immutableArray, Func<T,bool> predicate);

  /// <summary>Call `ImmutableArrayExtensions.LastOrDefault(builder)` to obtain a `T` value.</summary>
  public static T LastOrDefault<T>(Builder<T> builder);

  /// <summary>Returns the last element of the array.</summary>
  /// <param name="immutableArray">The array to retrieve items from.</param>
  /// <exception cref="T:System.InvalidOperationException">The collection is empty.</exception>
  /// <returns>The last element in the array.</returns>
  public static T Last<T>(ImmutableArray<T> immutableArray);

  /// <summary>Returns the last element of a sequence that satisfies a specified condition.</summary>
  /// <param name="immutableArray">The array to retrieve elements from.</param>
  /// <param name="predicate">The delegate that defines the conditions of the element to retrieve.</param>
  /// <exception cref="T:System.InvalidOperationException">The collection is empty.</exception>
  /// <returns>The last element of the array that satisfies the `predicate` condition.</returns>
  public static T Last<T>(ImmutableArray<T> immutableArray, Func<T,bool> predicate);

  /// <summary>Call `ImmutableArrayExtensions.Last(builder)` to obtain a `T` value.</summary>
  public static T Last<T>(Builder<T> builder);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, flattens the resulting sequences into one sequence, and invokes a result selector function on each element therein.</summary>
  /// <param name="immutableArray">The immutable array.</param>
  /// <param name="collectionSelector">A transform function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of `immutableArray` and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  public static IEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(ImmutableArray<TSource> immutableArray, Func<TSource,IEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,TResult> resultSelector);

  /// <summary>Projects each element of a sequence into a new form.</summary>
  /// <param name="immutableArray">The immutable array to select items from.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` whose elements are the result of invoking the transform function on each element of source.</returns>
  public static IEnumerable<TResult> Select<T,TResult>(ImmutableArray<T> immutableArray, Func<T,TResult> selector);

  /// <summary>Determines whether two sequences are equal according to an equality comparer.</summary>
  /// <param name="immutableArray">The array to use for comparison.</param>
  /// <param name="items">The items to use for comparison.</param>
  /// <param name="comparer">The comparer to use to check for equality.</param>
  /// <returns>`true` to indicate the sequences are equal; otherwise, `false`.</returns>
  public static bool SequenceEqual<TDerived,TBase>(ImmutableArray<TBase> immutableArray, IEnumerable<TDerived> items, IEqualityComparer<TBase> comparer = default);

  /// <summary>Determines whether two sequences are equal according to an equality comparer.</summary>
  /// <param name="immutableArray">The array to use for comparison.</param>
  /// <param name="items">The items to use for comparison.</param>
  /// <param name="comparer">The comparer to use to check for equality.</param>
  /// <returns>`true` to indicate the sequences are equal; otherwise, `false`.</returns>
  public static bool SequenceEqual<TDerived,TBase>(ImmutableArray<TBase> immutableArray, ImmutableArray<TDerived> items, IEqualityComparer<TBase> comparer = default);

  /// <summary>Determines whether two sequences are equal according to an equality comparer.</summary>
  /// <param name="immutableArray">The array to use for comparison.</param>
  /// <param name="items">The items to use for comparison.</param>
  /// <param name="predicate">The comparer to use to check for equality.</param>
  /// <returns>`true` to indicate the sequences are equal; otherwise, `false`.</returns>
  public static bool SequenceEqual<TDerived,TBase>(ImmutableArray<TBase> immutableArray, ImmutableArray<TDerived> items, Func<TBase,TBase,bool> predicate);

  /// <summary>Returns the only element of the array, or a default value if the sequence is empty; this method throws an exception if there is more than one element in the sequence.</summary>
  /// <param name="immutableArray">The array.</param>
  /// <exception cref="T:System.InvalidOperationException">`immutableArray` contains more than one element.</exception>
  /// <returns>The element in the array, or the default value if the array is empty.</returns>
  public static T SingleOrDefault<T>(ImmutableArray<T> immutableArray);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition or a default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="immutableArray">The array to get the element from.</param>
  /// <param name="predicate">The condition the element must satisfy.</param>
  /// <exception cref="T:System.InvalidOperationException">More than one element satisfies the condition in `predicate`.</exception>
  /// <returns>The element if it satisfies the specified condition; otherwise the default element.</returns>
  public static T SingleOrDefault<T>(ImmutableArray<T> immutableArray, Func<T,bool> predicate);

  /// <summary>Returns the only element of a sequence, and throws an exception if there is not exactly one element in the sequence.</summary>
  /// <param name="immutableArray">The array to retrieve the element from.</param>
  /// <returns>The element in the sequence.</returns>
  public static T Single<T>(ImmutableArray<T> immutableArray);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition, and throws an exception if more than one such element exists.</summary>
  /// <param name="immutableArray">The immutable array to return a single element from.</param>
  /// <param name="predicate">The function to test whether an element should be returned.</param>
  /// <returns>Returns `System.Boolean`.</returns>
  public static T Single<T>(ImmutableArray<T> immutableArray, Func<T,bool> predicate);

  /// <summary>Copies the contents of this array to a mutable array.</summary>
  /// <param name="immutableArray">The immutable array to copy into a mutable one.</param>
  /// <returns>The newly instantiated array.</returns>
  public static T[] ToArray<T>(ImmutableArray<T> immutableArray);

  /// <summary>Creates a dictionary based on the contents of this array.</summary>
  /// <param name="immutableArray">The array to create a dictionary from.</param>
  /// <param name="keySelector">The key selector.</param>
  /// <returns>The newly initialized dictionary.</returns>
  public static Dictionary<TKey,T> ToDictionary<TKey,T>(ImmutableArray<T> immutableArray, Func<T,TKey> keySelector);

  /// <summary>Creates a dictionary based on the contents of this array.</summary>
  /// <param name="immutableArray">The array to create a dictionary from.</param>
  /// <param name="keySelector">The key selector.</param>
  /// <param name="comparer">The comparer to initialize the dictionary with.</param>
  /// <returns>The newly initialized dictionary.</returns>
  public static Dictionary<TKey,T> ToDictionary<TKey,T>(ImmutableArray<T> immutableArray, Func<T,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Creates a dictionary based on the contents of this array.</summary>
  /// <param name="immutableArray">The array to create a dictionary from.</param>
  /// <param name="keySelector">The key selector.</param>
  /// <param name="elementSelector">The element selector.</param>
  /// <returns>The newly initialized dictionary.</returns>
  public static Dictionary<TKey,TElement> ToDictionary<TKey,TElement,T>(ImmutableArray<T> immutableArray, Func<T,TKey> keySelector, Func<T,TElement> elementSelector);

  /// <summary>Creates a dictionary based on the contents of this array.</summary>
  /// <param name="immutableArray">The array to create a dictionary from.</param>
  /// <param name="keySelector">The key selector.</param>
  /// <param name="elementSelector">The element selector.</param>
  /// <param name="comparer">The comparer to initialize the dictionary with.</param>
  /// <returns>The newly initialized dictionary.</returns>
  public static Dictionary<TKey,TElement> ToDictionary<TKey,TElement,T>(ImmutableArray<T> immutableArray, Func<T,TKey> keySelector, Func<T,TElement> elementSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Filters a sequence of values based on a predicate.</summary>
  /// <param name="immutableArray">The array to filter.</param>
  /// <param name="predicate">The condition to use for filtering the array content.</param>
  /// <returns>Returns `System.Collections.Generic.IEnumerable` that contains elements that meet the condition.</returns>
  public static IEnumerable<T> Where<T>(ImmutableArray<T> immutableArray, Func<T,bool> predicate);
}
