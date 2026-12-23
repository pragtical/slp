using System.Threading.Tasks.Dataflow;

/// <summary>Provides a buffer for storing at most one element at time, overwriting each message with the next as it arrives.</summary>
public class BroadcastBlock<T> {

  /// <summary>Gets a `System.Threading.Tasks.Task` that represents the asynchronous operation and completion of the dataflow block.</summary>
  /// <returns>The task.</returns>
  public Task Completion { get; }

  /// <summary>Initializes the `System.Threading.Tasks.Dataflow.BroadcastBlock` with the specified cloning function.</summary>
  /// <param name="cloningFunction">The function to use to clone the data when offered to other blocks.</param>
  public BroadcastBlock(Func<T,T> cloningFunction);

  /// <summary>Initializes the `System.Threading.Tasks.Dataflow.BroadcastBlock` with the specified cloning function and `System.Threading.Tasks.Dataflow.DataflowBlockOptions`.</summary>
  /// <param name="cloningFunction">The function to use to clone the data when offered to other blocks.</param>
  /// <param name="dataflowBlockOptions">The options with which to configure this `System.Threading.Tasks.Dataflow.BroadcastBlock`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `dataflowBlockOptions` is `null`.</exception>
  public BroadcastBlock(Func<T,T> cloningFunction, DataflowBlockOptions dataflowBlockOptions);

  /// <summary>Signals to the `System.Threading.Tasks.Dataflow.IDataflowBlock` that it should not accept nor produce any more messages nor consume any more postponed messages.</summary>
  public void Complete();

  /// <summary>Links the `System.Threading.Tasks.Dataflow.ISourceBlock` to the specified `System.Threading.Tasks.Dataflow.ITargetBlock`.</summary>
  /// <param name="target">The `System.Threading.Tasks.Dataflow.ITargetBlock` to which to connect this source.</param>
  /// <param name="linkOptions">A `System.Threading.Tasks.Dataflow.DataflowLinkOptions` instance that configures the link.</param>
  /// <exception cref="T:System.ArgumentNullException">`target` is null (Nothing in Visual Basic) or `linkOptions` is null (Nothing in Visual Basic).</exception>
  /// <returns>An IDisposable that, upon calling Dispose, will unlink the source from the target.</returns>
  public IDisposable LinkTo(ITargetBlock<T> target, DataflowLinkOptions linkOptions);

  /// <summary>Returns a string that represents the formatted name of this `System.Threading.Tasks.Dataflow.IDataflowBlock` instance.</summary>
  /// <returns>A string that represents the formatted name of this `System.Threading.Tasks.Dataflow.IDataflowBlock` instance.</returns>
  public string ToString();

  /// <summary>Attempts to synchronously receive an available output item from the `System.Threading.Tasks.Dataflow.IReceivableSourceBlock`.</summary>
  /// <param name="filter">The predicate a value must successfully pass in order for it to be received. `filter` may be `null`, in which case all items will pass.</param>
  /// <param name="item">The item received from the source.</param>
  /// <returns>`true` if an item could be received; otherwise, `false`.</returns>
  public bool TryReceive(Predicate<T> filter, out T item);
}
