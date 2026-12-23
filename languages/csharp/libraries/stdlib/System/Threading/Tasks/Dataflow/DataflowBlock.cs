using System.Threading.Tasks.Dataflow;

/// <summary>Provides a set of static (Shared in Visual Basic) methods for working with dataflow blocks.</summary>
public class DataflowBlock {

  /// <summary>Creates a new `System.IObservable` abstraction over the `System.Threading.Tasks.Dataflow.ISourceBlock`.</summary>
  /// <param name="source">The source to wrap.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` is `null`.</exception>
  /// <returns>An `System.IObservable` that enables observers to be subscribed to the source.</returns>
  public static IObservable<TOutput> AsObservable<TOutput>(ISourceBlock<TOutput> source);

  /// <summary>Creates a new `System.IObserver` abstraction over the `System.Threading.Tasks.Dataflow.ITargetBlock`.</summary>
  /// <param name="target">The target to wrap.</param>
  /// <returns>An observer that wraps the target block.</returns>
  public static IObserver<TInput> AsObserver<TInput>(ITargetBlock<TInput> target);

  /// <summary>Monitors two dataflow sources, invoking the provided handler for whichever source makes data available first.</summary>
  /// <param name="source1">The first source.</param>
  /// <param name="action1">The handler to execute on data from the first source.</param>
  /// <param name="source2">The second source.</param>
  /// <param name="action2">The handler to execute on data from the second source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source1` is `null`. -or- The `action1` is `null`. -or- The `source2` is `null`. -or- The `action2` is `null`.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous choice. If both sources are completed prior to the choice completing, the resulting task will be canceled. When one of the sources has data available and successfully propagates it to the choice, the resulting task will complete when the handler completes; if the handler throws an exception, the task will end in the `System.Threading.Tasks.TaskStatus.Faulted` state and will contain the unhandled exception. Otherwise, the task will end with its `System.Threading.Tasks.Task.Result` set to either 0 or 1 to represent the first or second source, respectively. This method will only consume an element from one of the two data sources, never both.</returns>
  public static Task<int> Choose<T1,T2>(ISourceBlock<T1> source1, Action<T1> action1, ISourceBlock<T2> source2, Action<T2> action2);

  /// <summary>Monitors two dataflow sources, invoking the provided handler for whichever source makes data available first.</summary>
  /// <param name="source1">The first source.</param>
  /// <param name="action1">The handler to execute on data from the first source.</param>
  /// <param name="source2">The second source.</param>
  /// <param name="action2">The handler to execute on data from the second source.</param>
  /// <param name="dataflowBlockOptions">The options with which to configure this choice.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source1` is `null`. -or- The `action1` is `null`. -or- The `source2` is `null`. -or- The `action2` is `null`. -or- The `dataflowBlockOptions` is `null`.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous choice. If both sources are completed prior to the choice completing, or if the `System.Threading.CancellationToken` provided as part of `dataflowBlockOptions` is canceled prior to the choice completing, the resulting task will be canceled. When one of the sources has data available and successfully propagates it to the choice, the resulting task will complete when the handler completes; if the handler throws an exception, the task will end in the `System.Threading.Tasks.TaskStatus.Faulted` state and will contain the unhandled exception. Otherwise, the task will end with its `System.Threading.Tasks.Task.Result` set to either 0 or 1 to represent the first or second source, respectively.</returns>
  public static Task<int> Choose<T1,T2>(ISourceBlock<T1> source1, Action<T1> action1, ISourceBlock<T2> source2, Action<T2> action2, DataflowBlockOptions dataflowBlockOptions);

  /// <summary>Monitors three dataflow sources, invoking the provided handler for whichever source makes data available first.</summary>
  /// <param name="source1">The first source.</param>
  /// <param name="action1">The handler to execute on data from the first source.</param>
  /// <param name="source2">The second source.</param>
  /// <param name="action2">The handler to execute on data from the second source.</param>
  /// <param name="source3">The third source.</param>
  /// <param name="action3">The handler to execute on data from the third source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source1` is `null`. -or- The `action1` is `null`. -or- The `source2` is `null`. -or- The `action2` is `null`. -or- The `source3` is `null`. -or- The `action3` is `null`.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous choice. If all sources are completed prior to the choice completing, the resulting task will be canceled. When one of the sources has data available and successfully propagates it to the choice, the resulting task will complete when the handler completes; if the handler throws an exception, the task will end in the `System.Threading.Tasks.TaskStatus.Faulted` state and will contain the unhandled exception. Otherwise, the task will end with its `System.Threading.Tasks.Task.Result` set to the 0-based index of the source. This method will only consume an element from one of the data sources, never more than one.</returns>
  public static Task<int> Choose<T1,T2,T3>(ISourceBlock<T1> source1, Action<T1> action1, ISourceBlock<T2> source2, Action<T2> action2, ISourceBlock<T3> source3, Action<T3> action3);

  /// <summary>Monitors three dataflow sources, invoking the provided handler for whichever source makes data available first.</summary>
  /// <param name="source1">The first source.</param>
  /// <param name="action1">The handler to execute on data from the first source.</param>
  /// <param name="source2">The second source.</param>
  /// <param name="action2">The handler to execute on data from the second source.</param>
  /// <param name="source3">The third source.</param>
  /// <param name="action3">The handler to execute on data from the third source.</param>
  /// <param name="dataflowBlockOptions">The options with which to configure this choice.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source1` is `null`. -or- The `action1` is `null`. -or- The `source2` is `null`. -or- The `action2` is `null`. -or- The `source3` is `null`. -or- The `action3` is `null`. -or- The `dataflowBlockOptions` is `null`.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous choice. If all sources are completed prior to the choice completing, or if the `System.Threading.CancellationToken` provided as part of `dataflowBlockOptions` is canceled prior to the choice completing, the resulting task will be canceled. When one of the sources has data available and successfully propagates it to the choice, the resulting task will complete when the handler completes; if the handler throws an exception, the task will end in the `System.Threading.Tasks.TaskStatus.Faulted` state and will contain the unhandled exception. Otherwise, the task will end with its `System.Threading.Tasks.Task.Result` set to the 0-based index of the source. This method will only consume an element from one of the data sources, never more than one. If cancellation is requested after an element has been received, the cancellation request will be ignored, and the relevant handler will be allowed to execute.</returns>
  public static Task<int> Choose<T1,T2,T3>(ISourceBlock<T1> source1, Action<T1> action1, ISourceBlock<T2> source2, Action<T2> action2, ISourceBlock<T3> source3, Action<T3> action3, DataflowBlockOptions dataflowBlockOptions);

  /// <summary>Encapsulates a target and a source into a single propagator.</summary>
  /// <param name="target">The target to encapsulate.</param>
  /// <param name="source">The source to encapsulate.</param>
  /// <returns>The encapsulated target and source.</returns>
  public static IPropagatorBlock<TInput,TOutput> Encapsulate<TInput,TOutput>(ITargetBlock<TInput> target, ISourceBlock<TOutput> source);

  /// <summary>Links the `System.Threading.Tasks.Dataflow.ISourceBlock` to the specified `System.Threading.Tasks.Dataflow.ITargetBlock`.</summary>
  /// <param name="source">The source from which to link.</param>
  /// <param name="target">The `System.Threading.Tasks.Dataflow.ITargetBlock` to which to connect the source.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` is `null`. -or- The `target` is `null`.</exception>
  /// <returns>An `System.IDisposable` that, upon calling `Dispose`, will unlink the source from the target.</returns>
  public static IDisposable LinkTo<TOutput>(ISourceBlock<TOutput> source, ITargetBlock<TOutput> target);

  /// <summary>Links the `System.Threading.Tasks.Dataflow.ISourceBlock` to the specified `System.Threading.Tasks.Dataflow.ITargetBlock` using the specified filter.</summary>
  /// <param name="source">The source from which to link.</param>
  /// <param name="target">The `System.Threading.Tasks.Dataflow.ITargetBlock` to which to connect the source.</param>
  /// <param name="predicate">The filter a message must pass in order for it to propagate from the source to the target.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` is `null`. -or- The `target` is `null`. -or- The `predicate` is `null`.</exception>
  /// <returns>An `System.IDisposable` that, upon calling `Dispose`, will unlink the source from the target.</returns>
  public static IDisposable LinkTo<TOutput>(ISourceBlock<TOutput> source, ITargetBlock<TOutput> target, Predicate<TOutput> predicate);

  /// <summary>Links the `System.Threading.Tasks.Dataflow.ISourceBlock` to the specified `System.Threading.Tasks.Dataflow.ITargetBlock` using the specified filter.</summary>
  /// <param name="source">The source from which to link.</param>
  /// <param name="target">The `System.Threading.Tasks.Dataflow.ITargetBlock` to which to connect the source.</param>
  /// <param name="linkOptions">One of the enumeration values that specifies how to configure a link between dataflow blocks.</param>
  /// <param name="predicate">The filter a message must pass in order for it to propagate from the source to the target.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` is null (Nothing in Visual Basic). -or- The `target` is null (Nothing in Visual Basic). -or- The `linkOptions` is null (Nothing in Visual Basic). -or- The `predicate` is null (Nothing in Visual Basic).</exception>
  /// <returns>An `System.IDisposable` that, upon calling `Dispose`, will unlink the source from the target.</returns>
  public static IDisposable LinkTo<TOutput>(ISourceBlock<TOutput> source, ITargetBlock<TOutput> target, DataflowLinkOptions linkOptions, Predicate<TOutput> predicate);

  /// <summary>Gets a target block that synchronously accepts all messages offered to it and drops them.</summary>
  /// <returns>A `System.Threading.Tasks.Dataflow.ITargetBlock` that accepts and subsequently drops all offered messages.</returns>
  public static ITargetBlock<TInput> NullTarget<TInput>();

  /// <summary>Provides a `System.Threading.Tasks.Task` that asynchronously monitors the source for available output.</summary>
  /// <param name="source">The source to monitor.</param>
  /// <returns>A `System.Threading.Tasks.Task` that informs of whether and when more output is available. If, when the task completes, its `System.Threading.Tasks.Task.Result` is `true`, more output is available in the source (though another consumer of the source may retrieve the data). If it returns `false`, more output is not and will never be available, due to the source completing prior to output being available.</returns>
  public static Task<bool> OutputAvailableAsync<TOutput>(ISourceBlock<TOutput> source);

  /// <summary>Provides a `System.Threading.Tasks.Task` that asynchronously monitors the source for available output.</summary>
  /// <param name="source">The source to monitor.</param>
  /// <param name="cancellationToken">The cancellation token with which to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that informs of whether and when more output is available. If, when the task completes, its `System.Threading.Tasks.Task.Result` is `true`, more output is available in the source (though another consumer of the source may retrieve the data). If it returns `false`, more output is not and will never be available, due to the source completing prior to output being available.</returns>
  public static Task<bool> OutputAvailableAsync<TOutput>(ISourceBlock<TOutput> source, CancellationToken cancellationToken);

  /// <summary>Posts an item to the `System.Threading.Tasks.Dataflow.ITargetBlock`.</summary>
  /// <param name="target">The target block.</param>
  /// <param name="item">The item being offered to the target.</param>
  /// <returns>`true` if the item was accepted by the target block; otherwise, `false`.</returns>
  public static bool Post<TInput>(ITargetBlock<TInput> target, TInput item);

  /// <summary>Asynchronously receives a value from a specified source.</summary>
  /// <param name="source">The source from which to receive the value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <returns>A task that represents the asynchronous receive operation. When an item value is successfully received from the source, the returned task is completed and its `System.Threading.Tasks.Task.Result` returns the received value. If an item value cannot be retrieved because the source is empty and completed , an `System.InvalidOperationException` exception is thrown in the returned task.</returns>
  public static Task<TOutput> ReceiveAsync<TOutput>(ISourceBlock<TOutput> source);

  /// <summary>Asynchronously receives a value from a specified source and provides a token to cancel the operation.</summary>
  /// <param name="source">The source from which to receive the value.</param>
  /// <param name="cancellationToken">The token to use to cancel the receive operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous receive operation. When a value is successfully received from the source, the returned task is completed and its `System.Threading.Tasks.Task.Result` returns the value. If a value cannot be retrieved because cancellation was requested, the returned task is canceled. If the value cannot be retrieved because the source is empty and completed , an `System.InvalidOperationException` exception is thrown in the returned task.</returns>
  public static Task<TOutput> ReceiveAsync<TOutput>(ISourceBlock<TOutput> source, CancellationToken cancellationToken);

  /// <summary>Asynchronously receives a value from a specified source, observing an optional time-out period.</summary>
  /// <param name="source">The source from which to receive the value.</param>
  /// <param name="timeout">The maximum time interval, in milliseconds, to wait for the synchronous operation to complete, or an interval that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out period. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A task that represents the asynchronous receive operation. When a value is successfully received from the source, the returned task is completed and its `System.Threading.Tasks.Task.Result` returns the value. If a value cannot be retrieved because the time-out expired, the returned task is canceled. If the value cannot be retrieved because the source is empty and completed , an `System.InvalidOperationException` exception is thrown in the returned task.</returns>
  public static Task<TOutput> ReceiveAsync<TOutput>(ISourceBlock<TOutput> source, TimeSpan timeout);

  /// <summary>Asynchronously receives a value from a specified source, providing a token to cancel the operation and observing an optional time-out interval.</summary>
  /// <param name="source">The source from which to receive the value.</param>
  /// <param name="timeout">The maximum time interval, in milliseconds, to wait for the synchronous operation to complete, or an interval that represents -1 milliseconds to wait indefinitely.</param>
  /// <param name="cancellationToken">The token which may be used to cancel the receive operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out period. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous receive operation. When a value is successfully received from the source, the returned task is completed and its `System.Threading.Tasks.Task.Result` returns the value. If a value cannot be retrieved because the time-out expired or cancellation was requested, the returned task is canceled. If the value cannot be retrieved because the source is empty and completed, an `System.InvalidOperationException` exception is thrown in the returned task.</returns>
  public static Task<TOutput> ReceiveAsync<TOutput>(ISourceBlock<TOutput> source, TimeSpan timeout, CancellationToken cancellationToken);

  /// <summary>Synchronously receives a value from a specified source.</summary>
  /// <param name="source">The source from which to receive the value.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No item could be received from the source.</exception>
  /// <returns>The received value.</returns>
  public static TOutput Receive<TOutput>(ISourceBlock<TOutput> source);

  /// <summary>Synchronously receives a value from a specified source and provides a token to cancel the operation.</summary>
  /// <param name="source">The source from which to receive the value.</param>
  /// <param name="cancellationToken">The token to use to cancel the receive operation.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No item could be received from the source.</exception>
  /// <exception cref="T:System.OperationCanceledException">The operation was canceled before an item was received from the source.</exception>
  /// <returns>The received value.</returns>
  public static TOutput Receive<TOutput>(ISourceBlock<TOutput> source, CancellationToken cancellationToken);

  /// <summary>Synchronously receives a value from a specified source, observing an optional time-out period.</summary>
  /// <param name="source">The source from which to receive the value.</param>
  /// <param name="timeout">The maximum time interval, in milliseconds, to wait for the synchronous operation to complete, or an interval that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out period. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No item could be received from the source.</exception>
  /// <exception cref="T:System.TimeoutException">The specified time-out expired before an item was received from the source.</exception>
  /// <returns>The received value.</returns>
  public static TOutput Receive<TOutput>(ISourceBlock<TOutput> source, TimeSpan timeout);

  /// <summary>Synchronously receives a value from a specified source, providing a token to cancel the operation and observing an optional time-out interval.</summary>
  /// <param name="source">The source from which to receive the value.</param>
  /// <param name="timeout">The maximum time interval, in milliseconds, to wait for the synchronous operation to complete, or an interval that represents -1 milliseconds to wait indefinitely.</param>
  /// <param name="cancellationToken">The token to use to cancel the receive operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out period. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.InvalidOperationException">No item could be received from the source.</exception>
  /// <exception cref="T:System.TimeoutException">The specified time-out expired before an item was received from the source.</exception>
  /// <exception cref="T:System.OperationCanceledException">The operation was canceled before an item was received from the source.</exception>
  /// <returns>The received value.</returns>
  public static TOutput Receive<TOutput>(ISourceBlock<TOutput> source, TimeSpan timeout, CancellationToken cancellationToken);

  /// <summary>Asynchronously offers a message to the target message block, allowing for postponement.</summary>
  /// <param name="target">The target to which to post the data.</param>
  /// <param name="item">The item being offered to the target.</param>
  /// <exception cref="T:System.ArgumentNullException">The `target` is `null`.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous send. If the target accepts and consumes the offered element during the call to `System.Threading.Tasks.Dataflow.DataflowBlock.SendAsync(System.Threading.Tasks.Dataflow.ITargetBlock{},)`, upon return from the call the resulting `System.Threading.Tasks.Task` will be completed and its `System.Threading.Tasks.Task.Result` property will return `true`. If the target declines the offered element during the call, upon return from the call the resulting `System.Threading.Tasks.Task` will be completed and its `System.Threading.Tasks.Task.Result` property will return `false`. If the target postpones the offered element, the element will be buffered until such time that the target consumes or releases it, at which point the task will complete, with its `System.Threading.Tasks.Task.Result` indicating whether the message was consumed. If the target never attempts to consume or release the message, the returned task will never complete.</returns>
  public static Task<bool> SendAsync<TInput>(ITargetBlock<TInput> target, TInput item);

  /// <summary>Asynchronously offers a message to the target message block, allowing for postponement.</summary>
  /// <param name="target">The target to which to post the data.</param>
  /// <param name="item">The item being offered to the target.</param>
  /// <param name="cancellationToken">The cancellation token with which to request cancellation of the send operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `target` is null (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous send. If the target accepts and consumes the offered element during the call to SendAsync, upon return from the call the resulting `System.Threading.Tasks.Task` will be completed and its `Result` property will return true. If the target declines the offered element during the call, upon return from the call the resulting `System.Threading.Tasks.Task` will be completed and its `Result` property will return false. If the target postpones the offered element, the element will be buffered until such time that the target consumes or releases it, at which point the Task will complete, with its `Result` indicating whether the message was consumed. If the target never attempts to consume or release the message, the returned task will never complete. If cancellation is requested before the target has successfully consumed the sent data, the returned task will complete in the Canceled state and the data will no longer be available to the target.</returns>
  public static Task<bool> SendAsync<TInput>(ITargetBlock<TInput> target, TInput item, CancellationToken cancellationToken);

  /// <summary>Attempts to synchronously receive an item from the `System.Threading.Tasks.Dataflow.ISourceBlock`.</summary>
  /// <param name="source">The source from which to receive.</param>
  /// <param name="item">The item received from the source.</param>
  /// <returns>`true` if an item could be received; otherwise, `false`.</returns>
  public static bool TryReceive<TOutput>(IReceivableSourceBlock<TOutput> source, out TOutput item);

  /// <summary>Creates an `System.Collections.Generic.IAsyncEnumerable` that enables receiving all of the data from the source.</summary>
  /// <param name="source">The source from which to asynchronously receive.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that can be used to cancel the receive operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The created async enumerable.</returns>
  public static IAsyncEnumerable<TOutput> ReceiveAllAsync<TOutput>(IReceivableSourceBlock<TOutput> source, CancellationToken cancellationToken = default);
}
