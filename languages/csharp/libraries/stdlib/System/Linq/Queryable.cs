using System.Linq;

/// <summary>Provides a set of `static` (`Shared` in Visual Basic) methods for querying data structures that implement `System.Linq.IQueryable`.</summary>
public class Queryable {

  /// <summary>Applies an accumulator function over a sequence.</summary>
  /// <param name="source">A sequence to aggregate over.</param>
  /// <param name="func">An accumulator function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `func` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The final accumulator value.</returns>
  public static TSource Aggregate<TSource>(IQueryable<TSource> source, Expression<Func<TSource,TSource,TSource>> func);

  /// <summary>Applies an accumulator function over a sequence. The specified seed value is used as the initial accumulator value.</summary>
  /// <param name="source">A sequence to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to invoke on each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `func` is `null`.</exception>
  /// <returns>The final accumulator value.</returns>
  public static TAccumulate Aggregate<TSource,TAccumulate>(IQueryable<TSource> source, TAccumulate seed, Expression<Func<TAccumulate,TSource,TAccumulate>> func);

  /// <summary>Applies an accumulator function over a sequence. The specified seed value is used as the initial accumulator value, and the specified function is used to select the result value.</summary>
  /// <param name="source">A sequence to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to invoke on each element.</param>
  /// <param name="selector">A function to transform the final accumulator value into the result value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `func` or `selector` is `null`.</exception>
  /// <returns>The transformed final accumulator value.</returns>
  public static TResult Aggregate<TSource,TAccumulate,TResult>(IQueryable<TSource> source, TAccumulate seed, Expression<Func<TAccumulate,TSource,TAccumulate>> func, Expression<Func<TAccumulate,TResult>> selector);

  /// <summary>Applies an accumulator function over a sequence, grouping results by key.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to aggregate over.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the aggregates corresponding to each key deriving from `source`.</returns>
  public static IQueryable<KeyValuePair<TKey,TAccumulate>> AggregateBy<TSource,TKey,TAccumulate>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, TAccumulate seed, Expression<Func<TAccumulate,TSource,TAccumulate>> func, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Applies an accumulator function over a sequence, grouping results by key.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to aggregate over.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="seedSelector">A factory for the initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the aggregates corresponding to each key deriving from `source`.</returns>
  public static IQueryable<KeyValuePair<TKey,TAccumulate>> AggregateBy<TSource,TKey,TAccumulate>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, Expression<Func<TKey,TAccumulate>> seedSelector, Expression<Func<TAccumulate,TSource,TAccumulate>> func, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Determines whether all the elements of a sequence satisfy a condition.</summary>
  /// <param name="source">A sequence whose elements to test for a condition.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`true` if every element of the source sequence passes the test in the specified predicate, or if the sequence is empty; otherwise, `false`.</returns>
  public static bool All<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Determines whether a sequence contains any elements.</summary>
  /// <param name="source">A sequence to check for being empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`true` if the source sequence contains any elements; otherwise, `false`.</returns>
  public static bool Any<TSource>(IQueryable<TSource> source);

  /// <summary>Determines whether any element of a sequence satisfies a condition.</summary>
  /// <param name="source">A sequence whose elements to test for a condition.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`true` if any elements in the source sequence pass the test in the specified predicate; otherwise, `false`.</returns>
  public static bool Any<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Returns a new queryable sequence that contains the elements from `source` plus the specified `element` appended at the end.</summary>
  /// <param name="source">A queryable sequence.</param>
  /// <param name="element">An element of type `TSource` to append to `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A new queryable sequence that contains the elements from `source` plus the specified `element` appended at the end.</returns>
  public static IQueryable<TSource> Append<TSource>(IQueryable<TSource> source, TSource element);

  /// <summary>Converts an `System.Collections.IEnumerable` to an `System.Linq.IQueryable`.</summary>
  /// <param name="source">A sequence to convert.</param>
  /// <exception cref="T:System.ArgumentException">`source` does not implement `System.Collections.Generic.IEnumerable` for some `T`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that represents the input sequence.</returns>
  public static IQueryable AsQueryable(IEnumerable source);

  /// <summary>Converts a generic `System.Collections.Generic.IEnumerable` to a generic `System.Linq.IQueryable`.</summary>
  /// <param name="source">A sequence to convert.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that represents the input sequence.</returns>
  public static IQueryable<TElement> AsQueryable<TElement>(IEnumerable<TElement> source);

  /// <summary>Computes the average of a sequence of `System.Decimal` values.</summary>
  /// <param name="source">A sequence of `System.Decimal` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static decimal Average(IQueryable<decimal> source);

  /// <summary>Computes the average of a sequence of `System.Double` values.</summary>
  /// <param name="source">A sequence of `System.Double` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average(IQueryable<double> source);

  /// <summary>Computes the average of a sequence of `System.Int32` values.</summary>
  /// <param name="source">A sequence of `System.Int32` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average(IQueryable<int> source);

  /// <summary>Computes the average of a sequence of `System.Int64` values.</summary>
  /// <param name="source">A sequence of `System.Int64` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average(IQueryable<long> source);

  /// <summary>Computes the average of a sequence of nullable `System.Decimal` values.</summary>
  /// <param name="source">A sequence of nullable `System.Decimal` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only `null` values.</returns>
  public static Nullable<decimal> Average(IQueryable<Nullable<decimal>> source);

  /// <summary>Computes the average of a sequence of nullable `System.Double` values.</summary>
  /// <param name="source">A sequence of nullable `System.Double` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only `null` values.</returns>
  public static Nullable<double> Average(IQueryable<Nullable<double>> source);

  /// <summary>Computes the average of a sequence of nullable `System.Int32` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int32` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only `null` values.</returns>
  public static Nullable<double> Average(IQueryable<Nullable<int>> source);

  /// <summary>Computes the average of a sequence of nullable `System.Int64` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int64` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only `null` values.</returns>
  public static Nullable<double> Average(IQueryable<Nullable<long>> source);

  /// <summary>Computes the average of a sequence of nullable `System.Single` values.</summary>
  /// <param name="source">A sequence of nullable `System.Single` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only `null` values.</returns>
  public static Nullable<float> Average(IQueryable<Nullable<float>> source);

  /// <summary>Computes the average of a sequence of `System.Single` values.</summary>
  /// <param name="source">A sequence of `System.Single` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static float Average(IQueryable<float> source);

  /// <summary>Computes the average of a sequence of `System.Decimal` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static decimal Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,decimal>> selector);

  /// <summary>Computes the average of a sequence of `System.Double` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,double>> selector);

  /// <summary>Computes the average of a sequence of `System.Int32` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,int>> selector);

  /// <summary>Computes the average of a sequence of `System.Int64` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,long>> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Decimal` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the `source` sequence is empty or contains only `null` values.</returns>
  public static Nullable<decimal> Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<decimal>>> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Double` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the `source` sequence is empty or contains only `null` values.</returns>
  public static Nullable<double> Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<double>>> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Int32` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the `source` sequence is empty or contains only `null` values.</returns>
  public static Nullable<double> Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<int>>> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Int64` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the `source` sequence is empty or contains only `null` values.</returns>
  public static Nullable<double> Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<long>>> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Single` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the `source` sequence is empty or contains only `null` values.</returns>
  public static Nullable<float> Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<float>>> selector);

  /// <summary>Computes the average of a sequence of `System.Single` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static float Average<TSource>(IQueryable<TSource> source, Expression<Func<TSource,float>> selector);

  /// <summary>Converts the elements of an `System.Linq.IQueryable` to the specified type.</summary>
  /// <param name="source">The `System.Linq.IQueryable` that contains the elements to be converted.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">An element in the sequence cannot be cast to type `TResult`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains each element of the source sequence converted to the specified type.</returns>
  public static IQueryable<TResult> Cast<TResult>(IQueryable source);

  /// <summary>Split the elements of a sequence into chunks of size at most `size`.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to chunk.</param>
  /// <param name="size">The maximum size of each chunk.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is below 1.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements the input sequence split into chunks of size `size`.</returns>
  public static IQueryable<TSource[]> Chunk<TSource>(IQueryable<TSource> source, int size);

  /// <summary>Concatenates two sequences.</summary>
  /// <param name="source1">The first sequence to concatenate.</param>
  /// <param name="source2">The sequence to concatenate to the first sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains the concatenated elements of the two input sequences.</returns>
  public static IQueryable<TSource> Concat<TSource>(IQueryable<TSource> source1, IEnumerable<TSource> source2);

  /// <summary>Determines whether a sequence contains a specified element by using the default equality comparer.</summary>
  /// <param name="source">An `System.Linq.IQueryable` in which to locate `item`.</param>
  /// <param name="item">The object to locate in the sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`true` if the input sequence contains an element that has the specified value; otherwise, `false`.</returns>
  public static bool Contains<TSource>(IQueryable<TSource> source, TSource item);

  /// <summary>Determines whether a sequence contains a specified element by using a specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="source">An `System.Linq.IQueryable` in which to locate `item`.</param>
  /// <param name="item">The object to locate in the sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`true` if the input sequence contains an element that has the specified value; otherwise, `false`.</returns>
  public static bool Contains<TSource>(IQueryable<TSource> source, TSource item, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the number of elements in a sequence.</summary>
  /// <param name="source">The `System.Linq.IQueryable` that contains the elements to be counted.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of elements in `source` is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The number of elements in the input sequence.</returns>
  public static int Count<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the number of elements in the specified sequence that satisfies a condition.</summary>
  /// <param name="source">An `System.Linq.IQueryable` that contains the elements to be counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of elements in `source` is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The number of elements in the sequence that satisfies the condition in the predicate function.</returns>
  public static int Count<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Returns the count of each element from a sequence according to a specified key selector function.</summary>
  /// <param name="source">The sequence to count elements from.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains count for each distinct elements from the source sequence as a `System.Collections.Generic.KeyValuePair` object.</returns>
  public static IQueryable<KeyValuePair<TKey,int>> CountBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns the elements of the specified sequence or the type parameter's default value in a singleton collection if the sequence is empty.</summary>
  /// <param name="source">The `System.Linq.IQueryable` to return a default value for if empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains `default`(`TSource`) if `source` is empty; otherwise, `source`.</returns>
  public static IQueryable<TSource> DefaultIfEmpty<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the elements of the specified sequence or the specified value in a singleton collection if the sequence is empty.</summary>
  /// <param name="source">The `System.Linq.IQueryable` to return the specified value for if empty.</param>
  /// <param name="defaultValue">The value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains `defaultValue` if `source` is empty; otherwise, `source`.</returns>
  public static IQueryable<TSource> DefaultIfEmpty<TSource>(IQueryable<TSource> source, TSource defaultValue);

  /// <summary>Returns distinct elements from a sequence according to a specified key selector function.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains distinct elements from the source sequence.</returns>
  public static IQueryable<TSource> DistinctBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Returns distinct elements from a sequence according to a specified key selector function.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains distinct elements from the source sequence.</returns>
  public static IQueryable<TSource> DistinctBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Returns distinct elements from a sequence by using the default equality comparer to compare values.</summary>
  /// <param name="source">The `System.Linq.IQueryable` to remove duplicates from.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains distinct elements from `source`.</returns>
  public static IQueryable<TSource> Distinct<TSource>(IQueryable<TSource> source);

  /// <summary>Returns distinct elements from a sequence by using a specified `System.Collections.Generic.IEqualityComparer` to compare values.</summary>
  /// <param name="source">The `System.Linq.IQueryable` to remove duplicates from.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `comparer` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains distinct elements from `source`.</returns>
  public static IQueryable<TSource> Distinct<TSource>(IQueryable<TSource> source, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the element at a specified index in a sequence or a default value if the index is out of range.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return an element from.</param>
  /// <param name="index">The index of the element to retrieve, which is either from the start or the end.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`default` if `index` is outside the bounds of the `source` sequence; otherwise, the element at the specified position in the `source` sequence.</returns>
  public static TSource ElementAtOrDefault<TSource>(IQueryable<TSource> source, Index index);

  /// <summary>Returns the element at a specified index in a sequence or a default value if the index is out of range.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return an element from.</param>
  /// <param name="index">The zero-based index of the element to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`default`(`TSource`) if `index` is outside the bounds of `source`; otherwise, the element at the specified position in `source`.</returns>
  public static TSource ElementAtOrDefault<TSource>(IQueryable<TSource> source, int index);

  /// <summary>Returns the element at a specified index in a sequence.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return an element from.</param>
  /// <param name="index">The index of the element to retrieve, which is either from the start or the end.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the bounds of the `source` sequence.</exception>
  /// <returns>The element at the specified position in the `source` sequence.</returns>
  public static TSource ElementAt<TSource>(IQueryable<TSource> source, Index index);

  /// <summary>Returns the element at a specified index in a sequence.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return an element from.</param>
  /// <param name="index">The zero-based index of the element to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <returns>The element at the specified position in `source`.</returns>
  public static TSource ElementAt<TSource>(IQueryable<TSource> source, int index);

  /// <summary>Produces the set difference of two sequences according to a specified key selector function.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose keys that are not also in `source2` will be returned.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose keys that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <returns>A `System.Linq.IQueryable` that contains the set difference of the elements of two sequences.</returns>
  public static IQueryable<TSource> ExceptBy<TSource,TKey>(IQueryable<TSource> source1, IEnumerable<TKey> source2, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Produces the set difference of two sequences according to a specified key selector function.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose keys that are not also in `source2` will be returned.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose keys that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>A `System.Linq.IQueryable` that contains the set difference of the elements of two sequences.</returns>
  public static IQueryable<TSource> ExceptBy<TSource,TKey>(IQueryable<TSource> source1, IEnumerable<TKey> source2, Expression<Func<TSource,TKey>> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Produces the set difference of two sequences by using the default equality comparer to compare values.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose elements that are not also in `source2` will be returned.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose elements that also occur in the first sequence will not appear in the returned sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains the set difference of the two sequences.</returns>
  public static IQueryable<TSource> Except<TSource>(IQueryable<TSource> source1, IEnumerable<TSource> source2);

  /// <summary>Produces the set difference of two sequences by using the specified `System.Collections.Generic.IEqualityComparer` to compare values.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose elements that are not also in `source2` will be returned.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose elements that also occur in the first sequence will not appear in the returned sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains the set difference of the two sequences.</returns>
  public static IQueryable<TSource> Except<TSource>(IQueryable<TSource> source1, IEnumerable<TSource> source2, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the first element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">The `System.Linq.IQueryable` to return the first element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`default`(`TSource`) if `source` is empty; otherwise, the first element in `source`.</returns>
  public static TSource FirstOrDefault<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the first element of a sequence that satisfies a specified condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`default`(`TSource`) if `source` is empty or if no element passes the test specified by `predicate`; otherwise, the first element in `source` that passes the test specified by `predicate`.</returns>
  public static TSource FirstOrDefault<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Returns the first element of the sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`defaultValue` if `source` is empty or if no element passes the test specified by `predicate`; otherwise, the first element in `source` that passes the test specified by `predicate`.</returns>
  public static TSource FirstOrDefault<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate, TSource defaultValue);

  /// <summary>Returns the first element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to return the first element of.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`defaultValue` if `source` is empty; otherwise, the first element in `source`.</returns>
  public static TSource FirstOrDefault<TSource>(IQueryable<TSource> source, TSource defaultValue);

  /// <summary>Returns the first element of a sequence.</summary>
  /// <param name="source">The `System.Linq.IQueryable` to return the first element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty.</exception>
  /// <returns>The first element in `source`.</returns>
  public static TSource First<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the first element of a sequence that satisfies a specified condition.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No element satisfies the condition in `predicate`. -or- The source sequence is empty.</exception>
  /// <returns>The first element in `source` that passes the test in `predicate`.</returns>
  public static TSource First<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Call `Queryable.FullJoin(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IQueryable&lt;ValueTuple&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IQueryable<ValueTuple<TOuter,TInner>> FullJoin<TOuter,TInner,TKey>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Call `Queryable.FullJoin(outer, inner, outerKeySelector, innerKeySelector, resultSelector, comparer)` to obtain a `IQueryable&lt;TResult&gt;` value.</summary>
  public static IQueryable<TResult> FullJoin<TOuter,TInner,TKey,TResult>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, Expression<Func<TOuter,TInner,TResult>> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a specified key selector function.</summary>
  /// <param name="source">An `System.Linq.IQueryable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `IQueryable&lt;IGrouping&lt;TKey, TSource&gt;&gt;` in C# or `IQueryable(Of IGrouping(Of TKey, TSource))` in Visual Basic where each `System.Linq.IGrouping` object contains a sequence of objects and a key.</returns>
  public static IQueryable<IGrouping<TKey,TSource>> GroupBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and compares the keys by using a specified comparer.</summary>
  /// <param name="source">An `System.Linq.IQueryable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `comparer` is `null`.</exception>
  /// <returns>An `IQueryable&lt;IGrouping&lt;TKey, TSource&gt;&gt;` in C# or `IQueryable(Of IGrouping(Of TKey, TSource))` in Visual Basic where each `System.Linq.IGrouping` contains a sequence of objects and a key.</returns>
  public static IQueryable<IGrouping<TKey,TSource>> GroupBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and projects the elements for each group by using a specified function.</summary>
  /// <param name="source">An `System.Linq.IQueryable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is `null`.</exception>
  /// <returns>An `IQueryable&lt;IGrouping&lt;TKey, TElement&gt;&gt;` in C# or `IQueryable(Of IGrouping(Of TKey, TElement))` in Visual Basic where each `System.Linq.IGrouping` contains a sequence of objects of type `TElement` and a key.</returns>
  public static IQueryable<IGrouping<TKey,TElement>> GroupBy<TSource,TKey,TElement>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, Expression<Func<TSource,TElement>> elementSelector);

  /// <summary>Groups the elements of a sequence and projects the elements for each group by using a specified function. Key values are compared by using a specified comparer.</summary>
  /// <param name="source">An `System.Linq.IQueryable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` or `comparer` is `null`.</exception>
  /// <returns>An `IQueryable&lt;IGrouping&lt;TKey, TElement&gt;&gt;` in C# or `IQueryable(Of IGrouping(Of TKey, TElement))` in Visual Basic where each `System.Linq.IGrouping` contains a sequence of objects of type `TElement` and a key.</returns>
  public static IQueryable<IGrouping<TKey,TElement>> GroupBy<TSource,TKey,TElement>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, Expression<Func<TSource,TElement>> elementSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key.</summary>
  /// <param name="source">An `System.Linq.IQueryable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `T:System.Linq.IQueryable`1` that has a type argument of `TResult` and where each element represents a projection over a group and its key.</returns>
  public static IQueryable<TResult> GroupBy<TSource,TKey,TResult>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, Expression<Func<TKey,IEnumerable<TSource>,TResult>> resultSelector);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. Keys are compared by using a specified comparer.</summary>
  /// <param name="source">An `System.Linq.IQueryable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `resultSelector` or `comparer` is `null`.</exception>
  /// <returns>An `T:System.Linq.IQueryable`1` that has a type argument of `TResult` and where each element represents a projection over a group and its key.</returns>
  public static IQueryable<TResult> GroupBy<TSource,TKey,TResult>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, Expression<Func<TKey,IEnumerable<TSource>,TResult>> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. The elements of each group are projected by using a specified function.</summary>
  /// <param name="source">An `System.Linq.IQueryable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `T:System.Linq.IQueryable`1` that has a type argument of `TResult` and where each element represents a projection over a group and its key.</returns>
  public static IQueryable<TResult> GroupBy<TSource,TKey,TElement,TResult>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, Expression<Func<TSource,TElement>> elementSelector, Expression<Func<TKey,IEnumerable<TElement>,TResult>> resultSelector);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. Keys are compared by using a specified comparer and the elements of each group are projected by using a specified function.</summary>
  /// <param name="source">An `System.Linq.IQueryable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` or `resultSelector` or `comparer` is `null`.</exception>
  /// <returns>An `T:System.Linq.IQueryable`1` that has a type argument of `TResult` and where each element represents a projection over a group and its key.</returns>
  public static IQueryable<TResult> GroupBy<TSource,TKey,TElement,TResult>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, Expression<Func<TSource,TElement>> elementSelector, Expression<Func<TKey,IEnumerable<TElement>,TResult>> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Call `Queryable.GroupJoin(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IQueryable&lt;IGrouping&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IQueryable<IGrouping<TOuter,TInner>> GroupJoin<TOuter,TInner,TKey>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on key equality and groups the results. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains elements of type `TResult` obtained by performing a grouped join on two sequences.</returns>
  public static IQueryable<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, Expression<Func<TOuter,IEnumerable<TInner>,TResult>> resultSelector);

  /// <summary>Correlates the elements of two sequences based on key equality and groups the results. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <param name="comparer">A comparer to hash and compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains elements of type `TResult` obtained by performing a grouped join on two sequences.</returns>
  public static IQueryable<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, Expression<Func<TOuter,IEnumerable<TInner>,TResult>> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Return index and the associated item.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return an element from.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An enumerable that incorporates each element index into a tuple.</returns>
  public static IQueryable<ValueTuple<int,TSource>> Index<TSource>(IQueryable<TSource> source);

  /// <summary>Produces the set intersection of two sequences according to a specified key selector function.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose distinct elements that also appear in `source2` will be returned.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  public static IQueryable<TSource> IntersectBy<TSource,TKey>(IQueryable<TSource> source1, IEnumerable<TKey> source2, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Produces the set intersection of two sequences according to a specified key selector function.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose distinct elements that also appear in `source2` will be returned.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  public static IQueryable<TSource> IntersectBy<TSource,TKey>(IQueryable<TSource> source1, IEnumerable<TKey> source2, Expression<Func<TSource,TKey>> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Produces the set intersection of two sequences by using the default equality comparer to compare values.</summary>
  /// <param name="source1">A sequence whose distinct elements that also appear in `source2` are returned.</param>
  /// <param name="source2">A sequence whose distinct elements that also appear in the first sequence are returned.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>A sequence that contains the set intersection of the two sequences.</returns>
  public static IQueryable<TSource> Intersect<TSource>(IQueryable<TSource> source1, IEnumerable<TSource> source2);

  /// <summary>Produces the set intersection of two sequences by using the specified `System.Collections.Generic.IEqualityComparer` to compare values.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose distinct elements that also appear in `source2` are returned.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in the first sequence are returned.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains the set intersection of the two sequences.</returns>
  public static IQueryable<TSource> Intersect<TSource>(IQueryable<TSource> source1, IEnumerable<TSource> source2, IEqualityComparer<TSource> comparer);

  /// <summary>Correlates the elements of two sequences based on matching keys. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that has elements of type `TResult` obtained by performing an inner join on two sequences.</returns>
  public static IQueryable<TResult> Join<TOuter,TInner,TKey,TResult>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, Expression<Func<TOuter,TInner,TResult>> resultSelector);

  /// <summary>Correlates the elements of two sequences based on matching keys. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that has elements of type `TResult` obtained by performing an inner join on two sequences.</returns>
  public static IQueryable<TResult> Join<TOuter,TInner,TKey,TResult>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, Expression<Func<TOuter,TInner,TResult>> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Call `Queryable.Join(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IQueryable&lt;ValueTuple&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IQueryable<ValueTuple<TOuter,TInner>> Join<TOuter,TInner,TKey>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns the last element in a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return the last element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`default`(`TSource`) if `source` is empty; otherwise, the last element in `source`.</returns>
  public static TSource LastOrDefault<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the last element of a sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`default`(`TSource`) if `source` is empty or if no elements pass the test in the predicate function; otherwise, the last element of `source` that passes the test in the predicate function.</returns>
  public static TSource LastOrDefault<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Returns the last element of a sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`defaultValue` if the sequence is empty or if no elements pass the test in the predicate function; otherwise, the last element that passes the test in the predicate function.</returns>
  public static TSource LastOrDefault<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate, TSource defaultValue);

  /// <summary>Returns the last element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return the last element of.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`defaultValue` if the source sequence is empty; otherwise, the last element in the `System.Collections.Generic.IEnumerable`.</returns>
  public static TSource LastOrDefault<TSource>(IQueryable<TSource> source, TSource defaultValue);

  /// <summary>Returns the last element in a sequence.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return the last element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty.</exception>
  /// <returns>The value at the last position in `source`.</returns>
  public static TSource Last<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the last element of a sequence that satisfies a specified condition.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No element satisfies the condition in `predicate`. -or- The source sequence is empty.</exception>
  /// <returns>The last element in `source` that passes the test specified by `predicate`.</returns>
  public static TSource Last<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Correlates the elements of two sequences based on matching keys. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing a left outer join on two sequences.</returns>
  public static IQueryable<TResult> LeftJoin<TOuter,TInner,TKey,TResult>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, Expression<Func<TOuter,TInner,TResult>> resultSelector);

  /// <summary>Correlates the elements of two sequences based on matching keys. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing a left outer join on two sequences.</returns>
  public static IQueryable<TResult> LeftJoin<TOuter,TInner,TKey,TResult>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, Expression<Func<TOuter,TInner,TResult>> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Call `Queryable.LeftJoin(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IQueryable&lt;ValueTuple&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IQueryable<ValueTuple<TOuter,TInner>> LeftJoin<TOuter,TInner,TKey>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns an `System.Int64` that represents the total number of elements in a sequence.</summary>
  /// <param name="source">An `System.Linq.IQueryable` that contains the elements to be counted.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of elements exceeds `System.Int64.MaxValue`.</exception>
  /// <returns>The number of elements in `source`.</returns>
  public static long LongCount<TSource>(IQueryable<TSource> source);

  /// <summary>Returns an `System.Int64` that represents the number of elements in a sequence that satisfy a condition.</summary>
  /// <param name="source">An `System.Linq.IQueryable` that contains the elements to be counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of matching elements exceeds `System.Int64.MaxValue`.</exception>
  /// <returns>The number of elements in `source` that satisfy the condition in the predicate function.</returns>
  public static long LongCount<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Returns the maximum value in a generic `System.Linq.IQueryable` according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The value with the maximum key in the sequence.</returns>
  public static TSource MaxBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Returns the maximum value in a generic `System.Linq.IQueryable` according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The value with the maximum key in the sequence.</returns>
  public static TSource MaxBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IComparer<TSource> comparer);

  /// <summary>Returns the maximum value in a generic `System.Linq.IQueryable` according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The value with the maximum key in the sequence.</returns>
  public static TSource MaxBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IComparer<TKey> comparer);

  /// <summary>Returns the maximum value in a generic `System.Linq.IQueryable`.</summary>
  /// <param name="source">A sequence of values to determine the maximum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static TSource Max<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the maximum value in a generic `System.Linq.IQueryable`.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static TSource Max<TSource>(IQueryable<TSource> source, IComparer<TSource> comparer);

  /// <summary>Invokes a projection function on each element of a generic `System.Linq.IQueryable` and returns the maximum resulting value.</summary>
  /// <param name="source">A sequence of values to determine the maximum of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static TResult Max<TSource,TResult>(IQueryable<TSource> source, Expression<Func<TSource,TResult>> selector);

  /// <summary>Returns the minimum value in a generic `System.Linq.IQueryable` according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The value with the minimum key in the sequence.</returns>
  public static TSource MinBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Returns the minimum value in a generic `System.Linq.IQueryable` according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The value with the minimum key in the sequence.</returns>
  public static TSource MinBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IComparer<TSource> comparer);

  /// <summary>Returns the minimum value in a generic `System.Linq.IQueryable` according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The value with the minimum key in the sequence.</returns>
  public static TSource MinBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IComparer<TKey> comparer);

  /// <summary>Returns the minimum value of a generic `System.Linq.IQueryable`.</summary>
  /// <param name="source">A sequence of values to determine the minimum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static TSource Min<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the minimum value in a generic `System.Linq.IQueryable`.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No object in `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static TSource Min<TSource>(IQueryable<TSource> source, IComparer<TSource> comparer);

  /// <summary>Invokes a projection function on each element of a generic `System.Linq.IQueryable` and returns the minimum resulting value.</summary>
  /// <param name="source">A sequence of values to determine the minimum of.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static TResult Min<TSource,TResult>(IQueryable<TSource> source, Expression<Func<TSource,TResult>> selector);

  /// <summary>Filters the elements of an `System.Linq.IQueryable` based on a specified type.</summary>
  /// <param name="source">An `System.Linq.IQueryable` whose elements to filter.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A collection that contains the elements from `source` that have type `TResult`.</returns>
  public static IQueryable<TResult> OfType<TResult>(IQueryable source);

  /// <summary>Sorts the elements of a sequence in descending order according to a key.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedQueryable` whose elements are sorted in descending order according to a key.</returns>
  public static IOrderedQueryable<TSource> OrderByDescending<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Sorts the elements of a sequence in descending order by using a specified comparer.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `comparer` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedQueryable` whose elements are sorted in descending order according to a key.</returns>
  public static IOrderedQueryable<TSource> OrderByDescending<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IComparer<TKey> comparer);

  /// <summary>Sorts the elements of a sequence in ascending order according to a key.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedQueryable` whose elements are sorted according to a key.</returns>
  public static IOrderedQueryable<TSource> OrderBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Sorts the elements of a sequence in ascending order by using a specified comparer.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `comparer` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedQueryable` whose elements are sorted according to a key.</returns>
  public static IOrderedQueryable<TSource> OrderBy<TSource,TKey>(IQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IComparer<TKey> comparer);

  /// <summary>Sorts the elements of a sequence in descending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted.</returns>
  public static IOrderedQueryable<T> OrderDescending<T>(IQueryable<T> source);

  /// <summary>Sorts the elements of a sequence in descending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted.</returns>
  public static IOrderedQueryable<T> OrderDescending<T>(IQueryable<T> source, IComparer<T> comparer);

  /// <summary>Sorts the elements of a sequence in ascending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted.</returns>
  public static IOrderedQueryable<T> Order<T>(IQueryable<T> source);

  /// <summary>Sorts the elements of a sequence in ascending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted.</returns>
  public static IOrderedQueryable<T> Order<T>(IQueryable<T> source, IComparer<T> comparer);

  /// <summary>Returns a new queryable sequence that contains the elements from `source` plus the specified `element` prepended at the beginning.</summary>
  /// <param name="source">A queryable sequence.</param>
  /// <param name="element">An element of type `TSource` to prepend to `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A new queryable sequence that contains the elements from `source` plus the specified `element` prepended at the beginning.</returns>
  public static IQueryable<TSource> Prepend<TSource>(IQueryable<TSource> source, TSource element);

  /// <summary>Inverts the order of the elements in a sequence.</summary>
  /// <param name="source">A sequence of values to reverse.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` whose elements correspond to those of the input sequence in reverse order.</returns>
  public static IQueryable<TSource> Reverse<TSource>(IQueryable<TSource> source);

  /// <summary>Correlates the elements of two sequences based on matching keys. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing a right outer join on two sequences.</returns>
  public static IQueryable<TResult> RightJoin<TOuter,TInner,TKey,TResult>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, Expression<Func<TOuter,TInner,TResult>> resultSelector);

  /// <summary>Correlates the elements of two sequences based on matching keys. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing a right outer join on two sequences.</returns>
  public static IQueryable<TResult> RightJoin<TOuter,TInner,TKey,TResult>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, Expression<Func<TOuter,TInner,TResult>> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Call `Queryable.RightJoin(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IQueryable&lt;ValueTuple&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IQueryable<ValueTuple<TOuter,TInner>> RightJoin<TOuter,TInner,TKey>(IQueryable<TOuter> outer, IEnumerable<TInner> inner, Expression<Func<TOuter,TKey>> outerKeySelector, Expression<Func<TInner,TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable` and combines the resulting sequences into one sequence.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` whose elements are the result of invoking a one-to-many projection function on each element of the input sequence.</returns>
  public static IQueryable<TResult> SelectMany<TSource,TResult>(IQueryable<TSource> source, Expression<Func<TSource,IEnumerable<TResult>>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable` and combines the resulting sequences into one sequence. The index of each source element is used in the projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A projection function to apply to each element; the second parameter of this function represents the index of the source element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` whose elements are the result of invoking a one-to-many projection function on each element of the input sequence.</returns>
  public static IQueryable<TResult> SelectMany<TSource,TResult>(IQueryable<TSource> source, Expression<Func<TSource,int,IEnumerable<TResult>>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable` and invokes a result selector function on each element therein. The resulting values from each intermediate sequence are combined into a single, one-dimensional sequence and returned.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A projection function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A projection function to apply to each element of each intermediate sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `collectionSelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` whose elements are the result of invoking the one-to-many projection function `collectionSelector` on each element of `source` and then mapping each of those sequence elements and their corresponding `source` element to a result element.</returns>
  public static IQueryable<TResult> SelectMany<TSource,TCollection,TResult>(IQueryable<TSource> source, Expression<Func<TSource,IEnumerable<TCollection>>> collectionSelector, Expression<Func<TSource,TCollection,TResult>> resultSelector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable` that incorporates the index of the source element that produced it. A result selector function is invoked on each element of each intermediate sequence, and the resulting values are combined into a single, one-dimensional sequence and returned.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A projection function to apply to each element of the input sequence; the second parameter of this function represents the index of the source element.</param>
  /// <param name="resultSelector">A projection function to apply to each element of each intermediate sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `collectionSelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` whose elements are the result of invoking the one-to-many projection function `collectionSelector` on each element of `source` and then mapping each of those sequence elements and their corresponding `source` element to a result element.</returns>
  public static IQueryable<TResult> SelectMany<TSource,TCollection,TResult>(IQueryable<TSource> source, Expression<Func<TSource,int,IEnumerable<TCollection>>> collectionSelector, Expression<Func<TSource,TCollection,TResult>> resultSelector);

  /// <summary>Projects each element of a sequence into a new form by incorporating the element's index.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` whose elements are the result of invoking a projection function on each element of `source`.</returns>
  public static IQueryable<TResult> Select<TSource,TResult>(IQueryable<TSource> source, Expression<Func<TSource,int,TResult>> selector);

  /// <summary>Projects each element of a sequence into a new form.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` whose elements are the result of invoking a projection function on each element of `source`.</returns>
  public static IQueryable<TResult> Select<TSource,TResult>(IQueryable<TSource> source, Expression<Func<TSource,TResult>> selector);

  /// <summary>Determines whether two sequences are equal by using the default equality comparer to compare elements.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose elements to compare to those of `source2`.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose elements to compare to those of the first sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>`true` if the two source sequences are of equal length and their corresponding elements compare equal; otherwise, `false`.</returns>
  public static bool SequenceEqual<TSource>(IQueryable<TSource> source1, IEnumerable<TSource> source2);

  /// <summary>Determines whether two sequences are equal by using a specified `System.Collections.Generic.IEqualityComparer` to compare elements.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose elements to compare to those of `source2`.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose elements to compare to those of the first sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to compare elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>`true` if the two source sequences are of equal length and their corresponding elements compare equal; otherwise, `false`.</returns>
  public static bool SequenceEqual<TSource>(IQueryable<TSource> source1, IEnumerable<TSource> source2, IEqualityComparer<TSource> comparer);

  /// <summary>Call `Queryable.Shuffle(source)` to obtain a `IQueryable&lt;TSource&gt;` value.</summary>
  public static IQueryable<TSource> Shuffle<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the only element of a sequence, or a default value if the sequence is empty; this method throws an exception if there is more than one element in the sequence.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return the single element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` has more than one element.</exception>
  /// <returns>The single element of the input sequence, or `default`(`TSource`) if the sequence contains no elements.</returns>
  public static TSource SingleOrDefault<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition or a default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return a single element from.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">More than one element satisfies the condition in `predicate`.</exception>
  /// <returns>The single element of the input sequence that satisfies the condition in `predicate`, or `default`(`TSource`) if no such element is found.</returns>
  public static TSource SingleOrDefault<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition or a default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return a single element from.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">More than one element satisfies the condition in `predicate`.</exception>
  /// <returns>The single element of the input sequence that satisfies the condition, or `defaultValue` if no such element is found.</returns>
  public static TSource SingleOrDefault<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate, TSource defaultValue);

  /// <summary>Returns the only element of a sequence, or a default value if the sequence is empty; this method throws an exception if there is more than one element in the sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return the single element of.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The input sequence contains more than one element.</exception>
  /// <returns>The single element of the input sequence, or `defaultValue` if the sequence contains no elements.</returns>
  public static TSource SingleOrDefault<TSource>(IQueryable<TSource> source, TSource defaultValue);

  /// <summary>Returns the only element of a sequence, and throws an exception if there is not exactly one element in the sequence.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return the single element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` has more than one element. -or- The source sequence is empty.</exception>
  /// <returns>The single element of the input sequence.</returns>
  public static TSource Single<TSource>(IQueryable<TSource> source);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition, and throws an exception if more than one such element exists.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return a single element from.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No element satisfies the condition in `predicate`. -or- More than one element satisfies the condition in `predicate`. -or- The source sequence is empty.</exception>
  /// <returns>The single element of the input sequence that satisfies the condition in `predicate`.</returns>
  public static TSource Single<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Returns a new queryable sequence that contains the elements from `source` with the last `count` elements of the source queryable sequence omitted.</summary>
  /// <param name="source">A queryable sequence.</param>
  /// <param name="count">The number of elements to omit from the end of the queryable sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A new queryable sequence that contains the elements from `source` minus `count` elements from the end of the queryable sequence.</returns>
  public static IQueryable<TSource> SkipLast<TSource>(IQueryable<TSource> source, int count);

  /// <summary>Bypasses elements in a sequence as long as a specified condition is true and then returns the remaining elements.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains elements from `source` starting at the first element in the linear series that does not pass the test specified by `predicate`.</returns>
  public static IQueryable<TSource> SkipWhile<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Bypasses elements in a sequence as long as a specified condition is true and then returns the remaining elements. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition; the second parameter of this function represents the index of the source element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains elements from `source` starting at the first element in the linear series that does not pass the test specified by `predicate`.</returns>
  public static IQueryable<TSource> SkipWhile<TSource>(IQueryable<TSource> source, Expression<Func<TSource,int,bool>> predicate);

  /// <summary>Bypasses a specified number of elements in a sequence and then returns the remaining elements.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to return elements from.</param>
  /// <param name="count">The number of elements to skip before returning the remaining elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains elements that occur after the specified index in the input sequence.</returns>
  public static IQueryable<TSource> Skip<TSource>(IQueryable<TSource> source, int count);

  /// <summary>Computes the sum of a sequence of `System.Decimal` values.</summary>
  /// <param name="source">A sequence of `System.Decimal` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static decimal Sum(IQueryable<decimal> source);

  /// <summary>Computes the sum of a sequence of `System.Double` values.</summary>
  /// <param name="source">A sequence of `System.Double` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static double Sum(IQueryable<double> source);

  /// <summary>Computes the sum of a sequence of `System.Int32` values.</summary>
  /// <param name="source">A sequence of `System.Int32` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static int Sum(IQueryable<int> source);

  /// <summary>Computes the sum of a sequence of `System.Int64` values.</summary>
  /// <param name="source">A sequence of `System.Int64` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static long Sum(IQueryable<long> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Decimal` values.</summary>
  /// <param name="source">A sequence of nullable `System.Decimal` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<decimal> Sum(IQueryable<Nullable<decimal>> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Double` values.</summary>
  /// <param name="source">A sequence of nullable `System.Double` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<double> Sum(IQueryable<Nullable<double>> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Int32` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int32` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<int> Sum(IQueryable<Nullable<int>> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Int64` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int64` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<long> Sum(IQueryable<Nullable<long>> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Single` values.</summary>
  /// <param name="source">A sequence of nullable `System.Single` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<float> Sum(IQueryable<Nullable<float>> source);

  /// <summary>Computes the sum of a sequence of `System.Single` values.</summary>
  /// <param name="source">A sequence of `System.Single` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static float Sum(IQueryable<float> source);

  /// <summary>Computes the sum of the sequence of `System.Decimal` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static decimal Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,decimal>> selector);

  /// <summary>Computes the sum of the sequence of `System.Double` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static double Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,double>> selector);

  /// <summary>Computes the sum of the sequence of `System.Int32` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static int Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,int>> selector);

  /// <summary>Computes the sum of the sequence of `System.Int64` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static long Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,long>> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Decimal` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<decimal> Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<decimal>>> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Double` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<double> Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<double>>> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Int32` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<int> Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<int>>> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Int64` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<long> Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<long>>> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Single` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<float> Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,Nullable<float>>> selector);

  /// <summary>Computes the sum of the sequence of `System.Single` values that is obtained by invoking a projection function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values of type `TSource`.</param>
  /// <param name="selector">A projection function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static float Sum<TSource>(IQueryable<TSource> source, Expression<Func<TSource,float>> selector);

  /// <summary>Returns a new queryable sequence that contains the last `count` elements from `source`.</summary>
  /// <param name="source">A queryable sequence instance.</param>
  /// <param name="count">The number of elements to take from the end of the queryable sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A new queryable sequence that contains the last `count` elements from `source`.</returns>
  public static IQueryable<TSource> TakeLast<TSource>(IQueryable<TSource> source, int count);

  /// <summary>Returns elements from a sequence as long as a specified condition is true.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains elements from the input sequence occurring before the element at which the test specified by `predicate` no longer passes.</returns>
  public static IQueryable<TSource> TakeWhile<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Returns elements from a sequence as long as a specified condition is true. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition; the second parameter of the function represents the index of the element in the source sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains elements from the input sequence occurring before the element at which the test specified by `predicate` no longer passes.</returns>
  public static IQueryable<TSource> TakeWhile<TSource>(IQueryable<TSource> source, Expression<Func<TSource,int,bool>> predicate);

  /// <summary>Returns a specified number of contiguous elements from the start of a sequence.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="count">The number of elements to return.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains the specified number of elements from the start of `source`.</returns>
  public static IQueryable<TSource> Take<TSource>(IQueryable<TSource> source, int count);

  /// <summary>Returns a specified range of contiguous elements from a sequence.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="range">The range of elements to return, which has start and end indexes either from the start or the end.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains the specified `range` of elements from the `source` sequence.</returns>
  public static IQueryable<TSource> Take<TSource>(IQueryable<TSource> source, Range range);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in descending order, according to a key.</summary>
  /// <param name="source">An `System.Linq.IOrderedQueryable` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedQueryable` whose elements are sorted in descending order according to a key.</returns>
  public static IOrderedQueryable<TSource> ThenByDescending<TSource,TKey>(IOrderedQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in descending order by using a specified comparer.</summary>
  /// <param name="source">An `System.Linq.IOrderedQueryable` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `comparer` is `null`.</exception>
  /// <returns>A collection whose elements are sorted in descending order according to a key.</returns>
  public static IOrderedQueryable<TSource> ThenByDescending<TSource,TKey>(IOrderedQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IComparer<TKey> comparer);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in ascending order according to a key.</summary>
  /// <param name="source">An `System.Linq.IOrderedQueryable` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedQueryable` whose elements are sorted according to a key.</returns>
  public static IOrderedQueryable<TSource> ThenBy<TSource,TKey>(IOrderedQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in ascending order by using a specified comparer.</summary>
  /// <param name="source">An `System.Linq.IOrderedQueryable` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `comparer` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedQueryable` whose elements are sorted according to a key.</returns>
  public static IOrderedQueryable<TSource> ThenBy<TSource,TKey>(IOrderedQueryable<TSource> source, Expression<Func<TSource,TKey>> keySelector, IComparer<TKey> comparer);

  /// <summary>Produces the set union of two sequences according to a specified key selector function.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose distinct elements form the first set for the union.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose distinct elements form the second set for the union.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements from both input sequences, excluding duplicates.</returns>
  public static IQueryable<TSource> UnionBy<TSource,TKey>(IQueryable<TSource> source1, IEnumerable<TSource> source2, Expression<Func<TSource,TKey>> keySelector);

  /// <summary>Produces the set union of two sequences according to a specified key selector function.</summary>
  /// <param name="source1">An `System.Linq.IQueryable` whose distinct elements form the first set for the union.</param>
  /// <param name="source2">An `System.Collections.Generic.IEnumerable` whose distinct elements form the second set for the union.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements from both input sequences, excluding duplicates.</returns>
  public static IQueryable<TSource> UnionBy<TSource,TKey>(IQueryable<TSource> source1, IEnumerable<TSource> source2, Expression<Func<TSource,TKey>> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Produces the set union of two sequences by using the default equality comparer.</summary>
  /// <param name="source1">A sequence whose distinct elements form the first set for the union operation.</param>
  /// <param name="source2">A sequence whose distinct elements form the second set for the union operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains the elements from both input sequences, excluding duplicates.</returns>
  public static IQueryable<TSource> Union<TSource>(IQueryable<TSource> source1, IEnumerable<TSource> source2);

  /// <summary>Produces the set union of two sequences by using a specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="source1">A sequence whose distinct elements form the first set for the union operation.</param>
  /// <param name="source2">A sequence whose distinct elements form the second set for the union operation.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains the elements from both input sequences, excluding duplicates.</returns>
  public static IQueryable<TSource> Union<TSource>(IQueryable<TSource> source1, IEnumerable<TSource> source2, IEqualityComparer<TSource> comparer);

  /// <summary>Filters a sequence of values based on a predicate.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to filter.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains elements from the input sequence that satisfy the condition specified by `predicate`.</returns>
  public static IQueryable<TSource> Where<TSource>(IQueryable<TSource> source, Expression<Func<TSource,bool>> predicate);

  /// <summary>Filters a sequence of values based on a predicate. Each element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">An `System.Linq.IQueryable` to filter.</param>
  /// <param name="predicate">A function to test each element for a condition; the second parameter of the function represents the index of the element in the source sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains elements from the input sequence that satisfy the condition specified by `predicate`.</returns>
  public static IQueryable<TSource> Where<TSource>(IQueryable<TSource> source, Expression<Func<TSource,int,bool>> predicate);

  /// <summary>Produces a sequence of tuples with elements from the two specified sequences.</summary>
  /// <param name="source1">The first sequence to merge.</param>
  /// <param name="source2">The second sequence to merge.</param>
  /// <returns>A sequence of tuples with elements taken from the first and second sequences, in that order.</returns>
  public static IQueryable<ValueTuple<TFirst,TSecond>> Zip<TFirst,TSecond>(IQueryable<TFirst> source1, IEnumerable<TSecond> source2);

  /// <summary>Produces a sequence of tuples with elements from the three specified sequences.</summary>
  /// <param name="source1">The first sequence to merge.</param>
  /// <param name="source2">The second sequence to merge.</param>
  /// <param name="source3">The third sequence to merge.</param>
  /// <returns>A sequence of tuples with elements taken from the first, second and third sequences, in that order.</returns>
  public static IQueryable<ValueTuple<TFirst,TSecond,TThird>> Zip<TFirst,TSecond,TThird>(IQueryable<TFirst> source1, IEnumerable<TSecond> source2, IEnumerable<TThird> source3);

  /// <summary>Merges two sequences by using the specified predicate function.</summary>
  /// <param name="source1">The first sequence to merge.</param>
  /// <param name="source2">The second sequence to merge.</param>
  /// <param name="resultSelector">A function that specifies how to merge the elements from the two sequences.</param>
  /// <exception cref="T:System.ArgumentNullException">`source1` or `source2` is `null`.</exception>
  /// <returns>An `System.Linq.IQueryable` that contains merged elements of two input sequences.</returns>
  public static IQueryable<TResult> Zip<TFirst,TSecond,TResult>(IQueryable<TFirst> source1, IEnumerable<TSecond> source2, Expression<Func<TFirst,TSecond,TResult>> resultSelector);
}
