using System.Linq;

/// <summary>Provides a set of `static` (`Shared` in Visual Basic) methods for querying objects that implement `System.Collections.Generic.IEnumerable`.</summary>
public class Enumerable {

  /// <summary>Applies an accumulator function over a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to aggregate over.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `func` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The final accumulator value.</returns>
  public static TSource Aggregate<TSource>(IEnumerable<TSource> source, Func<TSource,TSource,TSource> func);

  /// <summary>Applies an accumulator function over a sequence. The specified seed value is used as the initial accumulator value.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `func` is `null`.</exception>
  /// <returns>The final accumulator value.</returns>
  public static TAccumulate Aggregate<TSource,TAccumulate>(IEnumerable<TSource> source, TAccumulate seed, Func<TAccumulate,TSource,TAccumulate> func);

  /// <summary>Applies an accumulator function over a sequence. The specified seed value is used as the initial accumulator value, and the specified function is used to select the result value.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="resultSelector">A function to transform the final accumulator value into the result value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `func` or `resultSelector` is `null`.</exception>
  /// <returns>The transformed final accumulator value.</returns>
  public static TResult Aggregate<TSource,TAccumulate,TResult>(IEnumerable<TSource> source, TAccumulate seed, Func<TAccumulate,TSource,TAccumulate> func, Func<TAccumulate,TResult> resultSelector);

  /// <summary>Applies an accumulator function over a sequence, grouping results by key.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to aggregate over.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the aggregates corresponding to each key deriving from `source`.</returns>
  public static IEnumerable<KeyValuePair<TKey,TAccumulate>> AggregateBy<TSource,TKey,TAccumulate>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, TAccumulate seed, Func<TAccumulate,TSource,TAccumulate> func, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Applies an accumulator function over a sequence, grouping results by key.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to aggregate over.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="seedSelector">A factory for the initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the aggregates corresponding to each key deriving from `source`.</returns>
  public static IEnumerable<KeyValuePair<TKey,TAccumulate>> AggregateBy<TSource,TKey,TAccumulate>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TKey,TAccumulate> seedSelector, Func<TAccumulate,TSource,TAccumulate> func, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Determines whether all elements of a sequence satisfy a condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` that contains the elements to apply the predicate to.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`true` if every element of the source sequence passes the test in the specified predicate, or if the sequence is empty; otherwise, `false`.</returns>
  public static bool All<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Determines whether a sequence contains any elements.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to check for emptiness.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`true` if the source sequence contains any elements; otherwise, `false`.</returns>
  public static bool Any<TSource>(IEnumerable<TSource> source);

  /// <summary>Determines whether any element of a sequence satisfies a condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to apply the predicate to.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`true` if the source sequence is not empty and at least one of its elements passes the test in the specified predicate; otherwise, `false`.</returns>
  public static bool Any<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Appends a value to the end of the sequence.</summary>
  /// <param name="source">A sequence of values.</param>
  /// <param name="element">The value to append to `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A new sequence that ends with `element`.</returns>
  public static IEnumerable<TSource> Append<TSource>(IEnumerable<TSource> source, TSource element);

  /// <summary>Returns the input typed as `System.Collections.Generic.IEnumerable`.</summary>
  /// <param name="source">The sequence to type as `System.Collections.Generic.IEnumerable`.</param>
  /// <returns>The input sequence typed as `System.Collections.Generic.IEnumerable`.</returns>
  public static IEnumerable<TSource> AsEnumerable<TSource>(IEnumerable<TSource> source);

  /// <summary>Computes the average of a sequence of `System.Decimal` values.</summary>
  /// <param name="source">A sequence of `System.Decimal` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static decimal Average(IEnumerable<decimal> source);

  /// <summary>Computes the average of a sequence of `System.Double` values.</summary>
  /// <param name="source">A sequence of `System.Double` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average(IEnumerable<double> source);

  /// <summary>Computes the average of a sequence of `System.Int32` values.</summary>
  /// <param name="source">A sequence of `System.Int32` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average(IEnumerable<int> source);

  /// <summary>Computes the average of a sequence of `System.Int64` values.</summary>
  /// <param name="source">A sequence of `System.Int64` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average(IEnumerable<long> source);

  /// <summary>Computes the average of a sequence of nullable `System.Decimal` values.</summary>
  /// <param name="source">A sequence of nullable `System.Decimal` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<decimal> Average(IEnumerable<Nullable<decimal>> source);

  /// <summary>Computes the average of a sequence of nullable `System.Double` values.</summary>
  /// <param name="source">A sequence of nullable `System.Double` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<double> Average(IEnumerable<Nullable<double>> source);

  /// <summary>Computes the average of a sequence of nullable `System.Int32` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int32` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<double> Average(IEnumerable<Nullable<int>> source);

  /// <summary>Computes the average of a sequence of nullable `System.Int64` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int64` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<double> Average(IEnumerable<Nullable<long>> source);

  /// <summary>Computes the average of a sequence of nullable `System.Single` values.</summary>
  /// <param name="source">A sequence of nullable `System.Single` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<float> Average(IEnumerable<Nullable<float>> source);

  /// <summary>Computes the average of a sequence of `System.Single` values.</summary>
  /// <param name="source">A sequence of `System.Single` values to calculate the average of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static float Average(IEnumerable<float> source);

  /// <summary>Computes the average of a sequence of `System.Decimal` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static decimal Average<TSource>(IEnumerable<TSource> source, Func<TSource,decimal> selector);

  /// <summary>Computes the average of a sequence of `System.Double` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average<TSource>(IEnumerable<TSource> source, Func<TSource,double> selector);

  /// <summary>Computes the average of a sequence of `System.Int32` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average<TSource>(IEnumerable<TSource> source, Func<TSource,int> selector);

  /// <summary>Computes the average of a sequence of `System.Int64` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average<TSource>(IEnumerable<TSource> source, Func<TSource,long> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Decimal` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<decimal> Average<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<decimal>> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Double` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<double> Average<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<double>> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Int32` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<double> Average<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<int>> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Int64` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<double> Average<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<long>> selector);

  /// <summary>Computes the average of a sequence of nullable `System.Single` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The average of the sequence of values, or `null` if the source sequence is empty or contains only values that are `null`.</returns>
  public static Nullable<float> Average<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<float>> selector);

  /// <summary>Computes the average of a sequence of `System.Single` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static float Average<TSource>(IEnumerable<TSource> source, Func<TSource,float> selector);

  /// <summary>Casts the elements of an `System.Collections.IEnumerable` to the specified type.</summary>
  /// <param name="source">The `System.Collections.IEnumerable` that contains the elements to be cast to type `TResult`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">An element in the sequence cannot be cast to type `TResult`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains each element of the source sequence cast to the specified type.</returns>
  public static IEnumerable<TResult> Cast<TResult>(IEnumerable source);

  /// <summary>Splits the elements of a sequence into chunks of size at most `size`.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to chunk.</param>
  /// <param name="size">The maximum size of each chunk.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is below 1.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements the input sequence split into chunks of size `size`.</returns>
  public static IEnumerable<TSource[]> Chunk<TSource>(IEnumerable<TSource> source, int size);

  /// <summary>Concatenates two sequences.</summary>
  /// <param name="first">The first sequence to concatenate.</param>
  /// <param name="second">The sequence to concatenate to the first sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the concatenated elements of the two input sequences.</returns>
  public static IEnumerable<TSource> Concat<TSource>(IEnumerable<TSource> first, IEnumerable<TSource> second);

  /// <summary>Determines whether a sequence contains a specified element by using the default equality comparer.</summary>
  /// <param name="source">A sequence in which to locate a value.</param>
  /// <param name="value">The value to locate in the sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`true` if the source sequence contains an element that has the specified value; otherwise, `false`.</returns>
  public static bool Contains<TSource>(IEnumerable<TSource> source, TSource value);

  /// <summary>Determines whether a sequence contains a specified element by using a specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="source">A sequence in which to locate a value.</param>
  /// <param name="value">The value to locate in the sequence.</param>
  /// <param name="comparer">An equality comparer to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`true` if the source sequence contains an element that has the specified value; otherwise, `false`.</returns>
  public static bool Contains<TSource>(IEnumerable<TSource> source, TSource value, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the number of elements in a sequence.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of elements in `source` is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The number of elements in the input sequence.</returns>
  public static int Count<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns a number that represents how many elements in the specified sequence satisfy a condition.</summary>
  /// <param name="source">A sequence that contains elements to be tested and counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of elements in `source` is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>A number that represents how many elements in the sequence satisfy the condition in the predicate function.</returns>
  public static int Count<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the count of elements in the source sequence grouped by key.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the frequencies of each key occurrence in `source`.</returns>
  public static IEnumerable<KeyValuePair<TKey,int>> CountBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Returns the elements of the specified sequence or the type parameter's default value in a singleton collection if the sequence is empty.</summary>
  /// <param name="source">The sequence to return a default value for if it is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` object that contains the default value for the `TSource` type if `source` is empty; otherwise, `source`.</returns>
  public static IEnumerable<TSource> DefaultIfEmpty<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the elements of the specified sequence or the specified value in a singleton collection if the sequence is empty.</summary>
  /// <param name="source">The sequence to return the specified value for if it is empty.</param>
  /// <param name="defaultValue">The value to return if the sequence is empty.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains `defaultValue` if `source` is empty; otherwise, `source`.</returns>
  public static IEnumerable<TSource> DefaultIfEmpty<TSource>(IEnumerable<TSource> source, TSource defaultValue);

  /// <summary>Returns distinct elements from a sequence according to a specified key selector function.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains distinct elements from the source sequence.</returns>
  public static IEnumerable<TSource> DistinctBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Returns distinct elements from a sequence according to a specified key selector function and using a specified comparer to compare keys.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains distinct elements from the source sequence.</returns>
  public static IEnumerable<TSource> DistinctBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Returns distinct elements from a sequence by using the default equality comparer to compare values.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains distinct elements from the source sequence.</returns>
  public static IEnumerable<TSource> Distinct<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns distinct elements from a sequence by using a specified `System.Collections.Generic.IEqualityComparer` to compare values.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains distinct elements from the source sequence.</returns>
  public static IEnumerable<TSource> Distinct<TSource>(IEnumerable<TSource> source, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the element at a specified index in a sequence or a default value if the index is out of range.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="index">The index of the element to retrieve, which is either from the beginning or the end of the sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`default` if `index` is outside the bounds of the `source` sequence; otherwise, the element at the specified position in the `source` sequence.</returns>
  public static TSource ElementAtOrDefault<TSource>(IEnumerable<TSource> source, Index index);

  /// <summary>Returns the element at a specified index in a sequence or a default value if the index is out of range.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="index">The zero-based index of the element to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`default`(`TSource`) if the index is outside the bounds of the source sequence; otherwise, the element at the specified position in the source sequence.</returns>
  public static TSource ElementAtOrDefault<TSource>(IEnumerable<TSource> source, int index);

  /// <summary>Returns the element at a specified index in a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="index">The index of the element to retrieve, which is either from the beginning or the end of the sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the bounds of the `source` sequence.</exception>
  /// <returns>The element at the specified position in the `source` sequence.</returns>
  public static TSource ElementAt<TSource>(IEnumerable<TSource> source, Index index);

  /// <summary>Returns the element at a specified index in a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="index">The zero-based index of the element to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to the number of elements in `source`.</exception>
  /// <returns>The element at the specified position in the source sequence.</returns>
  public static TSource ElementAt<TSource>(IEnumerable<TSource> source, int index);

  /// <summary>Returns an empty `System.Collections.Generic.IEnumerable` that has the specified type argument.</summary>
  /// <returns>An empty `System.Collections.Generic.IEnumerable` whose type argument is `TResult`.</returns>
  public static IEnumerable<TResult> Empty<TResult>();

  /// <summary>Produces the set difference of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose keys that are not also in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose keys that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <returns>A sequence that contains the set difference of the elements of two sequences.</returns>
  public static IEnumerable<TSource> ExceptBy<TSource,TKey>(IEnumerable<TSource> first, IEnumerable<TKey> second, Func<TSource,TKey> keySelector);

  /// <summary>Produces the set difference of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose keys that are not also in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose keys that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <returns>A sequence that contains the set difference of the elements of two sequences.</returns>
  public static IEnumerable<TSource> ExceptBy<TSource,TKey>(IEnumerable<TSource> first, IEnumerable<TKey> second, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Produces the set difference of two sequences by using the default equality comparer to compare values.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose elements that are not also in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose elements that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>A sequence that contains the set difference of the elements of two sequences.</returns>
  public static IEnumerable<TSource> Except<TSource>(IEnumerable<TSource> first, IEnumerable<TSource> second);

  /// <summary>Produces the set difference of two sequences by using the specified `System.Collections.Generic.IEqualityComparer` to compare values.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose elements that are not also in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose elements that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>A sequence that contains the set difference of the elements of two sequences.</returns>
  public static IEnumerable<TSource> Except<TSource>(IEnumerable<TSource> first, IEnumerable<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the first element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to return the first element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`default`(`TSource`) if `source` is empty; otherwise, the first element in `source`.</returns>
  public static TSource FirstOrDefault<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the first element of a sequence, or a specified default value if the sequence contains no elements.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to return the first element of.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`defaultValue` if `source` is empty; otherwise, the first element in `source`.</returns>
  public static TSource FirstOrDefault<TSource>(IEnumerable<TSource> source, TSource defaultValue);

  /// <summary>Returns the first element of the sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`default`(`TSource`) if `source` is empty or if no element passes the test specified by `predicate`; otherwise, the first element in `source` that passes the test specified by `predicate`.</returns>
  public static TSource FirstOrDefault<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the first element of the sequence that satisfies a condition, or a specified default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`defaultValue` if `source` is empty or if no element passes the test specified by `predicate`; otherwise, the first element in `source` that passes the test specified by `predicate`.</returns>
  public static TSource FirstOrDefault<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate, TSource defaultValue);

  /// <summary>Returns the first element of a sequence.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to return the first element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty.</exception>
  /// <returns>The first element in the specified sequence.</returns>
  public static TSource First<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the first element in a sequence that satisfies a specified condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No element satisfies the condition in `predicate`. -or- The source sequence is empty.</exception>
  /// <returns>The first element in the sequence that passes the test in the specified predicate function.</returns>
  public static TSource First<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Call `Enumerable.FullJoin(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IEnumerable&lt;ValueTuple&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IEnumerable<ValueTuple<TOuter,TInner>> FullJoin<TOuter,TInner,TKey>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Call `Enumerable.FullJoin(outer, inner, outerKeySelector, innerKeySelector, resultSelector, comparer)` to obtain a `IEnumerable&lt;TResult&gt;` value.</summary>
  public static IEnumerable<TResult> FullJoin<TOuter,TInner,TKey,TResult>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a specified key selector function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `IEnumerable&lt;IGrouping&lt;TKey, TSource&gt;&gt;` in C# or `IEnumerable(Of IGrouping(Of TKey, TSource))` in Visual Basic where each `System.Linq.IGrouping` object contains a sequence of objects and a key.</returns>
  public static IEnumerable<IGrouping<TKey,TSource>> GroupBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and compares the keys by using a specified comparer.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `IEnumerable&lt;IGrouping&lt;TKey, TSource&gt;&gt;` in C# or `IEnumerable(Of IGrouping(Of TKey, TSource))` in Visual Basic where each `System.Linq.IGrouping` object contains a collection of objects and a key.</returns>
  public static IEnumerable<IGrouping<TKey,TSource>> GroupBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and projects the elements for each group by using a specified function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in the `System.Linq.IGrouping`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is `null`.</exception>
  /// <returns>An `IEnumerable&lt;IGrouping&lt;TKey, TElement&gt;&gt;` in C# or `IEnumerable(Of IGrouping(Of TKey, TElement))` in Visual Basic where each `System.Linq.IGrouping` object contains a collection of objects of type `TElement` and a key.</returns>
  public static IEnumerable<IGrouping<TKey,TElement>> GroupBy<TSource,TKey,TElement>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector);

  /// <summary>Groups the elements of a sequence according to a key selector function. The keys are compared by using a comparer and each group's elements are projected by using a specified function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is `null`.</exception>
  /// <returns>An `IEnumerable&lt;IGrouping&lt;TKey, TElement&gt;&gt;` in C# or `IEnumerable(Of IGrouping(Of TKey, TElement))` in Visual Basic where each `System.Linq.IGrouping` object contains a collection of objects of type `TElement` and a key.</returns>
  public static IEnumerable<IGrouping<TKey,TElement>> GroupBy<TSource,TKey,TElement>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `resultSelector` is `null`.</exception>
  /// <returns>A collection of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  public static IEnumerable<TResult> GroupBy<TSource,TKey,TResult>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TKey,IEnumerable<TSource>,TResult> resultSelector);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. The keys are compared by using a specified comparer.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `resultSelector` is `null`.</exception>
  /// <returns>A collection of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  public static IEnumerable<TResult> GroupBy<TSource,TKey,TResult>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TKey,IEnumerable<TSource>,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. The elements of each group are projected by using a specified function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` or `resultSelector` is `null`.</exception>
  /// <returns>A collection of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  public static IEnumerable<TResult> GroupBy<TSource,TKey,TElement,TResult>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, Func<TKey,IEnumerable<TElement>,TResult> resultSelector);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. Key values are compared by using a specified comparer, and the elements of each group are projected by using a specified function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` or `resultSelector` is `null`.</exception>
  /// <returns>A collection of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  public static IEnumerable<TResult> GroupBy<TSource,TKey,TElement,TResult>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, Func<TKey,IEnumerable<TElement>,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Call `Enumerable.GroupJoin(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IEnumerable&lt;IGrouping&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IEnumerable<IGrouping<TOuter,TInner>> GroupJoin<TOuter,TInner,TKey>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on equality of keys and groups the results. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains elements of type `TResult` that are obtained by performing a grouped join on two sequences.</returns>
  public static IEnumerable<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,IEnumerable<TInner>,TResult> resultSelector);

  /// <summary>Correlates the elements of two sequences based on key equality and groups the results. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains elements of type `TResult` that are obtained by performing a grouped join on two sequences.</returns>
  public static IEnumerable<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,IEnumerable<TInner>,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Returns an enumerable that incorporates the element's index into a tuple.</summary>
  /// <param name="source">The source enumerable providing the elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An enumerable that incorporates each element index into a tuple.</returns>
  public static IEnumerable<ValueTuple<int,TSource>> Index<TSource>(IEnumerable<TSource> source);

  /// <summary>Generates an infinite sequence that begins with `start` and yields additional values each incremented by `step`.</summary>
  /// <param name="start">The starting value.</param>
  /// <param name="step">The amount by which the next yielded value should be incremented from the previous yielded value.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the sequence.</returns>
  public static IEnumerable<T> InfiniteSequence<T>(T start, T step);

  /// <summary>Produces the set intersection of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  public static IEnumerable<TSource> IntersectBy<TSource,TKey>(IEnumerable<TSource> first, IEnumerable<TKey> second, Func<TSource,TKey> keySelector);

  /// <summary>Produces the set intersection of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  public static IEnumerable<TSource> IntersectBy<TSource,TKey>(IEnumerable<TSource> first, IEnumerable<TKey> second, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Produces the set intersection of two sequences by using the default equality comparer to compare values.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  public static IEnumerable<TSource> Intersect<TSource>(IEnumerable<TSource> first, IEnumerable<TSource> second);

  /// <summary>Produces the set intersection of two sequences by using the specified `System.Collections.Generic.IEqualityComparer` to compare values.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  public static IEnumerable<TSource> Intersect<TSource>(IEnumerable<TSource> first, IEnumerable<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Correlates the elements of two sequences based on matching keys. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing an inner join on two sequences.</returns>
  public static IEnumerable<TResult> Join<TOuter,TInner,TKey,TResult>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector);

  /// <summary>Correlates the elements of two sequences based on matching keys. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing an inner join on two sequences.</returns>
  public static IEnumerable<TResult> Join<TOuter,TInner,TKey,TResult>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Call `Enumerable.Join(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IEnumerable&lt;ValueTuple&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IEnumerable<ValueTuple<TOuter,TInner>> Join<TOuter,TInner,TKey>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns the last element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return the last element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`default`(`TSource`) if the source sequence is empty; otherwise, the last element in the `System.Collections.Generic.IEnumerable`.</returns>
  public static TSource LastOrDefault<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the last element of a sequence, or a specified default value if the sequence contains no elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return the last element of.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`defaultValue` if the source sequence is empty; otherwise, the last element in the `System.Collections.Generic.IEnumerable`.</returns>
  public static TSource LastOrDefault<TSource>(IEnumerable<TSource> source, TSource defaultValue);

  /// <summary>Returns the last element of a sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`default`(`TSource`) if the sequence is empty or if no elements pass the test in the predicate function; otherwise, the last element that passes the test in the predicate function.</returns>
  public static TSource LastOrDefault<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the last element of a sequence that satisfies a condition, or a specified default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>`defaultValue` if the sequence is empty or if no elements pass the test in the predicate function; otherwise, the last element that passes the test in the predicate function.</returns>
  public static TSource LastOrDefault<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate, TSource defaultValue);

  /// <summary>Returns the last element of a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return the last element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty.</exception>
  /// <returns>The value at the last position in the source sequence.</returns>
  public static TSource Last<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the last element of a sequence that satisfies a specified condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No element satisfies the condition in `predicate`. -or- The source sequence is empty.</exception>
  /// <returns>The last element in the sequence that passes the test in the specified predicate function.</returns>
  public static TSource Last<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Correlates the elements of two sequences based on matching keys. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing a left outer join on two sequences.</returns>
  public static IEnumerable<TResult> LeftJoin<TOuter,TInner,TKey,TResult>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector);

  /// <summary>Correlates the elements of two sequences based on matching keys. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing a left outer join on two sequences.</returns>
  public static IEnumerable<TResult> LeftJoin<TOuter,TInner,TKey,TResult>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Call `Enumerable.LeftJoin(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IEnumerable&lt;ValueTuple&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IEnumerable<ValueTuple<TOuter,TInner>> LeftJoin<TOuter,TInner,TKey>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns an `System.Int64` that represents the total number of elements in a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` that contains the elements to be counted.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of elements exceeds `System.Int64.MaxValue`.</exception>
  /// <returns>The number of elements in the source sequence.</returns>
  public static long LongCount<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns an `System.Int64` that represents how many elements in a sequence satisfy a condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` that contains the elements to be counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of matching elements exceeds `System.Int64.MaxValue`.</exception>
  /// <returns>A number that represents how many elements in the sequence satisfy the condition in the predicate function.</returns>
  public static long LongCount<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the maximum value in a sequence of `System.Decimal` values.</summary>
  /// <param name="source">A sequence of `System.Decimal` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static decimal Max(IEnumerable<decimal> source);

  /// <summary>Returns the maximum value in a sequence of `System.Double` values.</summary>
  /// <param name="source">A sequence of `System.Double` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static double Max(IEnumerable<double> source);

  /// <summary>Returns the maximum value in a sequence of `System.Int32` values.</summary>
  /// <param name="source">A sequence of `System.Int32` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static int Max(IEnumerable<int> source);

  /// <summary>Returns the maximum value in a sequence of `System.Int64` values.</summary>
  /// <param name="source">A sequence of `System.Int64` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static long Max(IEnumerable<long> source);

  /// <summary>Returns the maximum value in a sequence of nullable `System.Decimal` values.</summary>
  /// <param name="source">A sequence of nullable `System.Decimal` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A value of type `Nullable&lt;Decimal&gt;` in C# or `Nullable(Of Decimal)` in Visual Basic that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<decimal> Max(IEnumerable<Nullable<decimal>> source);

  /// <summary>Returns the maximum value in a sequence of nullable `System.Double` values.</summary>
  /// <param name="source">A sequence of nullable `System.Double` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A value of type `Nullable&lt;Double&gt;` in C# or `Nullable(Of Double)` in Visual Basic that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<double> Max(IEnumerable<Nullable<double>> source);

  /// <summary>Returns the maximum value in a sequence of nullable `System.Int32` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int32` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A value of type `Nullable&lt;Int32&gt;` in C# or `Nullable(Of Int32)` in Visual Basic that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<int> Max(IEnumerable<Nullable<int>> source);

  /// <summary>Returns the maximum value in a sequence of nullable `System.Int64` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int64` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A value of type `Nullable&lt;Int64&gt;` in C# or `Nullable(Of Int64)` in Visual Basic that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<long> Max(IEnumerable<Nullable<long>> source);

  /// <summary>Returns the maximum value in a sequence of nullable `System.Single` values.</summary>
  /// <param name="source">A sequence of nullable `System.Single` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A value of type `Nullable&lt;Single&gt;` in C# or `Nullable(Of Single)` in Visual Basic that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<float> Max(IEnumerable<Nullable<float>> source);

  /// <summary>Returns the maximum value in a sequence of `System.Single` values.</summary>
  /// <param name="source">A sequence of `System.Single` values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static float Max(IEnumerable<float> source);

  /// <summary>Returns the maximum value in a generic sequence according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <exception cref="T:System.InvalidOperationException">`TSource` is a primitive type and the source sequence is empty.</exception>
  /// <returns>The value with the maximum key in the sequence.</returns>
  public static TSource MaxBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Returns the maximum value in a generic sequence according to a specified key selector function and key comparer.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <exception cref="T:System.InvalidOperationException">`TSource` is a primitive type and the source sequence is empty.</exception>
  /// <returns>The value with the maximum key in the sequence.</returns>
  public static TSource MaxBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Returns the maximum value in a generic sequence.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No object in `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static TSource Max<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the maximum value in a generic sequence.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No object in `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static TSource Max<TSource>(IEnumerable<TSource> source, IComparer<TSource> comparer);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum `System.Decimal` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static decimal Max<TSource>(IEnumerable<TSource> source, Func<TSource,decimal> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum `System.Double` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static double Max<TSource>(IEnumerable<TSource> source, Func<TSource,double> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum `System.Int32` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static int Max<TSource>(IEnumerable<TSource> source, Func<TSource,int> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum `System.Int64` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static long Max<TSource>(IEnumerable<TSource> source, Func<TSource,long> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum nullable `System.Decimal` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value of type `Nullable&lt;Decimal&gt;` in C# or `Nullable(Of Decimal)` in Visual Basic that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<decimal> Max<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<decimal>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum nullable `System.Double` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value of type `Nullable&lt;Double&gt;` in C# or `Nullable(Of Double)` in Visual Basic that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<double> Max<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<double>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum nullable `System.Int32` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value of type `Nullable&lt;Int32&gt;` in C# or `Nullable(Of Int32)` in Visual Basic that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<int> Max<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<int>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum nullable `System.Int64` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<long> Max<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<long>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum nullable `System.Single` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value that corresponds to the maximum value in the sequence.</returns>
  public static Nullable<float> Max<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<float>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the maximum `System.Single` value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static float Max<TSource>(IEnumerable<TSource> source, Func<TSource,float> selector);

  /// <summary>Invokes a transform function on each element of a generic sequence and returns the maximum resulting value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static TResult Max<TSource,TResult>(IEnumerable<TSource> source, Func<TSource,TResult> selector);

  /// <summary>Returns the minimum value in a sequence of `System.Decimal` values.</summary>
  /// <param name="source">A sequence of `System.Decimal` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static decimal Min(IEnumerable<decimal> source);

  /// <summary>Returns the minimum value in a sequence of `System.Double` values.</summary>
  /// <param name="source">A sequence of `System.Double` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static double Min(IEnumerable<double> source);

  /// <summary>Returns the minimum value in a sequence of `System.Int32` values.</summary>
  /// <param name="source">A sequence of `System.Int32` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static int Min(IEnumerable<int> source);

  /// <summary>Returns the minimum value in a sequence of `System.Int64` values.</summary>
  /// <param name="source">A sequence of `System.Int64` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static long Min(IEnumerable<long> source);

  /// <summary>Returns the minimum value in a sequence of nullable `System.Decimal` values.</summary>
  /// <param name="source">A sequence of nullable `System.Decimal` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<decimal> Min(IEnumerable<Nullable<decimal>> source);

  /// <summary>Returns the minimum value in a sequence of nullable `System.Double` values.</summary>
  /// <param name="source">A sequence of nullable `System.Double` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<double> Min(IEnumerable<Nullable<double>> source);

  /// <summary>Returns the minimum value in a sequence of nullable `System.Int32` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int32` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<int> Min(IEnumerable<Nullable<int>> source);

  /// <summary>Returns the minimum value in a sequence of nullable `System.Int64` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int64` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<long> Min(IEnumerable<Nullable<long>> source);

  /// <summary>Returns the minimum value in a sequence of nullable `System.Single` values.</summary>
  /// <param name="source">A sequence of nullable `System.Single` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<float> Min(IEnumerable<Nullable<float>> source);

  /// <summary>Returns the minimum value in a sequence of `System.Single` values.</summary>
  /// <param name="source">A sequence of `System.Single` values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static float Min(IEnumerable<float> source);

  /// <summary>Returns the minimum value in a generic sequence according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <exception cref="T:System.InvalidOperationException">`TSource` is a primitive type and the source sequence is empty.</exception>
  /// <returns>The value with the minimum key in the sequence.</returns>
  public static TSource MinBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Returns the minimum value in a generic sequence according to a specified key selector function and key comparer.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <exception cref="T:System.InvalidOperationException">`TSource` is a primitive type and the source sequence is empty.</exception>
  /// <returns>The value with the minimum key in the sequence.</returns>
  public static TSource MinBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Returns the minimum value in a generic sequence.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No object in `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static TSource Min<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the minimum value in a generic sequence.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No object in `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static TSource Min<TSource>(IEnumerable<TSource> source, IComparer<TSource> comparer);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum `System.Decimal` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static decimal Min<TSource>(IEnumerable<TSource> source, Func<TSource,decimal> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum `System.Double` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static double Min<TSource>(IEnumerable<TSource> source, Func<TSource,double> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum `System.Int32` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static int Min<TSource>(IEnumerable<TSource> source, Func<TSource,int> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum `System.Int64` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static long Min<TSource>(IEnumerable<TSource> source, Func<TSource,long> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum nullable `System.Decimal` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<decimal> Min<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<decimal>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum nullable `System.Double` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<double> Min<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<double>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum nullable `System.Int32` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<int> Min<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<int>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum nullable `System.Int64` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<long> Min<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<long>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum nullable `System.Single` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The value that corresponds to the minimum value in the sequence.</returns>
  public static Nullable<float> Min<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<float>> selector);

  /// <summary>Invokes a transform function on each element of a sequence and returns the minimum `System.Single` value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static float Min<TSource>(IEnumerable<TSource> source, Func<TSource,float> selector);

  /// <summary>Invokes a transform function on each element of a generic sequence and returns the minimum resulting value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static TResult Min<TSource,TResult>(IEnumerable<TSource> source, Func<TSource,TResult> selector);

  /// <summary>Filters the elements of an `System.Collections.IEnumerable` based on a specified type.</summary>
  /// <param name="source">The `System.Collections.IEnumerable` whose elements to filter.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains elements from the input sequence of type `TResult`.</returns>
  public static IEnumerable<TResult> OfType<TResult>(IEnumerable source);

  /// <summary>Sorts the elements of a sequence in descending order according to a key.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted in descending order according to a key.</returns>
  public static IOrderedEnumerable<TSource> OrderByDescending<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Sorts the elements of a sequence in descending order by using a specified comparer.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted in descending order according to a key.</returns>
  public static IOrderedEnumerable<TSource> OrderByDescending<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Sorts the elements of a sequence in ascending order according to a key.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted according to a key.</returns>
  public static IOrderedEnumerable<TSource> OrderBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Sorts the elements of a sequence in ascending order by using a specified comparer.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted according to a key.</returns>
  public static IOrderedEnumerable<TSource> OrderBy<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Sorts the elements of a sequence in descending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted.</returns>
  public static IOrderedEnumerable<T> OrderDescending<T>(IEnumerable<T> source);

  /// <summary>Sorts the elements of a sequence in descending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted.</returns>
  public static IOrderedEnumerable<T> OrderDescending<T>(IEnumerable<T> source, IComparer<T> comparer);

  /// <summary>Sorts the elements of a sequence in ascending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted.</returns>
  public static IOrderedEnumerable<T> Order<T>(IEnumerable<T> source);

  /// <summary>Sorts the elements of a sequence in ascending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted.</returns>
  public static IOrderedEnumerable<T> Order<T>(IEnumerable<T> source, IComparer<T> comparer);

  /// <summary>Adds a value to the beginning of the sequence.</summary>
  /// <param name="source">A sequence of values.</param>
  /// <param name="element">The value to prepend to `source`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A new sequence that begins with `element`.</returns>
  public static IEnumerable<TSource> Prepend<TSource>(IEnumerable<TSource> source, TSource element);

  /// <summary>Generates a sequence of integral numbers within a specified range.</summary>
  /// <param name="start">The value of the first integer in the sequence.</param>
  /// <param name="count">The number of sequential integers to generate.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than 0. -or- `start` + `count` -1 is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>An `IEnumerable&lt;Int32&gt;` in C# or `IEnumerable(Of Int32)` in Visual Basic that contains a range of sequential integral numbers.</returns>
  public static IEnumerable<int> Range(int start, int count);

  /// <summary>Generates a sequence that contains one repeated value.</summary>
  /// <param name="element">The value to be repeated.</param>
  /// <param name="count">The number of times to repeat the value in the generated sequence.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than 0.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains a repeated value.</returns>
  public static IEnumerable<TResult> Repeat<TResult>(TResult element, int count);

  /// <summary>Inverts the order of the elements in a sequence.</summary>
  /// <param name="source">A sequence of values to reverse.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A sequence whose elements correspond to those of the input sequence in reverse order.</returns>
  public static IEnumerable<TSource> Reverse<TSource>(IEnumerable<TSource> source);

  /// <summary>Call `Enumerable.Reverse(source)` to obtain a `IEnumerable&lt;TSource&gt;` value.</summary>
  public static IEnumerable<TSource> Reverse<TSource>(TSource[] source);

  /// <summary>Correlates the elements of two sequences based on matching keys. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing a right outer join on two sequences.</returns>
  public static IEnumerable<TResult> RightJoin<TOuter,TInner,TKey,TResult>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector);

  /// <summary>Correlates the elements of two sequences based on matching keys. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing a right outer join on two sequences.</returns>
  public static IEnumerable<TResult> RightJoin<TOuter,TInner,TKey,TResult>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Call `Enumerable.RightJoin(outer, inner, outerKeySelector, innerKeySelector, comparer)` to obtain a `IEnumerable&lt;ValueTuple&lt;TOuter,TInner&gt;&gt;` value.</summary>
  public static IEnumerable<ValueTuple<TOuter,TInner>> RightJoin<TOuter,TInner,TKey>(IEnumerable<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable` and flattens the resulting sequences into one sequence.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` whose elements are the result of invoking the one-to-many transform function on each element of the input sequence.</returns>
  public static IEnumerable<TResult> SelectMany<TSource,TResult>(IEnumerable<TSource> source, Func<TSource,IEnumerable<TResult>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, and flattens the resulting sequences into one sequence. The index of each source element is used in the projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each source element; the second parameter of the function represents the index of the source element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` whose elements are the result of invoking the one-to-many transform function on each element of an input sequence.</returns>
  public static IEnumerable<TResult> SelectMany<TSource,TResult>(IEnumerable<TSource> source, Func<TSource,int,IEnumerable<TResult>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, flattens the resulting sequences into one sequence, and invokes a result selector function on each element therein.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `collectionSelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of `source` and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  public static IEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(IEnumerable<TSource> source, Func<TSource,IEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,TResult> resultSelector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, flattens the resulting sequences into one sequence, and invokes a result selector function on each element therein. The index of each source element is used in the intermediate projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each source element; the second parameter of the function represents the index of the source element.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `collectionSelector` or `resultSelector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of `source` and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  public static IEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(IEnumerable<TSource> source, Func<TSource,int,IEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,TResult> resultSelector);

  /// <summary>Projects each element of a sequence into a new form by incorporating the element's index.</summary>
  /// <param name="source">A sequence of values to invoke a transform function on.</param>
  /// <param name="selector">A transform function to apply to each source element; the second parameter of the function represents the index of the source element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` whose elements are the result of invoking the transform function on each element of `source`.</returns>
  public static IEnumerable<TResult> Select<TSource,TResult>(IEnumerable<TSource> source, Func<TSource,int,TResult> selector);

  /// <summary>Projects each element of a sequence into a new form.</summary>
  /// <param name="source">A sequence of values to invoke a transform function on.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` whose elements are the result of invoking the transform function on each element of `source`.</returns>
  public static IEnumerable<TResult> Select<TSource,TResult>(IEnumerable<TSource> source, Func<TSource,TResult> selector);

  /// <summary>Generates a sequence that begins with `start` and yields additional values each incremented by `step` until `endInclusive` is reached.</summary>
  /// <param name="start">The starting value. This value will always be included in the resulting sequence.</param>
  /// <param name="endInclusive">The ending bound beyond which values will not be included in the sequence.</param>
  /// <param name="step">The amount by which the next value in the sequence should be incremented from the previous value.</param>
  /// <exception cref="T:System.ArgumentNullException">`start` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`endInclusive` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`step` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is NaN.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`endInclusive` is NaN.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`step` is NaN.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`step` is greater than zero but `endInclusive` is less than `start`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`step` is less than zero but `endInclusive` is greater than `start`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`step` is zero and `endInclusive` does not equal `start`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the sequence.</returns>
  public static IEnumerable<T> Sequence<T>(T start, T endInclusive, T step);

  /// <summary>Determines whether two sequences are equal by comparing the elements by using the default equality comparer for their type.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` to compare to `second`.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` to compare to the first sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>`true` if the two source sequences are of equal length and their corresponding elements are equal according to the default equality comparer for their type; otherwise, `false`.</returns>
  public static bool SequenceEqual<TSource>(IEnumerable<TSource> first, IEnumerable<TSource> second);

  /// <summary>Determines whether two sequences are equal by comparing their elements by using a specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` to compare to `second`.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` to compare to the first sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to compare elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>`true` if the two source sequences are of equal length and their corresponding elements compare equal according to `comparer`; otherwise, `false`.</returns>
  public static bool SequenceEqual<TSource>(IEnumerable<TSource> first, IEnumerable<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Shuffles the order of the elements of a sequence.</summary>
  /// <param name="source">A sequence of values to shuffle.</param>
  /// <returns>A sequence whose elements correspond to those of the input sequence in randomized order.</returns>
  public static IEnumerable<TSource> Shuffle<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the only element of a sequence, or a default value if the sequence is empty; this method throws an exception if there is more than one element in the sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return the single element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The input sequence contains more than one element.</exception>
  /// <returns>The single element of the input sequence, or `default`(`TSource`) if the sequence contains no elements.</returns>
  public static TSource SingleOrDefault<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the only element of a sequence, or a specified default value if the sequence is empty; this method throws an exception if there is more than one element in the sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return the single element of.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The input sequence contains more than one element.</exception>
  /// <returns>The single element of the input sequence, or `defaultValue` if the sequence contains no elements.</returns>
  public static TSource SingleOrDefault<TSource>(IEnumerable<TSource> source, TSource defaultValue);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition or a default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return a single element from.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">More than one element satisfies the condition in `predicate`.</exception>
  /// <returns>The single element of the input sequence that satisfies the condition, or `default`(`TSource`) if no such element is found.</returns>
  public static TSource SingleOrDefault<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition, or a specified default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return a single element from.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">More than one element satisfies the condition in `predicate`.</exception>
  /// <returns>The single element of the input sequence that satisfies the condition, or `defaultValue` if no such element is found.</returns>
  public static TSource SingleOrDefault<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate, TSource defaultValue);

  /// <summary>Returns the only element of a sequence, and throws an exception if there is not exactly one element in the sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return the single element of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The input sequence contains more than one element. -or- The input sequence is empty.</exception>
  /// <returns>The single element of the input sequence.</returns>
  public static TSource Single<TSource>(IEnumerable<TSource> source);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition, and throws an exception if more than one such element exists.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return a single element from.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No element satisfies the condition in `predicate`. -or- More than one element satisfies the condition in `predicate`. -or- The source sequence is empty.</exception>
  /// <returns>The single element of the input sequence that satisfies a condition.</returns>
  public static TSource Single<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns a new enumerable collection that contains the elements from `source` with the last `count` elements of the source collection omitted.</summary>
  /// <param name="source">An enumerable collection instance.</param>
  /// <param name="count">The number of elements to omit from the end of the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A new enumerable collection that contains the elements from `source` minus `count` elements from the end of the collection.</returns>
  public static IEnumerable<TSource> SkipLast<TSource>(IEnumerable<TSource> source, int count);

  /// <summary>Bypasses elements in a sequence as long as a specified condition is true and then returns the remaining elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements from the input sequence starting at the first element in the linear series that does not pass the test specified by `predicate`.</returns>
  public static IEnumerable<TSource> SkipWhile<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Bypasses elements in a sequence as long as a specified condition is true and then returns the remaining elements. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return elements from.</param>
  /// <param name="predicate">A function to test each source element for a condition; the second parameter of the function represents the index of the source element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements from the input sequence starting at the first element in the linear series that does not pass the test specified by `predicate`.</returns>
  public static IEnumerable<TSource> SkipWhile<TSource>(IEnumerable<TSource> source, Func<TSource,int,bool> predicate);

  /// <summary>Bypasses a specified number of elements in a sequence and then returns the remaining elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to return elements from.</param>
  /// <param name="count">The number of elements to skip before returning the remaining elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements that occur after the specified index in the input sequence.</returns>
  public static IEnumerable<TSource> Skip<TSource>(IEnumerable<TSource> source, int count);

  /// <summary>Computes the sum of a sequence of `System.Decimal` values.</summary>
  /// <param name="source">A sequence of `System.Decimal` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static decimal Sum(IEnumerable<decimal> source);

  /// <summary>Computes the sum of a sequence of `System.Double` values.</summary>
  /// <param name="source">A sequence of `System.Double` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Double.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static double Sum(IEnumerable<double> source);

  /// <summary>Computes the sum of a sequence of `System.Int32` values.</summary>
  /// <param name="source">A sequence of `System.Int32` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static int Sum(IEnumerable<int> source);

  /// <summary>Computes the sum of a sequence of `System.Int64` values.</summary>
  /// <param name="source">A sequence of `System.Int64` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static long Sum(IEnumerable<long> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Decimal` values.</summary>
  /// <param name="source">A sequence of nullable `System.Decimal` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<decimal> Sum(IEnumerable<Nullable<decimal>> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Double` values.</summary>
  /// <param name="source">A sequence of nullable `System.Double` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Double.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<double> Sum(IEnumerable<Nullable<double>> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Int32` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int32` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<int> Sum(IEnumerable<Nullable<int>> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Int64` values.</summary>
  /// <param name="source">A sequence of nullable `System.Int64` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<long> Sum(IEnumerable<Nullable<long>> source);

  /// <summary>Computes the sum of a sequence of nullable `System.Single` values.</summary>
  /// <param name="source">A sequence of nullable `System.Single` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static Nullable<float> Sum(IEnumerable<Nullable<float>> source);

  /// <summary>Computes the sum of a sequence of `System.Single` values.</summary>
  /// <param name="source">A sequence of `System.Single` values to calculate the sum of.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>The sum of the values in the sequence.</returns>
  public static float Sum(IEnumerable<float> source);

  /// <summary>Computes the sum of the sequence of `System.Decimal` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static decimal Sum<TSource>(IEnumerable<TSource> source, Func<TSource,decimal> selector);

  /// <summary>Computes the sum of the sequence of `System.Double` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Double.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static double Sum<TSource>(IEnumerable<TSource> source, Func<TSource,double> selector);

  /// <summary>Computes the sum of the sequence of `System.Int32` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static int Sum<TSource>(IEnumerable<TSource> source, Func<TSource,int> selector);

  /// <summary>Computes the sum of the sequence of `System.Int64` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static long Sum<TSource>(IEnumerable<TSource> source, Func<TSource,long> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Decimal` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Decimal.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<decimal> Sum<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<decimal>> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Double` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Double.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<double> Sum<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<double>> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Int32` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<int> Sum<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<int>> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Int64` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<long> Sum<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<long>> selector);

  /// <summary>Computes the sum of the sequence of nullable `System.Single` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static Nullable<float> Sum<TSource>(IEnumerable<TSource> source, Func<TSource,Nullable<float>> selector);

  /// <summary>Computes the sum of the sequence of `System.Single` values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate a sum.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is `null`.</exception>
  /// <returns>The sum of the projected values.</returns>
  public static float Sum<TSource>(IEnumerable<TSource> source, Func<TSource,float> selector);

  /// <summary>Returns a new enumerable collection that contains the last `count` elements from `source`.</summary>
  /// <param name="source">An enumerable collection instance.</param>
  /// <param name="count">The number of elements to take from the end of the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A new enumerable collection that contains the last `count` elements from `source`.</returns>
  public static IEnumerable<TSource> TakeLast<TSource>(IEnumerable<TSource> source, int count);

  /// <summary>Returns elements from a sequence as long as a specified condition is true.</summary>
  /// <param name="source">A sequence to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements from the input sequence that occur before the element at which the test no longer passes.</returns>
  public static IEnumerable<TSource> TakeWhile<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns elements from a sequence as long as a specified condition is true. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="predicate">A function to test each source element for a condition; the second parameter of the function represents the index of the source element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains elements from the input sequence that occur before the element at which the test no longer passes.</returns>
  public static IEnumerable<TSource> TakeWhile<TSource>(IEnumerable<TSource> source, Func<TSource,int,bool> predicate);

  /// <summary>Returns a specified number of contiguous elements from the start of a sequence.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="count">The number of elements to return.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the specified number of elements from the start of the input sequence.</returns>
  public static IEnumerable<TSource> Take<TSource>(IEnumerable<TSource> source, int count);

  /// <summary>Returns a specified range of contiguous elements from a sequence.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="range">The range of elements to return, which has start and end indexes either from the beginning or the end of the sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the specified range of elements from the `source` sequence.</returns>
  public static IEnumerable<TSource> Take<TSource>(IEnumerable<TSource> source, Range range);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in descending order, according to a key.</summary>
  /// <param name="source">An `System.Linq.IOrderedEnumerable` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted in descending order according to a key.</returns>
  public static IOrderedEnumerable<TSource> ThenByDescending<TSource,TKey>(IOrderedEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in descending order by using a specified comparer.</summary>
  /// <param name="source">An `System.Linq.IOrderedEnumerable` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted in descending order according to a key.</returns>
  public static IOrderedEnumerable<TSource> ThenByDescending<TSource,TKey>(IOrderedEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in ascending order according to a key.</summary>
  /// <param name="source">An `System.Linq.IOrderedEnumerable` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted according to a key.</returns>
  public static IOrderedEnumerable<TSource> ThenBy<TSource,TKey>(IOrderedEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in ascending order by using a specified comparer.</summary>
  /// <param name="source">An `System.Linq.IOrderedEnumerable` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>An `System.Linq.IOrderedEnumerable` whose elements are sorted according to a key.</returns>
  public static IOrderedEnumerable<TSource> ThenBy<TSource,TKey>(IOrderedEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Creates an array from a `System.Collections.Generic.IEnumerable`.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create an array from.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>An array that contains the elements from the input sequence.</returns>
  public static TSource[] ToArray<TSource>(IEnumerable<TSource> source);

  /// <summary>Creates a dictionary from an enumeration according to the default comparer for the key type.</summary>
  /// <param name="source">The enumeration to create a dictionary from.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a `null` reference.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys.</exception>
  /// <returns>A dictionary that contains keys and values from `source` and uses the default comparer for the key type.</returns>
  public static Dictionary<TKey,TValue> ToDictionary<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> source);

  /// <summary>Creates a dictionary from an enumeration according to specified key comparer.</summary>
  /// <param name="source">The enumeration to create a dictionary from.</param>
  /// <param name="comparer">An equality comparer to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a `null` reference.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys.</exception>
  /// <returns>A dictionary that contains keys and values from `source`.</returns>
  public static Dictionary<TKey,TValue> ToDictionary<TKey,TValue>(IEnumerable<KeyValuePair<TKey,TValue>> source, IEqualityComparer<TKey> comparer);

  /// <summary>Creates a dictionary from an enumeration according to the default comparer for the key type.</summary>
  /// <param name="source">The enumeration to create a dictionary from.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a `null` reference.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys.</exception>
  /// <returns>A dictionary that contains keys and values from `source` and uses default comparer for the key type.</returns>
  public static Dictionary<TKey,TValue> ToDictionary<TKey,TValue>(IEnumerable<ValueTuple<TKey,TValue>> source);

  /// <summary>Creates a dictionary from an enumeration according to specified key equality comparer.</summary>
  /// <param name="source">The enumeration to create a dictionary from.</param>
  /// <param name="comparer">An equality comparer to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a `null` reference.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys.</exception>
  /// <returns>A dictionary that contains keys and values from `source`.</returns>
  public static Dictionary<TKey,TValue> ToDictionary<TKey,TValue>(IEnumerable<ValueTuple<TKey,TValue>> source, IEqualityComparer<TKey> comparer);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IEnumerable` according to a specified key selector function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`. -or- `keySelector` produces a key that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keySelector` produces duplicate keys for two elements.</exception>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains keys and values. The values within each group are in the same order as in `source`.</returns>
  public static Dictionary<TKey,TSource> ToDictionary<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IEnumerable` according to a specified key selector function and key comparer.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`. -or- `keySelector` produces a key that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keySelector` produces duplicate keys for two elements.</exception>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains keys and values. The values within each group are in the same order as in `source`.</returns>
  public static Dictionary<TKey,TSource> ToDictionary<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IEnumerable` according to specified key selector and element selector functions.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is `null`. -or- `keySelector` produces a key that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keySelector` produces duplicate keys for two elements.</exception>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains values of type `TElement` selected from the input sequence.</returns>
  public static Dictionary<TKey,TElement> ToDictionary<TSource,TKey,TElement>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IEnumerable` according to a specified key selector function, a comparer, and an element selector function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is `null`. -or- `keySelector` produces a key that is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keySelector` produces duplicate keys for two elements.</exception>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains values of type `TElement` selected from the input sequence.</returns>
  public static Dictionary<TKey,TElement> ToDictionary<TSource,TKey,TElement>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Creates a `System.Collections.Generic.HashSet` from an `System.Collections.Generic.IEnumerable`.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create a `System.Collections.Generic.HashSet` from.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A `System.Collections.Generic.HashSet` that contains values of type `TSource` selected from the input sequence.</returns>
  public static HashSet<TSource> ToHashSet<TSource>(IEnumerable<TSource> source);

  /// <summary>Creates a `System.Collections.Generic.HashSet` from an `System.Collections.Generic.IEnumerable` using the `comparer` to compare keys.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create a `System.Collections.Generic.HashSet` from.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A `System.Collections.Generic.HashSet` that contains values of type `TSource` selected from the input sequence.</returns>
  public static HashSet<TSource> ToHashSet<TSource>(IEnumerable<TSource> source, IEqualityComparer<TSource> comparer);

  /// <summary>Creates a `System.Collections.Generic.List` from an `System.Collections.Generic.IEnumerable`.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to create a `System.Collections.Generic.List` from.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A `System.Collections.Generic.List` that contains elements from the input sequence.</returns>
  public static List<TSource> ToList<TSource>(IEnumerable<TSource> source);

  /// <summary>Creates a `System.Linq.Lookup` from an `System.Collections.Generic.IEnumerable` according to a specified key selector function.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to create a `System.Linq.Lookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>A `System.Linq.Lookup` that contains keys and values. The values within each group are in the same order as in `source`.</returns>
  public static ILookup<TKey,TSource> ToLookup<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Creates a `System.Linq.Lookup` from an `System.Collections.Generic.IEnumerable` according to a specified key selector function and key comparer.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to create a `System.Linq.Lookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is `null`.</exception>
  /// <returns>A `System.Linq.Lookup` that contains keys and values. The values within each group are in the same order as in `source`.</returns>
  public static ILookup<TKey,TSource> ToLookup<TSource,TKey>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Creates a `System.Linq.Lookup` from an `System.Collections.Generic.IEnumerable` according to specified key selector and element selector functions.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to create a `System.Linq.Lookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is `null`.</exception>
  /// <returns>A `System.Linq.Lookup` that contains values of type `TElement` selected from the input sequence.</returns>
  public static ILookup<TKey,TElement> ToLookup<TSource,TKey,TElement>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector);

  /// <summary>Creates a `System.Linq.Lookup` from an `System.Collections.Generic.IEnumerable` according to a specified key selector function, a comparer and an element selector function.</summary>
  /// <param name="source">The `System.Collections.Generic.IEnumerable` to create a `System.Linq.Lookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is `null`.</exception>
  /// <returns>A `System.Linq.Lookup` that contains values of type `TElement` selected from the input sequence.</returns>
  public static ILookup<TKey,TElement> ToLookup<TSource,TKey,TElement>(IEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Attempts to determine the number of elements in a sequence without forcing an enumeration.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <param name="count">When this method returns, contains the number of elements in `source`, or 0 if the count couldn't be determined without enumeration.</param>
  /// <returns>`true` if the count of `source` can be determined without enumeration; otherwise, `false`.</returns>
  public static bool TryGetNonEnumeratedCount<TSource>(IEnumerable<TSource> source, out int count);

  /// <summary>Produces the set union of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose distinct elements form the first set for the union.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose distinct elements form the second set for the union.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements from both input sequences, excluding duplicates.</returns>
  public static IEnumerable<TSource> UnionBy<TSource,TKey>(IEnumerable<TSource> first, IEnumerable<TSource> second, Func<TSource,TKey> keySelector);

  /// <summary>Produces the set union of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose distinct elements form the first set for the union.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose distinct elements form the second set for the union.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements from both input sequences, excluding duplicates.</returns>
  public static IEnumerable<TSource> UnionBy<TSource,TKey>(IEnumerable<TSource> first, IEnumerable<TSource> second, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Produces the set union of two sequences by using the default equality comparer.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose distinct elements form the first set for the union.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose distinct elements form the second set for the union.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements from both input sequences, excluding duplicates.</returns>
  public static IEnumerable<TSource> Union<TSource>(IEnumerable<TSource> first, IEnumerable<TSource> second);

  /// <summary>Produces the set union of two sequences by using a specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="first">An `System.Collections.Generic.IEnumerable` whose distinct elements form the first set for the union.</param>
  /// <param name="second">An `System.Collections.Generic.IEnumerable` whose distinct elements form the second set for the union.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains the elements from both input sequences, excluding duplicates.</returns>
  public static IEnumerable<TSource> Union<TSource>(IEnumerable<TSource> first, IEnumerable<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Filters a sequence of values based on a predicate.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to filter.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains elements from the input sequence that satisfy the condition.</returns>
  public static IEnumerable<TSource> Where<TSource>(IEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Filters a sequence of values based on a predicate. Each element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to filter.</param>
  /// <param name="predicate">A function to test each source element for a condition; the second parameter of the function represents the index of the source element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains elements from the input sequence that satisfy the condition.</returns>
  public static IEnumerable<TSource> Where<TSource>(IEnumerable<TSource> source, Func<TSource,int,bool> predicate);

  /// <summary>Produces a sequence of tuples with elements from the two specified sequences.</summary>
  /// <param name="first">The first sequence to merge.</param>
  /// <param name="second">The second sequence to merge.</param>
  /// <returns>A sequence of tuples with elements taken from the first and second sequences, in that order.</returns>
  public static IEnumerable<ValueTuple<TFirst,TSecond>> Zip<TFirst,TSecond>(IEnumerable<TFirst> first, IEnumerable<TSecond> second);

  /// <summary>Produces a sequence of tuples with elements from the three specified sequences.</summary>
  /// <param name="first">The first sequence to merge.</param>
  /// <param name="second">The second sequence to merge.</param>
  /// <param name="third">The third sequence to merge.</param>
  /// <returns>A sequence of tuples with elements taken from the first, second, and third sequences, in that order.</returns>
  public static IEnumerable<ValueTuple<TFirst,TSecond,TThird>> Zip<TFirst,TSecond,TThird>(IEnumerable<TFirst> first, IEnumerable<TSecond> second, IEnumerable<TThird> third);

  /// <summary>Applies a specified function to the corresponding elements of two sequences, producing a sequence of the results.</summary>
  /// <param name="first">The first sequence to merge.</param>
  /// <param name="second">The second sequence to merge.</param>
  /// <param name="resultSelector">A function that specifies how to merge the elements from the two sequences.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that contains merged elements of two input sequences.</returns>
  public static IEnumerable<TResult> Zip<TFirst,TSecond,TResult>(IEnumerable<TFirst> first, IEnumerable<TSecond> second, Func<TFirst,TSecond,TResult> resultSelector);
}
