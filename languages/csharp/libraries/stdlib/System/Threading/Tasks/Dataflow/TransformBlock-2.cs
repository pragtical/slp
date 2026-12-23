using System.Threading.Tasks.Dataflow;

/// <summary>Provides a dataflow block that invokes a provided `System.Func` delegate for every data element received.</summary>
public class TransformBlock<TInput,TOutput> {

  /// <summary>Gets a `System.Threading.Tasks.Task` that represents the asynchronous operation and completion of the dataflow block.</summary>
  /// <returns>The task.</returns>
  public Task Completion { get; }

  /// <summary>Gets the number of input items waiting to be processed by this block.</summary>
  /// <returns>The number of input items.</returns>
  public int InputCount { get; }

  /// <summary>Gets the number of output items available to be received from this block.</summary>
  /// <returns>The number of output items.</returns>
  public int OutputCount { get; }

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.TransformBlock` with the specified `System.Func`.</summary>
  /// <param name="transform">The function to invoke with each data element received.</param>
  /// <exception cref="T:System.ArgumentNullException">The `transform` is `null`.</exception>
  public TransformBlock(Func<TInput,Task<TOutput>> transform);

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.TransformBlock` with the specified `System.Func` and `System.Threading.Tasks.Dataflow.ExecutionDataflowBlockOptions`.</summary>
  /// <param name="transform">The function to invoke with each data element received.</param>
  /// <param name="dataflowBlockOptions">The options with which to configure this `System.Threading.Tasks.Dataflow.TransformBlock`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `transform` is `null`. -or- The `dataflowBlockOptions` is `null`.</exception>
  public TransformBlock(Func<TInput,Task<TOutput>> transform, ExecutionDataflowBlockOptions dataflowBlockOptions);

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.TransformBlock` with the specified `System.Func`.</summary>
  /// <param name="transform">The function to invoke with each data element received.</param>
  /// <exception cref="T:System.ArgumentNullException">The `transform` is `null`.</exception>
  public TransformBlock(Func<TInput,TOutput> transform);

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.TransformBlock` with the specified `System.Func` and `System.Threading.Tasks.Dataflow.ExecutionDataflowBlockOptions`.</summary>
  /// <param name="transform">The function to invoke with each data element received.</param>
  /// <param name="dataflowBlockOptions">The options with which to configure this `System.Threading.Tasks.Dataflow.TransformBlock`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `transform` is `null`. -or- The `dataflowBlockOptions` is `null`.</exception>
  public TransformBlock(Func<TInput,TOutput> transform, ExecutionDataflowBlockOptions dataflowBlockOptions);

  /// <summary>Signals to the `System.Threading.Tasks.Dataflow.IDataflowBlock` that it should not accept nor produce any more messages nor consume any more postponed messages.</summary>
  public void Complete();

  /// <summary>Links the `System.Threading.Tasks.Dataflow.ISourceBlock` to the specified `System.Threading.Tasks.Dataflow.ITargetBlock` .</summary>
  /// <param name="target">The `System.Threading.Tasks.Dataflow.ITargetBlock` to which to connect this source.</param>
  /// <param name="linkOptions">A `System.Threading.Tasks.Dataflow.DataflowLinkOptions` instance that configures the link.</param>
  /// <exception cref="T:System.ArgumentNullException">`target` is null (Nothing in Visual Basic) or `linkOptions` is null (Nothing in Visual Basic).</exception>
  /// <returns>An IDisposable that, upon calling Dispose, will unlink the source from the target.</returns>
  public IDisposable LinkTo(ITargetBlock<TOutput> target, DataflowLinkOptions linkOptions);

  /// <summary>Returns a string that represents the formatted name of this `System.Threading.Tasks.Dataflow.IDataflowBlock` instance.</summary>
  /// <returns>A string that represents the formatted name of this `System.Threading.Tasks.Dataflow.IDataflowBlock` instance.</returns>
  public string ToString();

  /// <summary>Attempts to synchronously receive an available output item from the `System.Threading.Tasks.Dataflow.IReceivableSourceBlock`.</summary>
  /// <param name="filter">The predicate value must successfully pass in order for it to be received. `filter` may be `null`, in which case all items will pass.</param>
  /// <param name="item">The item received from the source.</param>
  /// <returns>`true` if an item could be received; otherwise, `false`.</returns>
  public bool TryReceive(Predicate<TOutput> filter, out TOutput item);

  /// <summary>Attempts to synchronously receive all available items from the `System.Threading.Tasks.Dataflow.IReceivableSourceBlock`.</summary>
  /// <param name="items">The items received from the source.</param>
  /// <returns>`true` if one or more items could be received; otherwise, `false`.</returns>
  public bool TryReceiveAll(out IList<TOutput> items);
}
