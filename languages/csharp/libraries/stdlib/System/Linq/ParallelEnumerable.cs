using System.Linq;

/// <summary>Provides a set of methods for querying objects that implement ParallelQuery{TSource}. This is the parallel equivalent of `System.Linq.Enumerable`.</summary>
public class ParallelEnumerable {

  /// <summary>Applies in parallel an accumulator function over a sequence.</summary>
  /// <param name="source">A sequence to aggregate over.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `func` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The final accumulator value.</returns>
  public static TSource Aggregate<TSource>(ParallelQuery<TSource> source, Func<TSource,TSource,TSource> func);

  /// <summary>Applies in parallel an accumulator function over a sequence. The specified seed value is used as the initial accumulator value.</summary>
  /// <param name="source">A sequence to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `func` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The final accumulator value.</returns>
  public static TAccumulate Aggregate<TSource,TAccumulate>(ParallelQuery<TSource> source, TAccumulate seed, Func<TAccumulate,TSource,TAccumulate> func);

  /// <summary>Applies in parallel an accumulator function over a sequence. This overload is not available in the sequential implementation.</summary>
  /// <param name="source">A sequence to aggregate over.</param>
  /// <param name="seedFactory">A function that returns the initial accumulator value.</param>
  /// <param name="updateAccumulatorFunc">An accumulator function to be invoked on each element in a partition.</param>
  /// <param name="combineAccumulatorsFunc">An accumulator function to be invoked on the yielded accumulator result from each partition.</param>
  /// <param name="resultSelector">A function to transform the final accumulator value into the result value.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `seedFactory` or `updateAccumulatorFunc` or `combineAccumulatorsFunc` or `resultSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The transformed final accumulator value.</returns>
  public static TResult Aggregate<TSource,TAccumulate,TResult>(ParallelQuery<TSource> source, Func<TAccumulate> seedFactory, Func<TAccumulate,TSource,TAccumulate> updateAccumulatorFunc, Func<TAccumulate,TAccumulate,TAccumulate> combineAccumulatorsFunc, Func<TAccumulate,TResult> resultSelector);

  /// <summary>Applies in parallel an accumulator function over a sequence. This overload is not available in the sequential implementation.</summary>
  /// <param name="source">A sequence to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="updateAccumulatorFunc">An accumulator function to be invoked on each element in a partition.</param>
  /// <param name="combineAccumulatorsFunc">An accumulator function to be invoked on the yielded accumulator result from each partition.</param>
  /// <param name="resultSelector">A function to transform the final accumulator value into the result value.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `updateAccumulatorFunc` or `combineAccumulatorsFunc` or `resultSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The transformed final accumulator value.</returns>
  public static TResult Aggregate<TSource,TAccumulate,TResult>(ParallelQuery<TSource> source, TAccumulate seed, Func<TAccumulate,TSource,TAccumulate> updateAccumulatorFunc, Func<TAccumulate,TAccumulate,TAccumulate> combineAccumulatorsFunc, Func<TAccumulate,TResult> resultSelector);

  /// <summary>Applies in parallel an accumulator function over a sequence. The specified seed value is used as the initial accumulator value, and the specified function is used to select the result value.</summary>
  /// <param name="source">A sequence to aggregate over.</param>
  /// <param name="seed">The initial accumulator value.</param>
  /// <param name="func">An accumulator function to be invoked on each element.</param>
  /// <param name="resultSelector">A function to transform the final accumulator value into the result value.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `func` or `resultSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The transformed final accumulator value.</returns>
  public static TResult Aggregate<TSource,TAccumulate,TResult>(ParallelQuery<TSource> source, TAccumulate seed, Func<TAccumulate,TSource,TAccumulate> func, Func<TAccumulate,TResult> resultSelector);

  /// <summary>Determines in parallel whether all elements of a sequence satisfy a condition.</summary>
  /// <param name="source">A sequence whose elements to apply the predicate to.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>`true` if every element of the source sequence passes the test in the specified predicate, or if the sequence is empty; otherwise, `false`.</returns>
  public static bool All<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Determines whether a parallel sequence contains any elements.</summary>
  /// <param name="source">The sequence to check for emptiness.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>`true` if the source sequence contains any elements; otherwise, `false`.</returns>
  public static bool Any<TSource>(ParallelQuery<TSource> source);

  /// <summary>Determines in parallel whether any element of a sequence satisfies a condition.</summary>
  /// <param name="source">A sequence to whose elements the predicate will be applied.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>`true` if any elements in the source sequence pass the test in the specified predicate; otherwise, `false`.</returns>
  public static bool Any<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Converts a `System.Linq.ParallelQuery` into an `System.Collections.Generic.IEnumerable` to force sequential evaluation of the query.</summary>
  /// <param name="source">The sequence to cast as `System.Collections.Generic.IEnumerable`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <returns>The input sequence typed as `System.Collections.Generic.IEnumerable`.</returns>
  public static IEnumerable<TSource> AsEnumerable<TSource>(ParallelQuery<TSource> source);

  /// <summary>Enables treatment of a data source as if it were ordered, overriding the default of unordered. AsOrdered may only be invoked on non-generic sequences returned by AsParallel, ParallelEnumerable.Range, and ParallelEnumerable.Repeat.</summary>
  /// <param name="source">The input sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.InvalidOperationException">thrown if `source` contains no elements -or- if `AsOrdered` is called midway through a query. It is allowed to be called immediately after `System.Linq.ParallelEnumerable.AsParallel(System.Collections.IEnumerable)`, `System.Linq.ParallelEnumerable.Range(System.Int32,System.Int32)`, or `System.Linq.ParallelEnumerable.Repeat(,System.Int32)`. -or- `source` is not one of `System.Linq.ParallelEnumerable.AsParallel(System.Collections.IEnumerable)`, `System.Linq.ParallelEnumerable.Range(System.Int32,System.Int32)`, or `System.Linq.ParallelEnumerable.Repeat(,System.Int32)`.</exception>
  /// <returns>The source sequence that will maintain the original ordering in the subsequent query operators.</returns>
  public static ParallelQuery AsOrdered(ParallelQuery source);

  /// <summary>Enables treatment of a data source as if it were ordered, overriding the default of unordered. AsOrdered may only be invoked on generic sequences returned by AsParallel, ParallelEnumerable.Range, and ParallelEnumerable.Repeat.</summary>
  /// <param name="source">The input sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements -or- `source` is not one of AsParallel, ParallelEnumerable.Range, or ParallelEnumerable.Repeat.</exception>
  /// <returns>The source sequence that will maintain the original ordering in the subsequent query operators.</returns>
  public static ParallelQuery<TSource> AsOrdered<TSource>(ParallelQuery<TSource> source);

  /// <summary>Enables parallelization of a query.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to convert to a `System.Linq.ParallelQuery`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <returns>The source as a ParallelQuery to bind to ParallelEnumerable extension methods.</returns>
  public static ParallelQuery AsParallel(IEnumerable source);

  /// <summary>Enables parallelization of a query, as sourced by a custom partitioner that is responsible for splitting the input sequence into partitions.</summary>
  /// <param name="source">A partitioner over the input sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <returns>The `source` as a ParallelQuery to bind to ParallelEnumerable extension methods.</returns>
  public static ParallelQuery<TSource> AsParallel<TSource>(Partitioner<TSource> source);

  /// <summary>Enables parallelization of a query.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` to convert to a `System.Linq.ParallelQuery`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <returns>The source as a `System.Linq.ParallelQuery` to bind to ParallelEnumerable extension methods.</returns>
  public static ParallelQuery<TSource> AsParallel<TSource>(IEnumerable<TSource> source);

  /// <summary>Converts a `System.Linq.ParallelQuery` into an `System.Collections.Generic.IEnumerable` to force sequential evaluation of the query.</summary>
  /// <param name="source">A `System.Linq.ParallelQuery` to convert to an `System.Collections.Generic.IEnumerable`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <returns>The source as an `System.Collections.Generic.IEnumerable` to bind to sequential extension methods.</returns>
  public static IEnumerable<TSource> AsSequential<TSource>(ParallelQuery<TSource> source);

  /// <summary>Allows an intermediate query to be treated as if no ordering is implied among the elements.</summary>
  /// <param name="source">The input sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <returns>The source sequence with arbitrary order.</returns>
  public static ParallelQuery<TSource> AsUnordered<TSource>(ParallelQuery<TSource> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static decimal Average(ParallelQuery<decimal> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average(ParallelQuery<double> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum or count of the elements in the sequence is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average(ParallelQuery<int> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum or count of the elements in the sequence is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average(ParallelQuery<long> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<decimal> Average(ParallelQuery<Nullable<decimal>> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">The source sequence.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<double> Average(ParallelQuery<Nullable<double>> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum or count of the elements in the sequence is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<double> Average(ParallelQuery<Nullable<int>> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum or count of the elements in the sequence is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<double> Average(ParallelQuery<Nullable<long>> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<float> Average(ParallelQuery<Nullable<float>> source);

  /// <summary>Computes in parallel the average of a sequence of values.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static float Average(ParallelQuery<float> source);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static decimal Average<TSource>(ParallelQuery<TSource> source, Func<TSource,decimal> selector);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average<TSource>(ParallelQuery<TSource> source, Func<TSource,double> selector);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum or count of the elements in the sequence is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average<TSource>(ParallelQuery<TSource> source, Func<TSource,int> selector);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum or count of the elements in the sequence is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static double Average<TSource>(ParallelQuery<TSource> source, Func<TSource,long> selector);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<decimal> Average<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<decimal>> selector);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<double> Average<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<double>> selector);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum or count of the elements in the sequence is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<double> Average<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<int>> selector);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum or count of the elements in the sequence is larger than `System.Int64.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<double> Average<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<long>> selector);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static Nullable<float> Average<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<float>> selector);

  /// <summary>Computes in parallel the average of a sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values that are used to calculate an average.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <exception cref="T:System.OverflowException">(Thrown as inner exception in an `System.AggregateException`). The `selector` function returns a value greater than MaxValue for the element type.</exception>
  /// <returns>The average of the sequence of values.</returns>
  public static float Average<TSource>(ParallelQuery<TSource> source, Func<TSource,float> selector);

  /// <summary>Converts the elements of a ParallelQuery to the specified type.</summary>
  /// <param name="source">The sequence that contains the elements to be converted.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source sequence could not be converted to `TResult`.</exception>
  /// <returns>A sequence that contains each element of the source sequence converted to the specified type.</returns>
  public static ParallelQuery<TResult> Cast<TResult>(ParallelQuery source);

  /// <summary>This Concat overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TSource> Concat<TSource>(ParallelQuery<TSource> first, IEnumerable<TSource> second);

  /// <summary>Concatenates two parallel sequences.</summary>
  /// <param name="first">The first sequence to concatenate.</param>
  /// <param name="second">The sequence to concatenate to the first sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is a null reference (Nothing in Visual Basic).</exception>
  /// <returns>A sequence that contains the concatenated elements of the two input sequences.</returns>
  public static ParallelQuery<TSource> Concat<TSource>(ParallelQuery<TSource> first, ParallelQuery<TSource> second);

  /// <summary>Determines in parallel whether a sequence contains a specified element by using the default equality comparer.</summary>
  /// <param name="source">A sequence in which to locate a value.</param>
  /// <param name="value">The value to locate in the sequence.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>`true` if the source sequence contains an element that has the specified value; otherwise, `false`.</returns>
  public static bool Contains<TSource>(ParallelQuery<TSource> source, TSource value);

  /// <summary>Determines in parallel whether a sequence contains a specified element by using a specified `System.Collections.Generic.IEqualityComparer`.</summary>
  /// <param name="source">A sequence in which to locate a value.</param>
  /// <param name="value">The value to locate in the sequence.</param>
  /// <param name="comparer">An equality comparer to compare values.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>`true` if the source sequence contains an element that has the specified value; otherwise, `false`.</returns>
  public static bool Contains<TSource>(ParallelQuery<TSource> source, TSource value, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the number of elements in a parallel sequence.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The number of elements in source is larger than `System.Int32.MaxValue`. (In this case the InnerException is `System.OverflowException`) -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The number of elements in the input sequence.</returns>
  public static int Count<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns a number that represents how many elements in the specified parallel sequence satisfy a condition.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The number of elements in source is larger than `System.Int32.MaxValue`. (In this case the InnerException is `System.OverflowException`) -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A number that represents how many elements in the sequence satisfy the condition in the predicate function.</returns>
  public static int Count<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the elements of the specified parallel sequence or the type parameter's default value in a singleton collection if the sequence is empty.</summary>
  /// <param name="source">The sequence to return a default value for if it is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains default(TSource) if `source` is empty; otherwise, `source`.</returns>
  public static ParallelQuery<TSource> DefaultIfEmpty<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns the elements of the specified parallel sequence or the specified value in a singleton collection if the sequence is empty.</summary>
  /// <param name="source">The sequence to return the specified value for if it is empty.</param>
  /// <param name="defaultValue">The value to return if the sequence is empty.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains defaultValue if `source` is empty; otherwise, `source`.</returns>
  public static ParallelQuery<TSource> DefaultIfEmpty<TSource>(ParallelQuery<TSource> source, TSource defaultValue);

  /// <summary>Returns distinct elements from a parallel sequence by using the default equality comparer to compare values.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains distinct elements from the source sequence.</returns>
  public static ParallelQuery<TSource> Distinct<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns distinct elements from a parallel sequence by using a specified `System.Collections.Generic.IEqualityComparer` to compare values.</summary>
  /// <param name="source">The sequence to remove duplicate elements from.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains distinct elements from the source sequence.</returns>
  public static ParallelQuery<TSource> Distinct<TSource>(ParallelQuery<TSource> source, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the element at a specified index in a parallel sequence or a default value if the index is out of range.</summary>
  /// <param name="source">A sequence to return an element from.</param>
  /// <param name="index">The zero-based index of the element to retrieve.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>default(TSource) if the index is outside the bounds of the source sequence; otherwise, the element at the specified position in the source sequence.</returns>
  public static TSource ElementAtOrDefault<TSource>(ParallelQuery<TSource> source, int index);

  /// <summary>Returns the element at a specified index in a parallel sequence.</summary>
  /// <param name="source">A sequence to return an element from.</param>
  /// <param name="index">The zero-based index of the element to retrieve.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to the number of elements in `source`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The element at the specified position in the source sequence.</returns>
  public static TSource ElementAt<TSource>(ParallelQuery<TSource> source, int index);

  /// <summary>Returns an empty ParallelQuery{TResult} that has the specified type argument.</summary>
  /// <returns>An empty sequence whose type argument is `TResult`.</returns>
  public static ParallelQuery<TResult> Empty<TResult>();

  /// <summary>This Except overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TSource> Except<TSource>(ParallelQuery<TSource> first, IEnumerable<TSource> second);

  /// <summary>This Except overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <param name="comparer">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TSource> Except<TSource>(ParallelQuery<TSource> first, IEnumerable<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Produces the set difference of two parallel sequences by using the default equality comparer to compare values.</summary>
  /// <param name="first">A sequence whose elements that are not also in `second` will be returned.</param>
  /// <param name="second">A sequence whose elements that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the set difference of the elements of two sequences.</returns>
  public static ParallelQuery<TSource> Except<TSource>(ParallelQuery<TSource> first, ParallelQuery<TSource> second);

  /// <summary>Produces the set difference of two parallel sequences by using the specified `System.Collections.Generic.IEqualityComparer` to compare values.</summary>
  /// <param name="first">A sequence whose elements that are not also in `second` will be returned.</param>
  /// <param name="second">A sequence whose elements that also occur in the first sequence will cause those elements to be removed from the returned sequence.</param>
  /// <param name="comparer">`System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the set difference of the elements of two sequences.</returns>
  public static ParallelQuery<TSource> Except<TSource>(ParallelQuery<TSource> first, ParallelQuery<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the first element of a parallel sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">The sequence to return the first element of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>default(TSource) if `source` is empty; otherwise, the first element in `source`.</returns>
  public static TSource FirstOrDefault<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns the first element of the parallel sequence that satisfies a condition or a default value if no such element is found.</summary>
  /// <param name="source">The sequence to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>default(TSource) if `source` is empty or if no element passes the test specified by predicate; otherwise, the first element in `source` that passes the test specified by predicate.</returns>
  public static TSource FirstOrDefault<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the first element of a parallel sequence.</summary>
  /// <param name="source">The sequence to return the first element of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The first element in the specified sequence.</returns>
  public static TSource First<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns the first element in a parallel sequence that satisfies a specified condition.</summary>
  /// <param name="source">The sequence to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">No element in `source` satisfies the condition in `predicate`.</exception>
  /// <returns>The first element in the sequence that passes the test in the specified predicate function.</returns>
  public static TSource First<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Invokes in parallel the specified action for each element in the `source`.</summary>
  /// <param name="source">The `System.Linq.ParallelQuery` whose elements will be processed by `action`.</param>
  /// <param name="action">An Action to invoke on each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `action` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  public static void ForAll<TSource>(ParallelQuery<TSource> source, Action<TSource> action);

  /// <summary>Groups in parallel the elements of a sequence according to a specified key-selector function.</summary>
  /// <param name="source">An OrderedParallelQuery&lt;TSource&gt; that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence of groups that are sorted in descending order according to `TKey`.</returns>
  public static ParallelQuery<IGrouping<TKey,TSource>> GroupBy<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Groups in parallel the elements of a sequence according to a specified key selector function and compares the keys by using a specified `System.Collections.Generic.IComparer`.</summary>
  /// <param name="source">An `System.Linq.OrderedParallelQuery` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence of groups that are sorted descending according to `TKey`.</returns>
  public static ParallelQuery<IGrouping<TKey,TSource>> GroupBy<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Groups in parallel the elements of a sequence according to a specified key selector function and projects the elements for each group by using a specified function.</summary>
  /// <param name="source">An `System.Linq.OrderedParallelQuery` that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an `System.Linq.IGrouping`.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `elementSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence of groups that are sorted descending according to `TKey`.</returns>
  public static ParallelQuery<IGrouping<TKey,TElement>> GroupBy<TSource,TKey,TElement>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector);

  /// <summary>Groups in parallel the elements of a sequence according to a key selector function. The keys are compared by using a comparer and each group's elements are projected by using a specified function.</summary>
  /// <param name="source">An OrderedParallelQuery{TSource}that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an IGrouping.</param>
  /// <param name="comparer">An IComparer{TSource} to compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `elementSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence of groups that are sorted descending according to `TKey`.</returns>
  public static ParallelQuery<IGrouping<TKey,TElement>> GroupBy<TSource,TKey,TElement>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Groups in parallel the elements of a sequence according to a specified key selector function and creates a result value from each group and its key.</summary>
  /// <param name="source">A sequence whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `resultSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  public static ParallelQuery<TResult> GroupBy<TSource,TKey,TResult>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TKey,IEnumerable<TSource>,TResult> resultSelector);

  /// <summary>Groups in parallel the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. The keys are compared by using a specified comparer.</summary>
  /// <param name="source">A sequence whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `resultSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence of groups.</returns>
  public static ParallelQuery<TResult> GroupBy<TSource,TKey,TResult>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TKey,IEnumerable<TSource>,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Groups in parallel the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. The elements of each group are projected by using a specified function.</summary>
  /// <param name="source">A sequence whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an IGrouping&lt;TKey, TElement&gt;.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` or `resultSelector` is `null` (`Nothing` in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  public static ParallelQuery<TResult> GroupBy<TSource,TKey,TElement,TResult>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, Func<TKey,IEnumerable<TElement>,TResult> resultSelector);

  /// <summary>Groups the elements of a sequence according to a specified key selector function and creates a result value from each group and its key. Key values are compared by using a specified comparer, and the elements of each group are projected by using a specified function.</summary>
  /// <param name="source">A sequence whose elements to group.</param>
  /// <param name="keySelector">A function to extract the key for each element.</param>
  /// <param name="elementSelector">A function to map each source element to an element in an IGrouping{Key, TElement}.</param>
  /// <param name="resultSelector">A function to create a result value from each group.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` or `resultSelector` is `null` (`Nothing` in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence of elements of type `TResult` where each element represents a projection over a group and its key.</returns>
  public static ParallelQuery<TResult> GroupBy<TSource,TKey,TElement,TResult>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, Func<TKey,IEnumerable<TElement>,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>This GroupJoin overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="outer">This parameter is not used.</param>
  /// <param name="inner">This parameter is not used.</param>
  /// <param name="outerKeySelector">This parameter is not used.</param>
  /// <param name="innerKeySelector">This parameter is not used.</param>
  /// <param name="resultSelector">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(ParallelQuery<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,IEnumerable<TInner>,TResult> resultSelector);

  /// <summary>This GroupJoin overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="outer">This parameter is not used.</param>
  /// <param name="inner">This parameter is not used.</param>
  /// <param name="outerKeySelector">This parameter is not used.</param>
  /// <param name="innerKeySelector">This parameter is not used.</param>
  /// <param name="resultSelector">This parameter is not used.</param>
  /// <param name="comparer">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(ParallelQuery<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,IEnumerable<TInner>,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Correlates in parallel the elements of two sequences based on equality of keys and groups the results. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null` (`Nothing` in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that has elements of type `TResult` that are obtained by performing a grouped join on two sequences.</returns>
  public static ParallelQuery<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(ParallelQuery<TOuter> outer, ParallelQuery<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,IEnumerable<TInner>,TResult> resultSelector);

  /// <summary>Correlates in parallel the elements of two sequences based on key equality and groups the results. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null` (`Nothing` in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that has elements of type `TResult` that are obtained by performing a grouped join on two sequences.</returns>
  public static ParallelQuery<TResult> GroupJoin<TOuter,TInner,TKey,TResult>(ParallelQuery<TOuter> outer, ParallelQuery<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,IEnumerable<TInner>,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>This Intersect overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TSource> Intersect<TSource>(ParallelQuery<TSource> first, IEnumerable<TSource> second);

  /// <summary>This Intersect overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <param name="comparer">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TSource> Intersect<TSource>(ParallelQuery<TSource> first, IEnumerable<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Produces the set intersection of two parallel sequences by using the default equality comparer to compare values.</summary>
  /// <param name="first">A sequence whose distinct elements that also appear in `second` will be returned.</param>
  /// <param name="second">A sequence whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  public static ParallelQuery<TSource> Intersect<TSource>(ParallelQuery<TSource> first, ParallelQuery<TSource> second);

  /// <summary>Produces the set intersection of two parallel sequences by using the specified IEqualityComparer{T} to compare values.</summary>
  /// <param name="first">A sequence whose distinct elements that also appear in `second` will be returned.</param>
  /// <param name="second">A sequence whose distinct elements that also appear in the first sequence will be returned.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the elements that form the set intersection of two sequences.</returns>
  public static ParallelQuery<TSource> Intersect<TSource>(ParallelQuery<TSource> first, ParallelQuery<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>This Join overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when invoked.</summary>
  /// <param name="outer">This parameter is not used.</param>
  /// <param name="inner">This parameter is not used.</param>
  /// <param name="outerKeySelector">This parameter is not used.</param>
  /// <param name="innerKeySelector">This parameter is not used.</param>
  /// <param name="resultSelector">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TResult> Join<TOuter,TInner,TKey,TResult>(ParallelQuery<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector);

  /// <summary>This Join overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when invoked.</summary>
  /// <param name="outer">This parameter is not used.</param>
  /// <param name="inner">This parameter is not used.</param>
  /// <param name="outerKeySelector">This parameter is not used.</param>
  /// <param name="innerKeySelector">This parameter is not used.</param>
  /// <param name="resultSelector">This parameter is not used.</param>
  /// <param name="comparer">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TResult> Join<TOuter,TInner,TKey,TResult>(ParallelQuery<TOuter> outer, IEnumerable<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Correlates in parallel the elements of two sequences based on matching keys. The default equality comparer is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null` (`Nothing` in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that has elements of type `TResult` that are obtained by performing an inner join on two sequences.</returns>
  public static ParallelQuery<TResult> Join<TOuter,TInner,TKey,TResult>(ParallelQuery<TOuter> outer, ParallelQuery<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector);

  /// <summary>Correlates in parallel the elements of two sequences based on matching keys. A specified `System.Collections.Generic.IEqualityComparer` is used to compare keys.</summary>
  /// <param name="outer">The first sequence to join.</param>
  /// <param name="inner">The sequence to join to the first sequence.</param>
  /// <param name="outerKeySelector">A function to extract the join key from each element of the first sequence.</param>
  /// <param name="innerKeySelector">A function to extract the join key from each element of the second sequence.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to hash and compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`outer` or `inner` or `outerKeySelector` or `innerKeySelector` or `resultSelector` is `null` (`Nothing` in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that has elements of type `TResult` that are obtained by performing an inner join on two sequences.</returns>
  public static ParallelQuery<TResult> Join<TOuter,TInner,TKey,TResult>(ParallelQuery<TOuter> outer, ParallelQuery<TInner> inner, Func<TOuter,TKey> outerKeySelector, Func<TInner,TKey> innerKeySelector, Func<TOuter,TInner,TResult> resultSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Returns the last element of a parallel sequence, or a default value if the sequence contains no elements.</summary>
  /// <param name="source">The sequence to return an element from.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>default() if the source sequence is empty; otherwise, the last element in the sequence.</returns>
  public static TSource LastOrDefault<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns the last element of a parallel sequence that satisfies a condition, or a default value if no such element is found.</summary>
  /// <param name="source">The sequence to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>default() if the sequence is empty or if no elements pass the test in the predicate function; otherwise, the last element that passes the test in the predicate function.</returns>
  public static TSource LastOrDefault<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the last element of a parallel sequence.</summary>
  /// <param name="source">The sequence to return the last element from.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The value at the last position in the source sequence.</returns>
  public static TSource Last<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns the last element of a parallel sequence that satisfies a specified condition.</summary>
  /// <param name="source">The sequence to return an element from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">No element in `source` satisfies the condition in `predicate`.</exception>
  /// <returns>The last element in the sequence that passes the test in the specified predicate function.</returns>
  public static TSource Last<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns an Int64 that represents the total number of elements in a parallel sequence.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The number of elements in source is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.OverflowException">The computed result is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>The number of elements in the input sequence.</returns>
  public static long LongCount<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns an Int64 that represents how many elements in a parallel sequence satisfy a condition.</summary>
  /// <param name="source">A sequence that contains elements to be counted.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The number of elements in source is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.OverflowException">The computed result is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A number that represents how many elements in the sequence satisfy the condition in the predicate function.</returns>
  public static long LongCount<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static decimal Max(ParallelQuery<decimal> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static double Max(ParallelQuery<double> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static int Max(ParallelQuery<int> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static long Max(ParallelQuery<long> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<decimal> Max(ParallelQuery<Nullable<decimal>> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<double> Max(ParallelQuery<Nullable<double>> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<int> Max(ParallelQuery<Nullable<int>> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<long> Max(ParallelQuery<Nullable<long>> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<float> Max(ParallelQuery<Nullable<float>> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static float Max(ParallelQuery<float> source);

  /// <summary>Returns the maximum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static TSource Max<TSource>(ParallelQuery<TSource> source);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static decimal Max<TSource>(ParallelQuery<TSource> source, Func<TSource,decimal> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static double Max<TSource>(ParallelQuery<TSource> source, Func<TSource,double> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static int Max<TSource>(ParallelQuery<TSource> source, Func<TSource,int> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static long Max<TSource>(ParallelQuery<TSource> source, Func<TSource,long> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<decimal> Max<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<decimal>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<double> Max<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<double>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<int> Max<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<int>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<long> Max<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<long>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static Nullable<float> Max<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<float>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static float Max<TSource>(ParallelQuery<TSource> source, Func<TSource,float> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the maximum value.</summary>
  /// <param name="source">A sequence of values to determine the maximum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The maximum value in the sequence.</returns>
  public static TResult Max<TSource,TResult>(ParallelQuery<TSource> source, Func<TSource,TResult> selector);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static decimal Min(ParallelQuery<decimal> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static double Min(ParallelQuery<double> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static int Min(ParallelQuery<int> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static long Min(ParallelQuery<long> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<decimal> Min(ParallelQuery<Nullable<decimal>> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<double> Min(ParallelQuery<Nullable<double>> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<int> Min(ParallelQuery<Nullable<int>> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<long> Min(ParallelQuery<Nullable<long>> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<float> Min(ParallelQuery<Nullable<float>> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static float Min(ParallelQuery<float> source);

  /// <summary>Returns the minimum value in a parallel sequence of values.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static TSource Min<TSource>(ParallelQuery<TSource> source);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static decimal Min<TSource>(ParallelQuery<TSource> source, Func<TSource,decimal> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static double Min<TSource>(ParallelQuery<TSource> source, Func<TSource,double> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static int Min<TSource>(ParallelQuery<TSource> source, Func<TSource,int> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static long Min<TSource>(ParallelQuery<TSource> source, Func<TSource,long> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<decimal> Min<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<decimal>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<double> Min<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<double>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<int> Min<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<int>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<long> Min<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<long>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static Nullable<float> Min<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<float>> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static float Min<TSource>(ParallelQuery<TSource> source, Func<TSource,float> selector);

  /// <summary>Invokes in parallel a transform function on each element of a sequence and returns the minimum value.</summary>
  /// <param name="source">A sequence of values to determine the minimum value of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` contains no elements and `TSource` is a non-nullable value type.</exception>
  /// <returns>The minimum value in the sequence.</returns>
  public static TResult Min<TSource,TResult>(ParallelQuery<TSource> source, Func<TSource,TResult> selector);

  /// <summary>Filters the elements of a ParallelQuery based on a specified type.</summary>
  /// <param name="source">The sequence with elements to filter.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains elements from the input sequence filtered by type.</returns>
  public static ParallelQuery<TResult> OfType<TResult>(ParallelQuery source);

  /// <summary>Sorts in parallel the elements of a sequence in descending order according to a key.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>An OrderedParallelQuery{TSource} whose elements are sorted descending according to a key.</returns>
  public static OrderedParallelQuery<TSource> OrderByDescending<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Sorts the elements of a sequence in descending order by using a specified comparer.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An IComparer{TKey} to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>An OrderedParallelQuery{TSource} whose elements are sorted descending according to a key.</returns>
  public static OrderedParallelQuery<TSource> OrderByDescending<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Sorts in parallel the elements of a sequence in ascending order according to a key.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>An OrderedParallelQuery{TSource} whose elements are sorted according to a key.</returns>
  public static OrderedParallelQuery<TSource> OrderBy<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Sorts in parallel the elements of a sequence in ascending order by using a specified comparer.</summary>
  /// <param name="source">A sequence of values to order.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An IComparer{TKey} to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>An OrderedParallelQuery{TSource} whose elements are sorted according to a key.</returns>
  public static OrderedParallelQuery<TSource> OrderBy<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Generates a parallel sequence of integral numbers within a specified range.</summary>
  /// <param name="start">The value of the first integer in the sequence.</param>
  /// <param name="count">The number of sequential integers to generate.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than 0 -or- `start` + `count` - 1 is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>An IEnumerable&lt;Int32&gt; in C# or IEnumerable(Of Int32) in Visual Basic that contains a range of sequential integral numbers.</returns>
  public static ParallelQuery<int> Range(int start, int count);

  /// <summary>Generates a parallel sequence that contains one repeated value.</summary>
  /// <param name="element">The value to be repeated.</param>
  /// <param name="count">The number of times to repeat the value in the generated sequence.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`count` is less than 0.</exception>
  /// <returns>A sequence that contains a repeated value.</returns>
  public static ParallelQuery<TResult> Repeat<TResult>(TResult element, int count);

  /// <summary>Inverts the order of the elements in a parallel sequence.</summary>
  /// <param name="source">A sequence of values to reverse.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence whose elements correspond to those of the input sequence in reverse order.</returns>
  public static ParallelQuery<TSource> Reverse<TSource>(ParallelQuery<TSource> source);

  /// <summary>Projects in parallel each element of a sequence to an `System.Collections.Generic.IEnumerable` and flattens the resulting sequences into one sequence.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence whose elements are the result of invoking the one-to-many transform function on each element of the input sequence.</returns>
  public static ParallelQuery<TResult> SelectMany<TSource,TResult>(ParallelQuery<TSource> source, Func<TSource,IEnumerable<TResult>> selector);

  /// <summary>Projects in parallel each element of a sequence to an `System.Collections.Generic.IEnumerable`, and flattens the resulting sequences into one sequence. The index of each source element is used in the projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.OverflowException">More than `System.Int32.MaxValue` elements are enumerated by the query.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence whose elements are the result of invoking the one-to-many transform function on each element of the input sequence.</returns>
  public static ParallelQuery<TResult> SelectMany<TSource,TResult>(ParallelQuery<TSource> source, Func<TSource,int,IEnumerable<TResult>> selector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, flattens the resulting sequences into one sequence, and invokes a result selector function on each element therein.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each source element; the second parameter of the function represents the index of the source element.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `collectionSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.OverflowException">More than `System.Int32.MaxValue` elements are enumerated by the query.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of `source` based on the index supplied to `collectionSelector`, and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  public static ParallelQuery<TResult> SelectMany<TSource,TCollection,TResult>(ParallelQuery<TSource> source, Func<TSource,IEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,TResult> resultSelector);

  /// <summary>Projects each element of a sequence to an `System.Collections.Generic.IEnumerable`, flattens the resulting sequences into one sequence, and invokes a result selector function on each element therein. The index of each source element is used in the intermediate projected form of that element.</summary>
  /// <param name="source">A sequence of values to project.</param>
  /// <param name="collectionSelector">A transform function to apply to each source element; the second parameter of the function represents the index of the source element.</param>
  /// <param name="resultSelector">A function to create a result element from an element from the first sequence and a collection of matching elements from the second sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `collectionSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.OverflowException">More than `System.Int32.MaxValue` elements are enumerated by the query.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence whose elements are the result of invoking the one-to-many transform function `collectionSelector` on each element of `source` based on the index supplied to `collectionSelector`, and then mapping each of those sequence elements and their corresponding source element to a result element.</returns>
  public static ParallelQuery<TResult> SelectMany<TSource,TCollection,TResult>(ParallelQuery<TSource> source, Func<TSource,int,IEnumerable<TCollection>> collectionSelector, Func<TSource,TCollection,TResult> resultSelector);

  /// <summary>Projects in parallel each element of a sequence into a new form by incorporating the element's index.</summary>
  /// <param name="source">A sequence of values to invoke a transform function on.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.OverflowException">More than `System.Int32.MaxValue` elements are enumerated by the query. This condition might occur in streaming scenarios.</exception>
  /// <returns>A sequence whose elements are the result of invoking the transform function on each element of `source`, based on the index supplied to `selector`.</returns>
  public static ParallelQuery<TResult> Select<TSource,TResult>(ParallelQuery<TSource> source, Func<TSource,int,TResult> selector);

  /// <summary>Projects in parallel each element of a sequence into a new form.</summary>
  /// <param name="source">A sequence of values to invoke a transform function on.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence whose elements are the result of invoking the transform function on each element of `source`.</returns>
  public static ParallelQuery<TResult> Select<TSource,TResult>(ParallelQuery<TSource> source, Func<TSource,TResult> selector);

  /// <summary>This SequenceEqual overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">Thrown every time this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static bool SequenceEqual<TSource>(ParallelQuery<TSource> first, IEnumerable<TSource> second);

  /// <summary>This SequenceEqual overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <param name="comparer">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">Thrown every time this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static bool SequenceEqual<TSource>(ParallelQuery<TSource> first, IEnumerable<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Determines whether two parallel sequences are equal by comparing the elements by using the default equality comparer for their type.</summary>
  /// <param name="first">A sequence to compare to second.</param>
  /// <param name="second">A sequence to compare to the first input sequence.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>`true` if the two source sequences are of equal length and their corresponding elements are equal according to the default equality comparer for their type; otherwise, `false`.</returns>
  public static bool SequenceEqual<TSource>(ParallelQuery<TSource> first, ParallelQuery<TSource> second);

  /// <summary>Determines whether two parallel sequences are equal by comparing their elements by using a specified IEqualityComparer{T}.</summary>
  /// <param name="first">A sequence to compare to `second`.</param>
  /// <param name="second">A sequence to compare to the first input sequence.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to use to compare elements.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>`true` if the two source sequences are of equal length and their corresponding elements are equal according to the default equality comparer for their type; otherwise, `false`.</returns>
  public static bool SequenceEqual<TSource>(ParallelQuery<TSource> first, ParallelQuery<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Returns the only element of a parallel sequence, or a default value if the sequence is empty; this method throws an exception if there is more than one element in the sequence.</summary>
  /// <param name="source">The sequence to return the single element of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` has more than one element.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The single element of the input sequence, or default() if the sequence contains no elements.</returns>
  public static TSource SingleOrDefault<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns the only element of a parallel sequence that satisfies a specified condition or a default value if no such element exists; this method throws an exception if more than one element satisfies the condition.</summary>
  /// <param name="source">The sequence to return the single element of.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">`source` is empty or multiple elements are returned.</exception>
  /// <returns>The single element of the input sequence that satisfies the condition, or default() if no such element is found.</returns>
  public static TSource SingleOrDefault<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns the only element of a parallel sequence, and throws an exception if there is not exactly one element in the sequence.</summary>
  /// <param name="source">The sequence to return the single element of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">The input sequence contains more than one element. -or- The input sequence is empty.</exception>
  /// <returns>The single element of the input sequence.</returns>
  public static TSource Single<TSource>(ParallelQuery<TSource> source);

  /// <summary>Returns the only element of a parallel sequence that satisfies a specified condition, and throws an exception if more than one such element exists.</summary>
  /// <param name="source">The sequence to return the single element of.</param>
  /// <param name="predicate">A function to test an element for a condition.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <exception cref="T:System.InvalidOperationException">No element satisfies the condition in `predicate`. -or- More than one element satisfies the condition in `predicate`.</exception>
  /// <returns>The single element of the input sequence that satisfies a condition.</returns>
  public static TSource Single<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Bypasses elements in a parallel sequence as long as a specified condition is true and then returns the remaining elements.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the elements from the input sequence starting at the first element in the linear series that does not pass the test specified by predicate.</returns>
  public static ParallelQuery<TSource> SkipWhile<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Bypasses elements in a parallel sequence as long as a specified condition is true and then returns the remaining elements. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="predicate">A function to test each source element for a condition; the second parameter of the function represents the index of the source element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.OverflowException">More than `System.Int32.MaxValue` elements are enumerated by the query.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the elements from the input sequence starting at the first element in the linear series that does not pass the test specified by predicate.</returns>
  public static ParallelQuery<TSource> SkipWhile<TSource>(ParallelQuery<TSource> source, Func<TSource,int,bool> predicate);

  /// <summary>Bypasses a specified number of elements in a parallel sequence and then returns the remaining elements.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="count">The number of elements to skip before returning the remaining elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.OverflowException">Count is greater than `System.Int32.MaxValue`</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the elements that occur after the specified index in the input sequence.</returns>
  public static ParallelQuery<TSource> Skip<TSource>(ParallelQuery<TSource> source, int count);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Decimal.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static decimal Sum(ParallelQuery<decimal> source);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Double.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static double Sum(ParallelQuery<double> source);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static int Sum(ParallelQuery<int> source);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Int64.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static long Sum(ParallelQuery<long> source);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Decimal.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<decimal> Sum(ParallelQuery<Nullable<decimal>> source);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Double.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<double> Sum(ParallelQuery<Nullable<double>> source);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<int> Sum(ParallelQuery<Nullable<int>> source);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Int64.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<long> Sum(ParallelQuery<Nullable<long>> source);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Single.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<float> Sum(ParallelQuery<Nullable<float>> source);

  /// <summary>Computes in parallel the sum of a sequence of values.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Single.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static float Sum(ParallelQuery<float> source);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Decimal.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static decimal Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,decimal> selector);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Double.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static double Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,double> selector);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static int Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,int> selector);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Int64.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static long Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,long> selector);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Decimal.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<decimal> Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<decimal>> selector);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Double.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<double> Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<double>> selector);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Int32.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<int> Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<int>> selector);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Int64.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<long> Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<long>> selector);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Single.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static Nullable<float> Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,Nullable<float>> selector);

  /// <summary>Computes in parallel the sum of the sequence of values that are obtained by invoking a transform function on each element of the input sequence.</summary>
  /// <param name="source">A sequence of values to calculate the sum of.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `selector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">The sum is larger than `System.Single.MaxValue`. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>The sum of the projected values in the sequence.</returns>
  public static float Sum<TSource>(ParallelQuery<TSource> source, Func<TSource,float> selector);

  /// <summary>Returns elements from a parallel sequence as long as a specified condition is true.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the elements from the input sequence that occur before the element at which the test no longer passes.</returns>
  public static ParallelQuery<TSource> TakeWhile<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Returns elements from a parallel sequence as long as a specified condition is true. The element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="predicate">A function to test each source element for a condition; the second parameter of the function represents the index of the source element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.OverflowException">More than `System.Int32.MaxValue` elements are enumerated by this query.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains elements from the input sequence that occur before the element at which the test no longer passes.</returns>
  public static ParallelQuery<TSource> TakeWhile<TSource>(ParallelQuery<TSource> source, Func<TSource,int,bool> predicate);

  /// <summary>Returns a specified number of contiguous elements from the start of a parallel sequence.</summary>
  /// <param name="source">The sequence to return elements from.</param>
  /// <param name="count">The number of elements to return.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the specified number of elements from the start of the input sequence.</returns>
  public static ParallelQuery<TSource> Take<TSource>(ParallelQuery<TSource> source, int count);

  /// <summary>Performs in parallel a subsequent ordering of the elements in a sequence in descending order, according to a key.</summary>
  /// <param name="source">An OrderedParallelQuery{TSource} that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence whose elements are sorted descending according to a key.</returns>
  public static OrderedParallelQuery<TSource> ThenByDescending<TSource,TKey>(OrderedParallelQuery<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Performs in parallel a subsequent ordering of the elements in a sequence in descending order by using a specified comparer.</summary>
  /// <param name="source">An OrderedParallelQuery{TSource} that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An IComparer{TKey} to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence whose elements are sorted descending according to a key.</returns>
  public static OrderedParallelQuery<TSource> ThenByDescending<TSource,TKey>(OrderedParallelQuery<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Performs in parallel a subsequent ordering of the elements in a sequence in ascending order according to a key.</summary>
  /// <param name="source">An OrderedParallelQuery{TSource} that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>An OrderedParallelQuery{TSource} whose elements are sorted according to a key.</returns>
  public static OrderedParallelQuery<TSource> ThenBy<TSource,TKey>(OrderedParallelQuery<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Performs in parallel a subsequent ordering of the elements in a sequence in ascending order by using a specified comparer.</summary>
  /// <param name="source">An OrderedParallelQuery{TSource} that contains elements to sort.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An IComparer{TKey} to compare keys.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>An OrderedParallelQuery{TSource} whose elements are sorted according to a key.</returns>
  public static OrderedParallelQuery<TSource> ThenBy<TSource,TKey>(OrderedParallelQuery<TSource> source, Func<TSource,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Creates an array from a `System.Linq.ParallelQuery`.</summary>
  /// <param name="source">A sequence to create an array from.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>An array that contains the elements from the input sequence.</returns>
  public static TSource[] ToArray<TSource>(ParallelQuery<TSource> source);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from a `System.Linq.ParallelQuery` according to a specified key selector function.</summary>
  /// <param name="source">A sequence to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">`keySelector` produces a key that is a null reference (Nothing in Visual Basic). -or- `keySelector` produces duplicate keys for two elements. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains keys and values.</returns>
  public static Dictionary<TKey,TSource> ToDictionary<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from a `System.Linq.ParallelQuery` according to a specified key selector function and key comparer.</summary>
  /// <param name="source">A sequence to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">`keySelector` produces a key that is a null reference (Nothing in Visual Basic). -or- `keySelector` produces duplicate keys for two elements. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains keys and values.</returns>
  public static Dictionary<TKey,TSource> ToDictionary<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from a `System.Linq.ParallelQuery` according to specified key selector and element selector functions.</summary>
  /// <param name="source">A sequence to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">`keySelector` produces a key that is a null reference (Nothing in Visual Basic). -or- `keySelector` produces duplicate keys for two elements. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains values of type `TElement` selected from the input sequence.</returns>
  public static Dictionary<TKey,TElement> ToDictionary<TSource,TKey,TElement>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector);

  /// <summary>Creates a `System.Collections.Generic.Dictionary` from a `System.Linq.ParallelQuery` according to a specified key selector function, a comparer, and an element selector function.</summary>
  /// <param name="source">A sequence to create a `System.Collections.Generic.Dictionary` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">`keySelector` produces a key that is a null reference (Nothing in Visual Basic). -or- `keySelector` produces duplicate keys for two elements. -or- One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A `System.Collections.Generic.Dictionary` that contains values of type `TElement` selected from the input sequence.</returns>
  public static Dictionary<TKey,TElement> ToDictionary<TSource,TKey,TElement>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer);

  /// <summary>Creates a `System.Collections.Generic.List` from an `System.Linq.ParallelQuery`.</summary>
  /// <param name="source">A sequence to create a `System.Collections.Generic.List` from.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A `System.Collections.Generic.List` that contains elements from the input sequence.</returns>
  public static List<TSource> ToList<TSource>(ParallelQuery<TSource> source);

  /// <summary>Creates an `System.Linq.ILookup` from a `System.Linq.ParallelQuery` according to a specified key selector function.</summary>
  /// <param name="source">The sequence to create a `System.Linq.ILookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A `System.Linq.ILookup` that contains keys and values.</returns>
  public static ILookup<TKey,TSource> ToLookup<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector);

  /// <summary>Creates an `System.Linq.ILookup` from a `System.Linq.ParallelQuery` according to a specified key selector function and key comparer.</summary>
  /// <param name="source">The sequence to create a `System.Linq.ILookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A `System.Linq.ILookup` that contains keys and values.</returns>
  public static ILookup<TKey,TSource> ToLookup<TSource,TKey>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, IEqualityComparer<TKey> comparer);

  /// <summary>Creates an `System.Linq.ILookup` from a `System.Linq.ParallelQuery` according to specified key selector and element selector functions.</summary>
  /// <param name="source">The sequence to create a `System.Linq.ILookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A `System.Linq.ILookup` that contains values of type `TElement` selected from the input sequence.</returns>
  public static ILookup<TKey,TElement> ToLookup<TSource,TKey,TElement>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector);

  /// <summary>Creates an `System.Linq.ILookup` from a `System.Linq.ParallelQuery` according to a specified key selector function, a comparer and an element selector function.</summary>
  /// <param name="source">The sequence to create a `System.Linq.ILookup` from.</param>
  /// <param name="keySelector">A function to extract a key from each element.</param>
  /// <param name="elementSelector">A transform function to produce a result element value from each element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare keys.</param>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` or `keySelector` or `elementSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A Lookup&lt;(Of &lt;(TKey, TElement&gt;)&gt;) that contains values of type TElement selected from the input sequence.</returns>
  public static ILookup<TKey,TElement> ToLookup<TSource,TKey,TElement>(ParallelQuery<TSource> source, Func<TSource,TKey> keySelector, Func<TSource,TElement> elementSelector, IEqualityComparer<TKey> comparer);

  /// <summary>This Union overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TSource> Union<TSource>(ParallelQuery<TSource> first, IEnumerable<TSource> second);

  /// <summary>This Union overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when called.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <param name="comparer">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TSource> Union<TSource>(ParallelQuery<TSource> first, IEnumerable<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Produces the set union of two parallel sequences by using the default equality comparer.</summary>
  /// <param name="first">A sequence whose distinct elements form the first set for the union.</param>
  /// <param name="second">A sequence whose distinct elements form the second set for the union.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the elements from both input sequences, excluding duplicates.</returns>
  public static ParallelQuery<TSource> Union<TSource>(ParallelQuery<TSource> first, ParallelQuery<TSource> second);

  /// <summary>Produces the set union of two parallel sequences by using a specified IEqualityComparer{T}.</summary>
  /// <param name="first">A sequence whose distinct elements form the first set for the union.</param>
  /// <param name="second">A sequence whose distinct elements form the second set for the union.</param>
  /// <param name="comparer">An `System.Collections.Generic.IEqualityComparer` to compare values.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains the elements from both input sequences, excluding duplicates.</returns>
  public static ParallelQuery<TSource> Union<TSource>(ParallelQuery<TSource> first, ParallelQuery<TSource> second, IEqualityComparer<TSource> comparer);

  /// <summary>Filters in parallel a sequence of values based on a predicate.</summary>
  /// <param name="source">A sequence to filter.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains elements from the input sequence that satisfy the condition.</returns>
  public static ParallelQuery<TSource> Where<TSource>(ParallelQuery<TSource> source, Func<TSource,bool> predicate);

  /// <summary>Filters in parallel a sequence of values based on a predicate. Each element's index is used in the logic of the predicate function.</summary>
  /// <param name="source">A sequence to filter.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `predicate` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.OverflowException">More than `System.Int32.MaxValue` elements are enumerated by the query.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that contains elements from the input sequence that satisfy the condition.</returns>
  public static ParallelQuery<TSource> Where<TSource>(ParallelQuery<TSource> source, Func<TSource,int,bool> predicate);

  /// <summary>Sets the `System.Threading.CancellationToken` to associate with the query.</summary>
  /// <param name="source">A ParallelQuery on which to set the option.</param>
  /// <param name="cancellationToken">A cancellation token.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `cancellationToken` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)` is used multiple times in the query.</exception>
  /// <returns>A ParallelQuery representing the same query as `source`, but with the registered cancellation token.</returns>
  public static ParallelQuery<TSource> WithCancellation<TSource>(ParallelQuery<TSource> source, CancellationToken cancellationToken);

  /// <summary>Sets the degree of parallelism to use in a query. Degree of parallelism is the maximum number of concurrently executing tasks that will be used to process the query.</summary>
  /// <param name="source">A ParallelQuery on which to set the limit on the degrees of parallelism.</param>
  /// <param name="degreeOfParallelism">The degree of parallelism for the query.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`degreeOfParallelism` is less than 1 or greater than 512.</exception>
  /// <exception cref="T:System.InvalidOperationException">WithDegreeOfParallelism is used multiple times in the query.</exception>
  /// <returns>ParallelQuery representing the same query as source, with the limit on the degrees of parallelism set.</returns>
  public static ParallelQuery<TSource> WithDegreeOfParallelism<TSource>(ParallelQuery<TSource> source, int degreeOfParallelism);

  /// <summary>Sets the execution mode of the query.</summary>
  /// <param name="source">A ParallelQuery on which to set the option.</param>
  /// <param name="executionMode">The mode in which to execute the query.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentException">`executionMode` is not a valid `System.Linq.ParallelExecutionMode` value.</exception>
  /// <exception cref="T:System.InvalidOperationException">WithExecutionMode is used multiple times in the query.</exception>
  /// <returns>ParallelQuery representing the same query as source, but with the registered execution mode.</returns>
  public static ParallelQuery<TSource> WithExecutionMode<TSource>(ParallelQuery<TSource> source, ParallelExecutionMode executionMode);

  /// <summary>Sets the merge options for this query, which specify how the query will buffer output.</summary>
  /// <param name="source">A ParallelQuery on which to set the option.</param>
  /// <param name="mergeOptions">The merge options to set for this query.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentException">`mergeOptions` is not a valid `System.Linq.ParallelMergeOptions` value.</exception>
  /// <exception cref="T:System.InvalidOperationException">`mergeOptions` is used multiple times in the query.</exception>
  /// <returns>ParallelQuery representing the same query as source, but with the registered merge options.</returns>
  public static ParallelQuery<TSource> WithMergeOptions<TSource>(ParallelQuery<TSource> source, ParallelMergeOptions mergeOptions);

  /// <summary>This Zip overload should never be called. This method is marked as obsolete and always throws `System.NotSupportedException` when invoked.</summary>
  /// <param name="first">This parameter is not used.</param>
  /// <param name="second">This parameter is not used.</param>
  /// <param name="resultSelector">This parameter is not used.</param>
  /// <exception cref="T:System.NotSupportedException">The exception that occurs when this method is called.</exception>
  /// <returns>This overload always throws a `System.NotSupportedException`.</returns>
  public static ParallelQuery<TResult> Zip<TFirst,TSecond,TResult>(ParallelQuery<TFirst> first, IEnumerable<TSecond> second, Func<TFirst,TSecond,TResult> resultSelector);

  /// <summary>Merges in parallel two sequences by using the specified predicate function.</summary>
  /// <param name="first">The first sequence to zip.</param>
  /// <param name="second">The second sequence to zip.</param>
  /// <param name="resultSelector">A function to create a result element from two matching elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`first` or `second` or `resultSelector` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The query was canceled with the token passed in through `System.Linq.ParallelEnumerable.WithCancellation(System.Linq.ParallelQuery{},System.Threading.CancellationToken)`.</exception>
  /// <exception cref="T:System.AggregateException">One or more exceptions occurred during the evaluation of the query.</exception>
  /// <returns>A sequence that has elements of type `TResult` that are obtained by performing `resultSelector` pairwise on two sequences. If the sequence lengths are unequal, this truncates to the length of the shorter sequence.</returns>
  public static ParallelQuery<TResult> Zip<TFirst,TSecond,TResult>(ParallelQuery<TFirst> first, ParallelQuery<TSecond> second, Func<TFirst,TSecond,TResult> resultSelector);
}
