using System.Threading.Tasks;

/// <summary>Provides support for parallel loops and regions.</summary>
public class Parallel {

  /// <summary>Executes a `for` loop in which iterations may run in parallel and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For(int fromInclusive, int toExclusive, Action<int,ParallelLoopState> body);

  /// <summary>Executes a `for` loop in which iterations may run in parallel.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For(int fromInclusive, int toExclusive, Action<int> body);

  /// <summary>Executes a `for` loop in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`. -or- The `parallelOptions` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For(int fromInclusive, int toExclusive, ParallelOptions parallelOptions, Action<int,ParallelLoopState> body);

  /// <summary>Executes a `for` loop in which iterations may run in parallel and loop options can be configured.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`. -or- The `parallelOptions` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For(int fromInclusive, int toExclusive, ParallelOptions parallelOptions, Action<int> body);

  /// <summary>Executes a `for` loop with 64-bit indexes in which iterations may run in parallel and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A `System.Threading.Tasks.ParallelLoopResult` structure that contains information on what portion of the loop completed.</returns>
  public static ParallelLoopResult For(long fromInclusive, long toExclusive, Action<long,ParallelLoopState> body);

  /// <summary>Executes a `for` loop with 64-bit indexes in which iterations may run in parallel.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For(long fromInclusive, long toExclusive, Action<long> body);

  /// <summary>Executes a `for` loop with 64-bit indexes in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`. -or- The `parallelOptions` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For(long fromInclusive, long toExclusive, ParallelOptions parallelOptions, Action<long,ParallelLoopState> body);

  /// <summary>Executes a `for` loop with 64-bit indexes in which iterations may run in parallel and loop options can be configured.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`. -or- The `parallelOptions` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For(long fromInclusive, long toExclusive, ParallelOptions parallelOptions, Action<long> body);

  /// <summary>Executes a for loop in which iterations may run in parallel.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="body">An asynchronous delegate that is invoked once per element in the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`.</exception>
  /// <returns>A task that represents the entire for each operation.</returns>
  public static Task ForAsync<T>(T fromInclusive, T toExclusive, Func<T,CancellationToken,ValueTask> body);

  /// <summary>Executes a for loop in which iterations may run in parallel.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="cancellationToken">A cancellation token that may be used to cancel the for each operation.</param>
  /// <param name="body">An asynchronous delegate that is invoked once per element in the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the entire for each operation.</returns>
  public static Task ForAsync<T>(T fromInclusive, T toExclusive, CancellationToken cancellationToken, Func<T,CancellationToken,ValueTask> body);

  /// <summary>Executes a for loop in which iterations may run in parallel.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">An asynchronous delegate that is invoked once per element in the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`.</exception>
  /// <returns>A task that represents the entire for each operation.</returns>
  public static Task ForAsync<T>(T fromInclusive, T toExclusive, ParallelOptions parallelOptions, Func<T,CancellationToken,ValueTask> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on a `System.Collections.Concurrent.OrderablePartitioner` in which iterations may run in parallel and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">The orderable partitioner that contains the original data source.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source` orderable partitioner returns `false`. -or- The `System.Collections.Concurrent.OrderablePartitioner.KeysNormalized` property in the source orderable partitioner returns `false`. -or- Any methods in the source orderable partitioner return `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception thrown from one of the specified delegates.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(OrderablePartitioner<TSource> source, Action<TSource,ParallelLoopState,long> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on a `System.Collections.Concurrent.OrderablePartitioner` in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">The orderable partitioner that contains the original data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled</exception>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source` orderable partitioner returns `false`. -or- The `System.Collections.Concurrent.OrderablePartitioner.KeysNormalized` property in the `source` orderable partitioner returns `false`. -or- The exception that is thrown when any methods in the `source` orderable partitioner return `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that is thrown to contain an exception thrown from one of the specified delegates.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(OrderablePartitioner<TSource> source, ParallelOptions parallelOptions, Action<TSource,ParallelLoopState,long> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on a `System.Collections.Concurrent.Partitioner` in which iterations may run in parallel, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">The partitioner that contains the original data source.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source` partitioner returns `false`. -or- A method in the `source` partitioner returns `null`. -or- The `System.Collections.Concurrent.Partitioner.GetPartitions(System.Int32)` method in the `source` partitioner does not return the correct number of partitions.</exception>
  /// <exception cref="T:System.AggregateException">The exception that is thrown to contain an exception thrown from one of the specified delegates.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(Partitioner<TSource> source, Action<TSource,ParallelLoopState> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on a `System.Collections.Concurrent.Partitioner` in which iterations may run in parallel.</summary>
  /// <param name="source">The partitioner that contains the original data source.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source` partitioner returns `false`. -or- The exception that is thrown when any methods in the `source` partitioner return `null`. -or- The `System.Collections.Concurrent.Partitioner.GetPartitions(System.Int32)` method in the `source` partitioner does not return the correct number of partitions.</exception>
  /// <exception cref="T:System.AggregateException">The exception that is thrown to contain an exception thrown from one of the specified delegates.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(Partitioner<TSource> source, Action<TSource> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on a `System.Collections.Concurrent.Partitioner` in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">The partitioner that contains the original data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source` partitioner returns `false`. -or- The exception that is thrown when any methods in the `source` partitioner return `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that is thrown to contain an exception thrown from one of the specified delegates.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(Partitioner<TSource> source, ParallelOptions parallelOptions, Action<TSource,ParallelLoopState> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on a `System.Collections.Concurrent.Partitioner` in which iterations may run in parallel and loop options can be configured.</summary>
  /// <param name="source">The partitioner that contains the original data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source` partitioner returns `false`. -or- The exception that is thrown when any methods in the `source` partitioner return `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that is thrown to contain an exception thrown from one of the specified delegates.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(Partitioner<TSource> source, ParallelOptions parallelOptions, Action<TSource> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with 64-bit indexes on an `System.Collections.IEnumerable` in which iterations may run in parallel, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(IEnumerable<TSource> source, Action<TSource,ParallelLoopState,long> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on an `System.Collections.IEnumerable` in which iterations may run in parallel, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(IEnumerable<TSource> source, Action<TSource,ParallelLoopState> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on an `System.Collections.IEnumerable` in which iterations may run in parallel.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(IEnumerable<TSource> source, Action<TSource> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with 64-bit indexes on an `System.Collections.IEnumerable` in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled</exception>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(IEnumerable<TSource> source, ParallelOptions parallelOptions, Action<TSource,ParallelLoopState,long> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on an `System.Collections.IEnumerable` in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled</exception>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(IEnumerable<TSource> source, ParallelOptions parallelOptions, Action<TSource,ParallelLoopState> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation on an `System.Collections.IEnumerable` in which iterations may run in parallel and loop options can be configured.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled</exception>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource>(IEnumerable<TSource> source, ParallelOptions parallelOptions, Action<TSource> body);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with thread-local data on a `System.Collections.Concurrent.OrderablePartitioner` in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">The orderable partitioner that contains the original data source.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source``System.Collections.Concurrent.Partitioner` returns `false` or the partitioner returns `null` partitions.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource,TLocal>(OrderablePartitioner<TSource> source, Func<TLocal> localInit, Func<TSource,ParallelLoopState,long,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with 64-bit indexes and with thread-local data on a `System.Collections.Concurrent.OrderablePartitioner` in which iterations may run in parallel , loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">The orderable partitioner that contains the original data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`. -or- The `localInit` or `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source``System.Collections.Concurrent.Partitioner` returns `false` or the partitioner returns `null` partitions.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource,TLocal>(OrderablePartitioner<TSource> source, ParallelOptions parallelOptions, Func<TLocal> localInit, Func<TSource,ParallelLoopState,long,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with thread-local data on a `System.Collections.Concurrent.Partitioner` in which iterations may run in parallel and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">The partitioner that contains the original data source.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source``System.Collections.Concurrent.Partitioner` returns `false` or the partitioner returns `null` partitions.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource,TLocal>(Partitioner<TSource> source, Func<TLocal> localInit, Func<TSource,ParallelLoopState,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with thread-local data on a `System.Collections.Concurrent.Partitioner` in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">The partitioner that contains the original data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.Partitioner.SupportsDynamicPartitions` property in the `source``System.Collections.Concurrent.Partitioner` returns `false` or the partitioner returns `null` partitions.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource,TLocal>(Partitioner<TSource> source, ParallelOptions parallelOptions, Func<TLocal> localInit, Func<TSource,ParallelLoopState,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with thread-local data on an `System.Collections.IEnumerable` in which iterations may run in parallel and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource,TLocal>(IEnumerable<TSource> source, Func<TLocal> localInit, Func<TSource,ParallelLoopState,long,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with thread-local data on an `System.Collections.IEnumerable` in which iterations may run in parallel, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource,TLocal>(IEnumerable<TSource> source, Func<TLocal> localInit, Func<TSource,ParallelLoopState,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with thread-local data and 64-bit indexes on an `System.Collections.IEnumerable` in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource,TLocal>(IEnumerable<TSource> source, ParallelOptions parallelOptions, Func<TLocal> localInit, Func<TSource,ParallelLoopState,long,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `foreach` (`For Each` in Visual Basic) operation with thread-local data on an `System.Collections.IEnumerable` in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument is `null`. -or- The `parallelOptions` argument is `null`. -or- The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult ForEach<TSource,TLocal>(IEnumerable<TSource> source, ParallelOptions parallelOptions, Func<TLocal> localInit, Func<TSource,ParallelLoopState,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `for-each` operation on an `System.Collections.Generic.IEnumerable` in which iterations may run in parallel.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="body">An asynchronous delegate that is invoked once per element in the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `body` is `null`.</exception>
  /// <returns>A task that represents the entire `for-each` operation.</returns>
  public static Task ForEachAsync<TSource>(IEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask> body);

  /// <summary>Executes a `for-each` operation on an `System.Collections.Generic.IEnumerable` in which iterations may run in parallel.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="cancellationToken">A cancellation token that may be used to cancel the `for-each` operation.</param>
  /// <param name="body">An asynchronous delegate that is invoked once per element in the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `body` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the entire `for-each` operation.</returns>
  public static Task ForEachAsync<TSource>(IEnumerable<TSource> source, CancellationToken cancellationToken, Func<TSource,CancellationToken,ValueTask> body);

  /// <summary>Executes a `for-each` operation on an `System.Collections.Generic.IEnumerable` in which iterations may run in parallel.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">An asynchronous delegate that is invoked once per element in the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `body` is `null`.</exception>
  /// <returns>A task that represents the entire `for-each` operation.</returns>
  public static Task ForEachAsync<TSource>(IEnumerable<TSource> source, ParallelOptions parallelOptions, Func<TSource,CancellationToken,ValueTask> body);

  /// <summary>Executes a `for-each` operation on an `System.Collections.Generic.IEnumerable` in which iterations may run in parallel.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="body">An asynchronous delegate that is invoked once per element in the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `body` is `null`.</exception>
  /// <returns>A task that represents the entire `for-each` operation.</returns>
  public static Task ForEachAsync<TSource>(IAsyncEnumerable<TSource> source, Func<TSource,CancellationToken,ValueTask> body);

  /// <summary>Executes a `for-each` operation on an `System.Collections.Generic.IEnumerable` in which iterations may run in parallel.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="cancellationToken">A cancellation token that may be used to cancel the `for-each` operation.</param>
  /// <param name="body">An asynchronous delegate that is invoked once per element in the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `body` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the entire `for-each` operation.</returns>
  public static Task ForEachAsync<TSource>(IAsyncEnumerable<TSource> source, CancellationToken cancellationToken, Func<TSource,CancellationToken,ValueTask> body);

  /// <summary>Executes a `for-each` operation on an `System.Collections.Generic.IEnumerable` in which iterations may run in parallel.</summary>
  /// <param name="source">An enumerable data source.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="body">An asynchronous delegate that is invoked once per element in the data source.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `body` is `null`.</exception>
  /// <returns>A task that represents the entire `for-each` operation.</returns>
  public static Task ForEachAsync<TSource>(IAsyncEnumerable<TSource> source, ParallelOptions parallelOptions, Func<TSource,CancellationToken,ValueTask> body);

  /// <summary>Executes a `for` loop with thread-local data in which iterations may run in parallel, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For<TLocal>(int fromInclusive, int toExclusive, Func<TLocal> localInit, Func<int,ParallelLoopState,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `for` loop with thread-local data in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`. -or- The `parallelOptions` argument is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For<TLocal>(int fromInclusive, int toExclusive, ParallelOptions parallelOptions, Func<TLocal> localInit, Func<int,ParallelLoopState,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `for` loop with 64-bit indexes and thread-local data in which iterations may run in parallel, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each task.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For<TLocal>(long fromInclusive, long toExclusive, Func<TLocal> localInit, Func<long,ParallelLoopState,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes a `for` loop with 64-bit indexes and thread-local data in which iterations may run in parallel, loop options can be configured, and the state of the loop can be monitored and manipulated.</summary>
  /// <param name="fromInclusive">The start index, inclusive.</param>
  /// <param name="toExclusive">The end index, exclusive.</param>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="localInit">The function delegate that returns the initial state of the local data for each thread.</param>
  /// <param name="body">The delegate that is invoked once per iteration.</param>
  /// <param name="localFinally">The delegate that performs a final action on the local state of each thread.</param>
  /// <exception cref="T:System.ArgumentNullException">The `body` argument is `null`. -or- The `localInit` argument is `null`. -or- The `localFinally` argument is `null`. -or- The `parallelOptions` argument is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` argument is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  /// <exception cref="T:System.AggregateException">The exception that contains all the individual exceptions thrown on all threads.</exception>
  /// <returns>A structure that contains information about which portion of the loop completed.</returns>
  public static ParallelLoopResult For<TLocal>(long fromInclusive, long toExclusive, ParallelOptions parallelOptions, Func<TLocal> localInit, Func<long,ParallelLoopState,TLocal,TLocal> body, Action<TLocal> localFinally);

  /// <summary>Executes each of the provided actions, possibly in parallel.</summary>
  /// <param name="actions">An array of `System.Action` to execute.</param>
  /// <exception cref="T:System.ArgumentNullException">The `actions` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that is thrown when any action in the `actions` array throws an exception.</exception>
  /// <exception cref="T:System.ArgumentException">The `actions` array contains a `null` element.</exception>
  public static void Invoke(params Action[] actions);

  /// <summary>Executes each of the provided actions, possibly in parallel, unless the operation is cancelled by the user.</summary>
  /// <param name="parallelOptions">An object that configures the behavior of this operation.</param>
  /// <param name="actions">An array of actions to execute.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` in the `parallelOptions` is set.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `actions` argument is `null`. -or- The `parallelOptions` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">The exception that is thrown when any action in the `actions` array throws an exception.</exception>
  /// <exception cref="T:System.ArgumentException">The `actions` array contains a `null` element.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with the `System.Threading.CancellationToken` in the `parallelOptions` has been disposed.</exception>
  public static void Invoke(ParallelOptions parallelOptions, params Action[] actions);
}
