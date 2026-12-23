using System.Linq;

/// <summary>Provides a set of static methods for querying objects that implement `System.Collections.Generic.IAsyncEnumerable`.</summary>
public class AsyncEnumerable {

  /// <summary>Applies an accumulator function over a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The final accumulator value.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  public static ValueTask<TSource> AggregateAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,TSource,CancellationToken,ValueTask<TSource>> func, CancellationToken cancellationToken = default);

  /// <summary>Applies an accumulator function over a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The final accumulator value.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  public static ValueTask<TSource> AggregateAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,TSource,TSource> func, CancellationToken cancellationToken = default);

  /// <summary>Applies an accumulator function over a sequence. The specified seed value is used as the initial accumulator value.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The final accumulator value.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  public static ValueTask<TAccumulate> AggregateAsync<TSource,TAccumulate>(IAsyncEnumerable<TSource> source, TAccumulate seed, Func<TAccumulate,TSource,CancellationToken,ValueTask<TAccumulate>> func, CancellationToken cancellationToken = default);

  /// <summary>Applies an accumulator function over a sequence. The specified seed value is used as the initial accumulator value.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The final accumulator value.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  public static ValueTask<TAccumulate> AggregateAsync<TSource,TAccumulate>(IAsyncEnumerable<TSource> source, TAccumulate seed, Func<TAccumulate,TSource,TAccumulate> func, CancellationToken cancellationToken = default);

  /// <summary>Applies an accumulator function over a sequence. The specified seed value is used as the initial accumulator value, and the specified function is used to select the result value.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="resultSelector">A function to transform the final accumulator value into the result value.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The transformed final accumulator value.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static ValueTask<TResult> AggregateAsync<TSource,TAccumulate,TResult>(IAsyncEnumerable<TSource> source, TAccumulate seed, Func<TAccumulate,TSource,CancellationToken,ValueTask<TAccumulate>> func, Func<TAccumulate,CancellationToken,ValueTask<TResult>> resultSelector, CancellationToken cancellationToken = default);

  /// <summary>Applies an accumulator function over a sequence. The specified seed value is used as the initial accumulator value, and the specified function is used to select the result value.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="resultSelector">A function to transform the final accumulator value into the result value.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The transformed final accumulator value.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static ValueTask<TResult> AggregateAsync<TSource,TAccumulate,TResult>(IAsyncEnumerable<TSource> source, TAccumulate seed, Func<TAccumulate,TSource,TAccumulate> func, Func<TAccumulate,TResult> resultSelector, CancellationToken cancellationToken = default);

  /// <summary>Applies an accumulator function over a sequence, grouping results by key.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="seedSelector">A factory for the initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the aggregates corresponding to each key deriving from `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keyComparer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`seedSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  public static IAsyncEnumerable<KeyValuePair<TKey,TAccumulate>> AggregateBy<TSource,TKey,TAccumulate>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, Func<TKey,CancellationToken,ValueTask<TAccumulate>> seedSelector, Func<TAccumulate,TSource,CancellationToken,ValueTask<TAccumulate>> func, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Applies an accumulator function over a sequence, grouping results by key.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the aggregates corresponding to each key deriving from `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keyComparer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  public static IAsyncEnumerable<KeyValuePair<TKey,TAccumulate>> AggregateBy<TSource,TKey,TAccumulate>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, TAccumulate seed, Func<TAccumulate,TSource,CancellationToken,ValueTask<TAccumulate>> func, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Applies an accumulator function over a sequence, grouping results by key.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="seedSelector">A factory for the initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the aggregates corresponding to each key deriving from `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keyComparer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`seedSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  public static IAsyncEnumerable<KeyValuePair<TKey,TAccumulate>> AggregateBy<TSource,TKey,TAccumulate>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TKey,TAccumulate> seedSelector, Func<TAccumulate,TSource,TAccumulate> func, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Applies an accumulator function over a sequence, grouping results by key.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to aggregate over.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the aggregates corresponding to each key deriving from `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keyComparer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`func` is `null`.</exception>
  public static IAsyncEnumerable<KeyValuePair<TKey,TAccumulate>> AggregateBy<TSource,TKey,TAccumulate>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, TAccumulate seed, Func<TAccumulate,TSource,TAccumulate> func, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Determines whether all elements of a sequence satisfy a condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` that contains the elements to apply the predicate to.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`true` if every element of the source sequence passes the test in the specified predicate, or if the sequence is empty; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<bool> AllAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Determines whether all elements of a sequence satisfy a condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` that contains the elements to apply the predicate to.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`true` if every element of the source sequence passes the test in the specified predicate, or if the sequence is empty; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<bool> AllAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Determines whether any element of a sequence satisfies a condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` whose elements to apply the predicate to.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`true` if the source sequence is not empty and at least one of its elements passes the test in the specified predicate; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<bool> AnyAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Determines whether any element of a sequence satisfies a condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` whose elements to apply the predicate to.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`true` if the source sequence is not empty and at least one of its elements passes the test in the specified predicate; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<bool> AnyAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Determines whether a sequence contains any elements.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to check for emptiness.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`true` if the source sequence contains any elements; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<bool> AnyAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Appends a value to the end of the sequence.</summary>
  /// <param name="source">A sequence of values.</param>
  /// <param name="element">The value to append to source.</param>
  /// <returns>A new sequence that ends with element.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Append<TSource>(IAsyncEnumerable<TSource> source, TSource element);

  /// <summary>Computes the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<decimal> AverageAsync(IAsyncEnumerable<decimal> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<double> AverageAsync(IAsyncEnumerable<double> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Int64.MaxValue` (via the returned task).</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<double> AverageAsync(IAsyncEnumerable<int> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Int64.MaxValue` (via the returned task).</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<double> AverageAsync(IAsyncEnumerable<long> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the average of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values, or null if the source sequence is empty or contains only values that are null.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<Nullable<decimal>> AverageAsync(IAsyncEnumerable<Nullable<decimal>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the average of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values, or null if the source sequence is empty or contains only values that are null.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<Nullable<double>> AverageAsync(IAsyncEnumerable<Nullable<double>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the average of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values, or null if the source sequence is empty or contains only values that are null.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Int64.MaxValue` (via the returned task).</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<Nullable<double>> AverageAsync(IAsyncEnumerable<Nullable<int>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the average of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values, or null if the source sequence is empty or contains only values that are null.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum of the elements in the sequence is larger than `System.Int64.MaxValue` (via the returned task).</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<Nullable<double>> AverageAsync(IAsyncEnumerable<Nullable<long>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the average of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values, or null if the source sequence is empty or contains only values that are null.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<Nullable<float>> AverageAsync(IAsyncEnumerable<Nullable<float>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the average of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The average of the sequence of values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements (via the returned task).</exception>
  public static ValueTask<float> AverageAsync(IAsyncEnumerable<float> source, CancellationToken cancellationToken = default);

  /// <summary>Casts the elements of an `System.Collections.Generic.IAsyncEnumerable` to the specified type.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` that contains the elements to be cast to type `TResult`.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains each element of the source sequence cast to the `TResult` type.</returns>
  public static IAsyncEnumerable<TResult> Cast<TResult>(IAsyncEnumerable<object> source);

  /// <summary>Split the elements of a sequence into chunks of size at most `size`.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` whose elements to chunk.</param>
  /// <param name="size">Maximum size of each chunk.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements of the input sequence split into chunks of size `size`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is less than 1.</exception>
  public static IAsyncEnumerable<TSource[]> Chunk<TSource>(IAsyncEnumerable<TSource> source, int size);

  /// <summary>Concatenates two sequences.</summary>
  /// <param name="first">The first sequence to concatenate.</param>
  /// <param name="second">The sequence to concatenate to the first sequence.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the concatenated elements of the two input sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Concat<TSource>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TSource> second);

  /// <summary>Determines whether a sequence contains a specified element.</summary>
  /// <param name="source">A sequence in which to locate a value.</param>
  /// <param name="value">The value to locate in the sequence.</param>
  /// <param name="comparer">An equality comparer to compare values.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`true` if the source sequence contains an element that has the specified value; otherwise, `false`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<bool> ContainsAsync<TSource>(IAsyncEnumerable<TSource> source, TSource value, IEqualityComparer<TSource> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Returns the number of elements in a sequence satisfy a condition.</summary>
  /// <param name="source">A sequence that contains elements to be tested and counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The number of elements in the input sequence that satisfy the condition in the predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of elements that satisfy the condition is larger than `System.Int32.MaxValue` (via the returned task).</exception>
  public static ValueTask<int> CountAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the number of elements in a sequence satisfy a condition.</summary>
  /// <param name="source">A sequence that contains elements to be tested and counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The number of elements in the input sequence that satisfy the condition in the predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of elements that satisfy the condition is larger than `System.Int32.MaxValue` (via the returned task).</exception>
  public static ValueTask<int> CountAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the number of elements in a sequence.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The number of elements in the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The number of elements in source is larger than `System.Int32.MaxValue` (via the returned task).</exception>
  public static ValueTask<int> CountAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Returns the count of elements in the source sequence grouped by key.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the frequencies of each key occurrence in `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<KeyValuePair<TKey,int>> CountBy<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Returns the count of elements in the source sequence grouped by key.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="keyComparer">An `System.Collections.Generic.IEqualityComparer` to compare keys with.</param>
  /// <returns>An enumerable containing the frequencies of each key occurrence in `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<KeyValuePair<TKey,int>> CountBy<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> keyComparer = default);

  /// <summary>Returns the elements of the specified sequence or the type parameter's default if the sequence is empty.</summary>
  /// <param name="source">The sequence to return a default value for if it is empty.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` object that contains the default value for the TSource type if source is empty; otherwise, source.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> DefaultIfEmpty<TSource>(IAsyncEnumerable<TSource> source);

  /// <summary>Returns the elements of the specified sequence or the specified value if the sequence is empty.</summary>
  /// <param name="source">The sequence to return a default value for if it is empty.</param>
  /// <param name="defaultValue">The value to return if the sequence is empty.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` object that contains the default value for the TSource type if source is empty; otherwise, source.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> DefaultIfEmpty<TSource>(IAsyncEnumerable<TSource> source, TSource defaultValue);

  /// <summary>Returns distinct elements from a sequence according to a specified key selector function.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains distinct elements from the source sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<TSource> DistinctBy<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns distinct elements from a sequence according to a specified key selector function.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains distinct elements from the source sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<TSource> DistinctBy<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns distinct elements from a sequence.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains distinct elements from the source sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Distinct<TSource>(IAsyncEnumerable<TSource> source, IEqualityComparer<TSource> comparer = default);

  /// <summary>Returns the element at a specified index in a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="index">The index of the element to retrieve, which is either from the start or the end.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the bounds of the `source` sequence.</exception>
  /// <returns>The element at the specified position in the `source` sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the bounds of the source sequence (via the returned task).</exception>
  public static ValueTask<TSource> ElementAtAsync<TSource>(IAsyncEnumerable<TSource> source, Index index, CancellationToken cancellationToken = default);

  /// <summary>Returns the element at a specified index in a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="index">The index of the element to retrieve, which is either from the beginning or the end of the sequence.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The element at the specified position in the source sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the bounds of the source sequence (via the returned task).</exception>
  public static ValueTask<TSource> ElementAtAsync<TSource>(IAsyncEnumerable<TSource> source, int index, CancellationToken cancellationToken = default);

  /// <summary>Returns the element at a specified index in a sequence or a default value if the index is out of range.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="index">The index of the element to retrieve, which is either from the start or the end.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>`default` if `index` is outside the bounds of the `source` sequence; otherwise, the element at the specified position in the `source` sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<TSource> ElementAtOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Index index, CancellationToken cancellationToken = default);

  /// <summary>Returns the element at a specified index in a sequence, or a default value if the index is out of range.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="index">The index of the element to retrieve, which is either from the beginning or the end of the sequence.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The default value of `TSource` if `index` is outside the bounds of the source sequence; otherwise, the element at the specified position in the source sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<TSource> ElementAtOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, int index, CancellationToken cancellationToken = default);

  /// <summary>Returns an empty `System.Collections.Generic.IAsyncEnumerable` that has the specified type argument.</summary>
  /// <returns>An empty `System.Collections.Generic.IAsyncEnumerable` whose type argument is `TResult`.</returns>
  public static IAsyncEnumerable<TResult> Empty<TResult>();

  /// <summary>Produces the set difference of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` whose keys that are not also in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` whose keys that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <returns>A sequence that contains the set difference of the elements of two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<TSource> ExceptBy<TSource,TKey>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TKey> second, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Produces the set difference of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` whose keys that are not also in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` whose keys that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <returns>A sequence that contains the set difference of the elements of two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<TSource> ExceptBy<TSource,TKey>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TKey> second, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Produces the set difference of two sequences.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` whose elements that are not also in second will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` whose elements that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <returns>A sequence that contains the set difference of the elements of two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Except<TSource>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TSource> second, IEqualityComparer<TSource> comparer = default);

  /// <summary>Returns the first element in a sequence that satisfies a specified condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The first element in the sequence that passes the test in the specified predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty, or no element in the sequence satisfies the condition in predicate (via the returned task).</exception>
  public static ValueTask<TSource> FirstAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the first element in a sequence that satisfies a specified condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The first element in the sequence that passes the test in the specified predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty, or no element in the sequence satisfies the condition in predicate (via the returned task).</exception>
  public static ValueTask<TSource> FirstAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the first element of a sequence.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to return the first element of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The first element in the specified sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty (via the returned task).</exception>
  public static ValueTask<TSource> FirstAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Returns the first element of the sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The default value of `TSource` if source is empty or if no element passes the test specified by predicate; otherwise, the first element in source that passes the test specified by predicate.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<TSource> FirstOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the first element of the sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`defaultValue` if `source` is empty or if no element passes the test specified by `predicate`; otherwise, the first element in `source` that passes the test specified by `predicate`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<TSource> FirstOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, TSource defaultValue, CancellationToken cancellationToken = default);

  /// <summary>Returns the first element of the sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The default value of `TSource` if source is empty or if no element passes the test specified by predicate; otherwise, the first element in source that passes the test specified by predicate.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<TSource> FirstOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the first element of the sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`defaultValue` if `source` is empty or if no element passes the test specified by `predicate`; otherwise, the first element in `source` that passes the test specified by `predicate`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<TSource> FirstOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, TSource defaultValue, CancellationToken cancellationToken = default);

  /// <summary>Returns the first element of a sequence, or the default value of `TSource` if the sequence contains no elements.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to return the first element of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The default value of `TSource` if `source` is empty; otherwise, the first element in `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<TSource> FirstOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Returns the first element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to return the first element of.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`defaultValue` if `source` is empty; otherwise, the first element in `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<TSource> FirstOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, TSource defaultValue, CancellationToken cancellationToken = default);

  /// <summary>Correlates the elements of two async sequences based on matching keys, producing a tuple for matched and unmatched elements.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `(TOuter?, TInner?)` that are obtained by performing a full outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TOuter,TInner>> FullJoin<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two async sequences based on matching keys, producing a tuple for matched and unmatched elements.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `(TOuter?, TInner?)` that are obtained by performing a full outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TOuter,TInner>> FullJoin<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two async sequences based on matching keys, producing a result for matched and unmatched elements.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `TResult` that are obtained by performing a full outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> FullJoin<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, Func<TOuter,TInner,CancellationToken,ValueTask<TResult>> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two async sequences based on matching keys, producing a result for matched and unmatched elements.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `TResult` that are obtained by performing a full outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> FullJoin<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a specified key selector function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` of elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` where each `System.Linq.IGrouping` contains a sequence of objects and a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<IGrouping<TKey,TSource>> GroupBy<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a specified key selector function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` of elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` where each `System.Linq.IGrouping` contains a sequence of objects and a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<IGrouping<TKey,TSource>> GroupBy<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a key selector function. The keys are compared by using a comparer and each group's elements are projected by using a specified function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` of elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` where each `System.Linq.IGrouping` contains a sequence of objects of type `TElement` and a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`elementSelector` is `null`.</exception>
  public static IAsyncEnumerable<IGrouping<TKey,TElement>> GroupBy<TSource,TKey,TElement>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, Func<TSource,CancellationToken,ValueTask<TElement>> elementSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` of elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>A collection of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> GroupBy<TSource,TKey,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, Func<TKey,IEnumerable<TSource>,CancellationToken,ValueTask<TResult>> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a key selector function. The keys are compared by using a comparer and each group's elements are projected by using a specified function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` of elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` where each `System.Linq.IGrouping` contains a sequence of objects of type `TElement` and a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`elementSelector` is `null`.</exception>
  public static IAsyncEnumerable<IGrouping<TKey,TElement>> GroupBy<TSource,TKey,TElement>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` of elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>A collection of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> GroupBy<TSource,TKey,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TKey,IEnumerable<TSource>,TResult> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. Key values are compared by using a specified comparer, and the elements of each group are projected by using a specified function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` of elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>A collection of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`elementSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> GroupBy<TSource,TKey,TElement,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, Func<TSource,CancellationToken,ValueTask<TElement>> elementSelector, Func<TKey,IEnumerable<TElement>,CancellationToken,ValueTask<TResult>> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. Key values are compared by using a specified comparer, and the elements of each group are projected by using a specified function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` of elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>A collection of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`elementSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> GroupBy<TSource,TKey,TElement,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, Func<TKey,IEnumerable<TElement>,TResult> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on key equality and groups the results. If `comparer` is `null` or omitted, the default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys, or `null` to use `System.Collections.Generic.EqualityComparer.Default`.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains elements of type `System.Linq.IGrouping` where each grouping contains the outer element as the key and the matching inner elements.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<IGrouping<TOuter,TInner>> GroupJoin<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on key equality and groups the results. If `comparer` is `null` or omitted, the default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys, or `null` to use `System.Collections.Generic.EqualityComparer.Default`.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains elements of type `System.Linq.IGrouping` where each grouping contains the outer element as the key and the matching inner elements.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<IGrouping<TOuter,TInner>> GroupJoin<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on key equality and groups the results.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains elements of type `TResult` that are obtained by performing a grouped join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, Func<TOuter,IEnumerable<TInner>,CancellationToken,ValueTask<TResult>> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on key equality and groups the results.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains elements of type `TResult` that are obtained by performing a grouped join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,IEnumerable<TInner>,TResult> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns an enumerable that incorporates the element's index into a tuple.</summary>
  /// <param name="source">The source enumerable providing the elements.</param>
  /// <returns>An enumerable that incorporates each element index into a tuple.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<int,TSource>> Index<TSource>(IAsyncEnumerable<TSource> source);

  /// <summary>Produces the set intersection of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements that also appear in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<TSource> IntersectBy<TSource,TKey>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TKey> second, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Produces the set intersection of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements that also appear in `second` will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IAsyncEnumerable<TSource> IntersectBy<TSource,TKey>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TKey> second, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Produces the set intersection of two sequences.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements that also appear in second will be returned.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Intersect<TSource>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TSource> second, IEqualityComparer<TSource> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `TResult` that are obtained by performing an inner join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> Join<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, Func<TOuter,TInner,CancellationToken,ValueTask<TResult>> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `TResult` that are obtained by performing an inner join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> Join<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `(TOuter Outer, TInner Inner)` that are obtained by performing an inner join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TOuter,TInner>> Join<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `(TOuter Outer, TInner Inner)` that are obtained by performing an inner join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TOuter,TInner>> Join<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns the last element of a sequence that satisfies a specified condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The last element in the sequence that passes the test in the specified predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty, or no element in the sequence satisfies the condition in predicate (via the returned task).</exception>
  public static ValueTask<TSource> LastAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the last element of a sequence that satisfies a specified condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The last element in the sequence that passes the test in the specified predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty, or no element in the sequence satisfies the condition in predicate (via the returned task).</exception>
  public static ValueTask<TSource> LastAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the last element of a sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return the last element of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The value at the last position in the source sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The source sequence is empty (via the returned task).</exception>
  public static ValueTask<TSource> LastAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Returns the last element of a sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The default value of `TSource` if the sequence is empty or if no elements pass the test in the predicate function; otherwise, the last element that passes the test in the predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<TSource> LastOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the last element of a sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`defaultValue` if the sequence is empty or if no elements pass the test in the predicate function; otherwise, the last element that passes the test in the predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<TSource> LastOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, TSource defaultValue, CancellationToken cancellationToken = default);

  /// <summary>Returns the last element of a sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The default value of `TSource` if the sequence is empty or if no elements pass the test in the predicate function; otherwise, the last element that passes the test in the predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<TSource> LastOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the last element of a sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`defaultValue` if the sequence is empty or if no elements pass the test in the predicate function; otherwise, the last element that passes the test in the predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static ValueTask<TSource> LastOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, TSource defaultValue, CancellationToken cancellationToken = default);

  /// <summary>Returns the last element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return an element from.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The default value of `TSource` if the source sequence is empty; otherwise, the last element in the `System.Collections.Generic.IAsyncEnumerable`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<TSource> LastOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Returns the last element of a sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return the last element of.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`defaultValue` if the source sequence is empty; otherwise, the last element in the `System.Collections.Generic.IAsyncEnumerable`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<TSource> LastOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, TSource defaultValue, CancellationToken cancellationToken = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` that has elements of type `TResult` that are obtained by performing a left outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> LeftJoin<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, Func<TOuter,TInner,CancellationToken,ValueTask<TResult>> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `TResult` that are obtained by performing a left outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> LeftJoin<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `(TOuter Outer, TInner? Inner)` that are obtained by performing a left outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TOuter,TInner>> LeftJoin<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `(TOuter Outer, TInner? Inner)` that are obtained by performing a left outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TOuter,TInner>> LeftJoin<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Returns the number of elements in a sequence satisfy a condition.</summary>
  /// <param name="source">A sequence that contains elements to be tested and counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The number of elements in the input sequence that satisfy the condition in the predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<long> LongCountAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the number of elements in a sequence satisfy a condition.</summary>
  /// <param name="source">A sequence that contains elements to be tested and counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The number of elements in the input sequence that satisfy the condition in the predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<long> LongCountAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the number of elements in a sequence satisfy a condition.</summary>
  /// <param name="source">A sequence that contains elements to be tested and counted.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The number of elements in the input sequence that satisfy the condition in the predicate function.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<long> LongCountAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Returns the maximum value in a generic sequence.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare values.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The maximum value in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No object in `source` implements the `System.IComparable` or `System.IComparable` interface (via the returned task).</exception>
  public static ValueTask<TSource> MaxAsync<TSource>(IAsyncEnumerable<TSource> source, IComparer<TSource> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Returns the maximum value in a generic sequence according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The value with the maximum key in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  public static ValueTask<TSource> MaxByAsync<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Returns the maximum value in a generic sequence according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The value with the maximum key in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  public static ValueTask<TSource> MaxByAsync<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Returns the minimum value in a generic sequence.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare values.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The minimum value in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No object in `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  public static ValueTask<TSource> MinAsync<TSource>(IAsyncEnumerable<TSource> source, IComparer<TSource> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Returns the minimum value in a generic sequence according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The value with the minimum key in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  public static ValueTask<TSource> MinByAsync<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Returns the minimum value in a generic sequence according to a specified key selector function.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The value with the minimum key in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">No key extracted from `source` implements the `System.IComparable` or `System.IComparable` interface.</exception>
  public static ValueTask<TSource> MinByAsync<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Filters the elements of a `System.Collections.Generic.IAsyncEnumerable` based on a specified type `TResult`.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` whose elements to filter.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains elements from the input sequence of type `TResult`.</returns>
  public static IAsyncEnumerable<TResult> OfType<TResult>(IAsyncEnumerable<object> source);

  /// <summary>Sorts the elements of a sequence in descending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted in descending order according to a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IOrderedAsyncEnumerable<TSource> OrderByDescending<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IComparer<TKey> comparer = default);

  /// <summary>Sorts the elements of a sequence in descending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted in descending order according to a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IOrderedAsyncEnumerable<TSource> OrderByDescending<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer = default);

  /// <summary>Sorts the elements of a sequence in ascending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted according to a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IOrderedAsyncEnumerable<TSource> OrderBy<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IComparer<TKey> comparer = default);

  /// <summary>Sorts the elements of a sequence in ascending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted according to a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IOrderedAsyncEnumerable<TSource> OrderBy<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer = default);

  /// <summary>Sorts the elements of a sequence in descending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted in descending order.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IOrderedAsyncEnumerable<T> OrderDescending<T>(IAsyncEnumerable<T> source, IComparer<T> comparer = default);

  /// <summary>Sorts the elements of a sequence in ascending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IOrderedAsyncEnumerable<T> Order<T>(IAsyncEnumerable<T> source, IComparer<T> comparer = default);

  /// <summary>Adds a value to the beginning of the sequence.</summary>
  /// <param name="source">A sequence of values.</param>
  /// <param name="element">The value to prepend to source.</param>
  /// <returns>A new sequence that begins with element.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Prepend<TSource>(IAsyncEnumerable<TSource> source, TSource element);

  /// <summary>Generates a sequence of integral numbers within a specified range.</summary>
  /// <param name="start">The value of the first integer in the sequence.</param>
  /// <param name="count">The number of sequential integers to generate.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains a range of sequential integral numbers.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than 0</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` + `count` -1 is larger than `System.Int32.MaxValue`.</exception>
  public static IAsyncEnumerable<int> Range(int start, int count);

  /// <summary>Generates a sequence that contains one repeated value.</summary>
  /// <param name="element">The value to be repeated.</param>
  /// <param name="count">The number of times to repeat the value in the generated sequence.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains a repeated value.</returns>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than 0.</exception>
  public static IAsyncEnumerable<TResult> Repeat<TResult>(TResult element, int count);

  /// <summary>Inverts the order of the elements in a sequence.</summary>
  /// <param name="source">A sequence of values to reverse.</param>
  /// <returns>A sequence whose elements correspond to those of the input sequence in reverse order.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Reverse<TSource>(IAsyncEnumerable<TSource> source);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `TResult` that are obtained by performing a right outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> RightJoin<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, Func<TOuter,TInner,CancellationToken,ValueTask<TResult>> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `TResult` that are obtained by performing a right outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> RightJoin<TOuter,TInner,TKey,TResult>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `(TOuter? Outer, TInner Inner)` that are obtained by performing a right outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TOuter,TInner>> RightJoin<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,CancellationToken,ValueTask<TKey>> outerKeySelector, Func<TInner,CancellationToken,ValueTask<TKey>> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Correlates the elements of two sequences based on matching keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to hash and compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that has elements of type `(TOuter? Outer, TInner Inner)` that are obtained by performing a right outer join on two sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`outer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`inner` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outerKeySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`innerKeySelector` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TOuter,TInner>> RightJoin<TOuter,TInner,TKey>(IAsyncEnumerable<TOuter> outer, IAsyncEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IAsyncEnumerable` and flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function on each element of the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,IAsyncEnumerable<TResult>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable` and flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function on each element of the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,IEnumerable<TResult>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IAsyncEnumerable` and flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence. The index of each source element is used in the projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function on each element of the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,int,IAsyncEnumerable<TResult>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable` and flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence. The index of each source element is used in the projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function on each element of the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,int,IEnumerable<TResult>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable` and flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence. The index of each source element is used in the projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function on each element of the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,int,CancellationToken,ValueTask<IEnumerable<TResult>>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable` and flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function on each element of the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<IEnumerable<TResult>>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IAsyncEnumerable`, flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence, and invokes a result selector function on each element therein. The index of each source element is used in the intermediate projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of source and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`collectionSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,IAsyncEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,CancellationToken,ValueTask<TResult>> resultSelector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IAsyncEnumerable`, flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence, and invokes a result selector function on each element therein. The index of each source element is used in the intermediate projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of source and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`collectionSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,IAsyncEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,TResult> resultSelector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence, and invokes a result selector function on each element therein. The index of each source element is used in the intermediate projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of source and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`collectionSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,IEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,TResult> resultSelector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IAsyncEnumerable`, flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence, and invokes a result selector function on each element therein.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of source and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`collectionSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,int,IAsyncEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,CancellationToken,ValueTask<TResult>> resultSelector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence, and invokes a result selector function on each element therein.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of source and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`collectionSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,int,IEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,TResult> resultSelector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence, and invokes a result selector function on each element therein.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of source and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`collectionSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,int,CancellationToken,ValueTask<IEnumerable<TCollection>>> collectionSelector, Func<TSource,TCollection,CancellationToken,ValueTask<TResult>> resultSelector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, flattens the resulting sequences into one `System.Collections.Generic.IAsyncEnumerable` sequence, and invokes a result selector function on each element therein. The index of each source element is used in the intermediate projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each element of the input sequence.</param>
  /// <param name="resultSelector">A transform function to apply to each element of the intermediate sequence.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of source and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`collectionSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> SelectMany<TSource,TCollection,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<IEnumerable<TCollection>>> collectionSelector, Func<TSource,TCollection,CancellationToken,ValueTask<TResult>> resultSelector);

  /// <summary>Projects each element of a sequence into a new form by incorporating the element's index.</summary>
  /// <param name="source">A sequence of values to invoke a transform function on.</param>
  /// <param name="selector">A transform function to apply to each element; the second parameter of the function represents the index of the source element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the transform function on each element of source.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> Select<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,int,CancellationToken,ValueTask<TResult>> selector);

  /// <summary>Projects each element of a sequence into a new form by incorporating the element's index.</summary>
  /// <param name="source">A sequence of values to invoke a transform function on.</param>
  /// <param name="selector">A transform function to apply to each element; the second parameter of the function represents the index of the source element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the transform function on each element of source.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> Select<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,int,TResult> selector);

  /// <summary>Projects each element of a sequence into a new form.</summary>
  /// <param name="source">A sequence of values to invoke a transform function on.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the transform function on each element of source.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> Select<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TResult>> selector);

  /// <summary>Projects each element of a sequence into a new form.</summary>
  /// <param name="source">A sequence of values to invoke a transform function on.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are the result of invoking the transform function on each element of source.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`selector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> Select<TSource,TResult>(IAsyncEnumerable<TSource> source, Func<TSource,TResult> selector);

  /// <summary>Determines whether two sequences are equal by comparing their elements.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` to compare to `second`.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` to compare to the first sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to compare elements.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>`true` if the two source sequences are of equal length and their corresponding elements compare equal according to comparer; otherwise, `false`.</returns>
  public static ValueTask<bool> SequenceEqualAsync<TSource>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TSource> second, IEqualityComparer<TSource> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Shuffles the order of the elements of a sequence.</summary>
  /// <param name="source">A sequence of values to shuffle.</param>
  /// <returns>A sequence whose elements correspond to those of the input sequence in randomized order.</returns>
  public static IAsyncEnumerable<TSource> Shuffle<TSource>(IAsyncEnumerable<TSource> source);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition, and throws an exception if more than one such element exists.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return the single element of.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The single element of the input sequence that satisfies a condition.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `source` sequence is empty (via the returned task).</exception>
  /// <exception cref="T:System.InvalidOperationException">No element satisfies the condition in `predicate` (via the returned task).</exception>
  /// <exception cref="T:System.InvalidOperationException">More than one element satisfies the condition in `predicate` (via the returned task).</exception>
  public static ValueTask<TSource> SingleAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition, and throws an exception if more than one such element exists.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return the single element of.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The single element of the input sequence that satisfies a condition.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `source` sequence is empty (via the returned task).</exception>
  /// <exception cref="T:System.InvalidOperationException">No element satisfies the condition in `predicate` (via the returned task).</exception>
  /// <exception cref="T:System.InvalidOperationException">More than one element satisfies the condition in `predicate` (via the returned task).</exception>
  public static ValueTask<TSource> SingleAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the only element of a sequence, and throws an exception if there is not exactly one element in the sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return the single element of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The single element of the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `source` sequence is empty (via the returned task).</exception>
  /// <exception cref="T:System.InvalidOperationException">The `source` sequence contains more than one element. (via the returned task).</exception>
  public static ValueTask<TSource> SingleAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition or a default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return the single element of.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The single element of the input sequence that satisfies the condition, or the default value of `TSource` if no such element is found.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The input sequence contains more than one element.</exception>
  public static ValueTask<TSource> SingleOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition or a default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return a single element from.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The single element of the input sequence that satisfies the condition, or `defaultValue` if no such element is found.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">More than one element satisfies the condition in `predicate`.</exception>
  public static ValueTask<TSource> SingleOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate, TSource defaultValue, CancellationToken cancellationToken = default);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition or a default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return the single element of.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The single element of the input sequence that satisfies the condition, or the default value of `TSource` if no such element is found.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The input sequence contains more than one element.</exception>
  public static ValueTask<TSource> SingleOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, CancellationToken cancellationToken = default);

  /// <summary>Returns the only element of a sequence that satisfies a specified condition or a default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return a single element from.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The single element of the input sequence that satisfies the condition, or `defaultValue` if no such element is found.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">More than one element satisfies the condition in `predicate`.</exception>
  public static ValueTask<TSource> SingleOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate, TSource defaultValue, CancellationToken cancellationToken = default);

  /// <summary>Returns the only element of a sequence, or a default value if the sequence is empty; this method throws an exception if there is more than one element in the sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return the single element of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The single element of the input sequence, or the default value of `TSource` if the sequence contains no elements.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `source` sequence contains more than one element. (via the returned task).</exception>
  public static ValueTask<TSource> SingleOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Returns the only element of a sequence, or a default value if the sequence is empty; this method throws an exception if there is more than one element in the sequence.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return the single element of.</param>
  /// <param name="defaultValue">The default value to return if the sequence is empty.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The single element of the input sequence, or `defaultValue` if the sequence contains no elements.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The input sequence contains more than one element.</exception>
  public static ValueTask<TSource> SingleOrDefaultAsync<TSource>(IAsyncEnumerable<TSource> source, TSource defaultValue, CancellationToken cancellationToken = default);

  /// <summary>Returns a new sequence that contains the elements from `source` with the last `count` elements of the source collection omitted.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return elements from.</param>
  /// <param name="count">The number of elements to omit from the end of the sequence.</param>
  /// <returns>A new sequence that contains the elements from `source` minus `count` elements from the end of the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> SkipLast<TSource>(IAsyncEnumerable<TSource> source, int count);

  /// <summary>Bypasses elements in a sequence as long as a specified condition is true and then returns the remaining elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from the input sequence starting at the first element in the linear series that does not pass the test specified by predicate.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> SkipWhile<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Bypasses elements in a sequence as long as a specified condition is true and then returns the remaining elements. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition; the second parameter of the function represents the index of the source element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from the input sequence starting at the first element in the linear series that does not pass the test specified by predicate.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> SkipWhile<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,int,bool> predicate);

  /// <summary>Bypasses elements in a sequence as long as a specified condition is true and then returns the remaining elements. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition; the second parameter of the function represents the index of the source element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from the input sequence starting at the first element in the linear series that does not pass the test specified by predicate.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> SkipWhile<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,int,CancellationToken,ValueTask<bool>> predicate);

  /// <summary>Bypasses elements in a sequence as long as a specified condition is true and then returns the remaining elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from the input sequence starting at the first element in the linear series that does not pass the test specified by predicate.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> SkipWhile<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate);

  /// <summary>Bypasses a specified number of elements in a sequence and then returns the remaining elements.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to return elements from.</param>
  /// <param name="count">The number of elements to skip before returning the remaining elements.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements that occur after the specified index in the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Skip<TSource>(IAsyncEnumerable<TSource> source, int count);

  /// <summary>Computes the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<decimal> SumAsync(IAsyncEnumerable<decimal> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<double> SumAsync(IAsyncEnumerable<double> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  public static ValueTask<int> SumAsync(IAsyncEnumerable<int> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  public static ValueTask<long> SumAsync(IAsyncEnumerable<long> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the sum of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<Nullable<decimal>> SumAsync(IAsyncEnumerable<Nullable<decimal>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the sum of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<Nullable<double>> SumAsync(IAsyncEnumerable<Nullable<double>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the sum of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int32.MaxValue`.</exception>
  public static ValueTask<Nullable<int>> SumAsync(IAsyncEnumerable<Nullable<int>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the sum of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OverflowException">The sum is larger than `System.Int64.MaxValue`.</exception>
  public static ValueTask<Nullable<long>> SumAsync(IAsyncEnumerable<Nullable<long>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the sum of a sequence of nullable values.</summary>
  /// <param name="source">A sequence of nullable values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<Nullable<float>> SumAsync(IAsyncEnumerable<Nullable<float>> source, CancellationToken cancellationToken = default);

  /// <summary>Computes the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>The sum of the values in the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<float> SumAsync(IAsyncEnumerable<float> source, CancellationToken cancellationToken = default);

  /// <summary>Returns a new sequence that contains the last `count` elements from `source`.</summary>
  /// <param name="source">A sequence to return elements from.</param>
  /// <param name="count">The number of elements to take from the end of the sequence.</param>
  /// <returns>A new sequence that contains the last `count` elements from `source`.</returns>
  public static IAsyncEnumerable<TSource> TakeLast<TSource>(IAsyncEnumerable<TSource> source, int count);

  /// <summary>Returns elements from a sequence as long as a specified condition is true.</summary>
  /// <param name="source">A sequence to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from the input sequence that occur before the element at which the test no longer passes.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> TakeWhile<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns elements from a sequence as long as a specified condition is true. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">A sequence to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from the input sequence that occur before the element at which the test no longer passes.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> TakeWhile<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,int,bool> predicate);

  /// <summary>Returns elements from a sequence as long as a specified condition is true. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">A sequence to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from the input sequence that occur before the element at which the test no longer passes.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> TakeWhile<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,int,CancellationToken,ValueTask<bool>> predicate);

  /// <summary>Returns elements from a sequence as long as a specified condition is true.</summary>
  /// <param name="source">A sequence to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from the input sequence that occur before the element at which the test no longer passes.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> TakeWhile<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate);

  /// <summary>Returns a specified number of contiguous elements from the start of a sequence.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="count">The number of elements to return.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the specified number of elements from the start of the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Take<TSource>(IAsyncEnumerable<TSource> source, int count);

  /// <summary>Returns a specified range of contiguous elements from a sequence.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="range">The range of elements to return, which has start and end indexes either from the start or the end.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the specified `range` of elements from the `source` sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Take<TSource>(IAsyncEnumerable<TSource> source, Range range);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in descending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted in descending order according to a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IOrderedAsyncEnumerable<TSource> ThenByDescending<TSource,TKey>(IOrderedAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IComparer<TKey> comparer = default);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in descending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted in descending order according to a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IOrderedAsyncEnumerable<TSource> ThenByDescending<TSource,TKey>(IOrderedAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer = default);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in ascending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted according to a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IOrderedAsyncEnumerable<TSource> ThenBy<TSource,TKey>(IOrderedAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IComparer<TKey> comparer = default);

  /// <summary>Performs a subsequent ordering of the elements in a sequence in ascending order.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` whose elements are sorted according to a key.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static IOrderedAsyncEnumerable<TSource> ThenBy<TSource,TKey>(IOrderedAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer = default);

  /// <summary>Creates an array from an `System.Collections.Generic.IAsyncEnumerable`.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create an array from.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>An array that contains the elements from the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<TSource[]> ToArrayAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Converts an `System.Collections.Generic.IEnumerable` to an `System.Collections.Generic.IAsyncEnumerable`.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of the elements to enumerate.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` containing the sequence of elements from `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static IAsyncEnumerable<TSource> ToAsyncEnumerable<TSource>(IEnumerable<TSource> source);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IAsyncEnumerable` according to specified key comparer.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains keys and values from `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys (via the returned task).</exception>
  public static ValueTask<Dictionary<TKey,TValue>> ToDictionaryAsync<TKey,TValue>(IAsyncEnumerable<KeyValuePair<TKey,TValue>> source, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IAsyncEnumerable` according to specified key comparer.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains keys and values from `source`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys (via the returned task).</exception>
  public static ValueTask<Dictionary<TKey,TValue>> ToDictionaryAsync<TKey,TValue>(IAsyncEnumerable<ValueTuple<TKey,TValue>> source, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IAsyncEnumerable` according to a specified key selector function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains keys and values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys (via the returned task).</exception>
  public static ValueTask<Dictionary<TKey,TSource>> ToDictionaryAsync<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IAsyncEnumerable` according to a specified key selector function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains keys and values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys (via the returned task).</exception>
  public static ValueTask<Dictionary<TKey,TSource>> ToDictionaryAsync<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IAsyncEnumerable`"/&gt; according to specified key selector and element selector functions.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains values of type `TElement` selected from the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`elementSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys (via the returned task).</exception>
  public static ValueTask<Dictionary<TKey,TElement>> ToDictionaryAsync<TSource,TKey,TElement>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, Func<TSource,CancellationToken,ValueTask<TElement>> elementSelector, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from an `System.Collections.Generic.IAsyncEnumerable`"/&gt; according to specified key selector and element selector functions.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains values of type `TElement` selected from the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`elementSelector` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`source` contains one or more duplicate keys (via the returned task).</exception>
  public static ValueTask<Dictionary<TKey,TElement>> ToDictionaryAsync<TSource,TKey,TElement>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Collections.Generic.HashSet` from an `System.Collections.Generic.IAsyncEnumerable`.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create a `System.Collections.Generic.HashSet` from.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Collections.Generic.HashSet` that contains values of type `TSource` selected from the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<HashSet<TSource>> ToHashSetAsync<TSource>(IAsyncEnumerable<TSource> source, IEqualityComparer<TSource> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a list from an `System.Collections.Generic.IAsyncEnumerable`.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to create a list from.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A list that contains the elements from the input sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  public static ValueTask<List<TSource>> ToListAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Linq.ILookup` from an `System.Collections.Generic.IAsyncEnumerable` according to a specified key selector function.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to create a `System.Linq.ILookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Linq.ILookup` that contains keys and values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static ValueTask<ILookup<TKey,TSource>> ToLookupAsync<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Linq.ILookup` from an `System.Collections.Generic.IAsyncEnumerable` according to a specified key selector function.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to create a `System.Linq.ILookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Linq.ILookup` that contains keys and values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static ValueTask<ILookup<TKey,TSource>> ToLookupAsync<TSource,TKey>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Linq.ILookup` from an `System.Collections.Generic.IAsyncEnumerable` according to a specified key selector function and element selector functions.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to create a `System.Linq.ILookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Linq.ILookup` that contains keys and values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static ValueTask<ILookup<TKey,TElement>> ToLookupAsync<TSource,TKey,TElement>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, Func<TSource,CancellationToken,ValueTask<TElement>> elementSelector, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.Linq.ILookup` from an `System.Collections.Generic.IAsyncEnumerable` according to a specified key selector function and element selector functions.</summary>
  /// <param name="source">The `System.Collections.Generic.IAsyncEnumerable` to create a `System.Linq.ILookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for cancellation requests. The default is `System.Threading.CancellationToken.None`.</param>
  /// <returns>A `System.Linq.ILookup` that contains keys and values.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`keySelector` is `null`.</exception>
  public static ValueTask<ILookup<TKey,TElement>> ToLookupAsync<TSource,TKey,TElement>(IAsyncEnumerable<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer = default, CancellationToken cancellationToken = default);

  /// <summary>Produces the set union of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements form the first set for the union.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements form the second set for the union.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from both input sequences, excluding duplicates.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  public static IAsyncEnumerable<TSource> UnionBy<TSource,TKey>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TSource> second, Func<TSource,CancellationToken,ValueTask<TKey>> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Produces the set union of two sequences according to a specified key selector function.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements form the first set for the union.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements form the second set for the union.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="comparer">The `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from both input sequences, excluding duplicates.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  public static IAsyncEnumerable<TSource> UnionBy<TSource,TKey>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TSource> second, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer = default);

  /// <summary>Produces the set union of two sequences.</summary>
  /// <param name="first">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements form the first set for the union.</param>
  /// <param name="second">An `System.Collections.Generic.IAsyncEnumerable` whose distinct elements form the second set for the union.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the elements from both input sequences, excluding duplicates.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Union<TSource>(IAsyncEnumerable<TSource> first, IAsyncEnumerable<TSource> second, IEqualityComparer<TSource> comparer = default);

  /// <summary>Filters a sequence of values based on a predicate.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to filter.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains elements from the input sequence that satisfy the condition.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Where<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Filters a sequence of values based on a predicate. Each element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to filter.</param>
  /// <param name="predicate">A function to test each element for a condition; the second parameter of the function represents the index of the source element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains elements from the input sequence that satisfy the condition.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Where<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,int,bool> predicate);

  /// <summary>Filters a sequence of values based on a predicate. Each element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to filter.</param>
  /// <param name="predicate">A function to test each element for a condition; the second parameter of the function represents the index of the source element.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains elements from the input sequence that satisfy the condition.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Where<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,int,CancellationToken,ValueTask<bool>> predicate);

  /// <summary>Filters a sequence of values based on a predicate.</summary>
  /// <param name="source">An `System.Collections.Generic.IAsyncEnumerable` to filter.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains elements from the input sequence that satisfy the condition.</returns>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`predicate` is `null`.</exception>
  public static IAsyncEnumerable<TSource> Where<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask<bool>> predicate);

  /// <summary>Produces a sequence of tuples with elements from the two specified sequences.</summary>
  /// <param name="first">The first sequence to merge.</param>
  /// <param name="second">The second sequence to merge.</param>
  /// <returns>A sequence of tuples with elements taken from the first and second sequences, in that order.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TFirst,TSecond>> Zip<TFirst,TSecond>(IAsyncEnumerable<TFirst> first, IAsyncEnumerable<TSecond> second);

  /// <summary>Produces a sequence of tuples with elements from the three specified sequences.</summary>
  /// <param name="first">The first sequence to merge.</param>
  /// <param name="second">The second sequence to merge.</param>
  /// <param name="third">The third sequence to merge.</param>
  /// <returns>A sequence of tuples with elements taken from the first, second, and third sequences, in that order.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`third` is `null`.</exception>
  public static IAsyncEnumerable<ValueTuple<TFirst,TSecond,TThird>> Zip<TFirst,TSecond,TThird>(IAsyncEnumerable<TFirst> first, IAsyncEnumerable<TSecond> second, IAsyncEnumerable<TThird> third);

  /// <summary>Applies a specified function to the corresponding elements of two sequences, producing a sequence of the results.</summary>
  /// <param name="first">The first sequence to merge.</param>
  /// <param name="second">The second sequence to merge.</param>
  /// <param name="resultSelector">A function that specifies how to merge the elements from the two sequences.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains merged elements of two input sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> Zip<TFirst,TSecond,TResult>(IAsyncEnumerable<TFirst> first, IAsyncEnumerable<TSecond> second, Func<TFirst,TSecond,CancellationToken,ValueTask<TResult>> resultSelector);

  /// <summary>Applies a specified function to the corresponding elements of two sequences, producing a sequence of the results.</summary>
  /// <param name="first">The first sequence to merge.</param>
  /// <param name="second">The second sequence to merge.</param>
  /// <param name="resultSelector">A function that specifies how to merge the elements from the two sequences.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains merged elements of two input sequences.</returns>
  /// <exception cref="T:System.ArgumentNullException">`first` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`second` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`resultSelector` is `null`.</exception>
  public static IAsyncEnumerable<TResult> Zip<TFirst,TSecond,TResult>(IAsyncEnumerable<TFirst> first, IAsyncEnumerable<TSecond> second, Func<TFirst,TSecond,TResult> resultSelector);

  /// <summary>Generates an infinite sequence that begins with `start` and yields additional values each incremented by `step`.</summary>
  /// <param name="start">The starting value.</param>
  /// <param name="step">The amount by which the next yielded value should be incremented from the previous yielded value.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the sequence.</returns>
  public static IAsyncEnumerable<T> InfiniteSequence<T>(T start, T step);

  /// <summary>Generates a sequence that begins with `start` and yields additional values each incremented by `step` until `endInclusive` is reached.</summary>
  /// <param name="start">The starting value. This value will always be included in the resulting sequence.</param>
  /// <param name="endInclusive">The ending bound beyond which values will not be included in the sequence.</param>
  /// <param name="step">The amount by which the next value in the sequence should be incremented from the previous value.</param>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that contains the sequence.</returns>
  /// <exception cref="T:System.ArgumentNullException">`start` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`endInclusive` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`step` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`start` is NaN.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`endInclusive` is NaN.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`step` is NaN.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`step` is greater than zero but `endInclusive` is less than `start`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`step` is less than zero but `endInclusive` is greater than `start`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`step` is zero and `endInclusive` does not equal `start`.</exception>
  public static IAsyncEnumerable<T> Sequence<T>(T start, T endInclusive, T step);
}
