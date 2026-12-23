using System.Threading.Tasks.Dataflow;

/// <summary>Provides a buffer for storing data for a Dataflow.</summary>
public class BufferBlock<T> {

  /// <summary>Gets a `System.Threading.Tasks.Task` that represents the asynchronous operation and completion of the dataflow block.</summary>
  /// <returns>The task.</returns>
  public Task Completion { get; }

  /// <summary>Gets the number of items currently stored in the buffer.</summary>
  /// <returns>The number of items.</returns>
  public int Count { get; }

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.BufferBlock`.</summary>
  public BufferBlock();

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.BufferBlock` with the specified `System.Threading.Tasks.Dataflow.DataflowBlockOptions`.</summary>
  /// <param name="dataflowBlockOptions">The options with which to configure this `System.Threading.Tasks.Dataflow.BufferBlock`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `dataflowBlockOptions` is `null`.</exception>
  public BufferBlock(DataflowBlockOptions dataflowBlockOptions);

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
  /// <param name="filter">The predicate value must successfully pass in order for it to be received. `filter` may be `null`, in which case all items will pass.</param>
  /// <param name="item">The item received from the source.</param>
  /// <returns>`true` if an item could be received; otherwise, `false`.</returns>
  public bool TryReceive(Predicate<T> filter, out T item);

  /// <summary>Attempts to synchronously receive all available items from the `System.Threading.Tasks.Dataflow.IReceivableSourceBlock`.</summary>
  /// <param name="items">The items received from the source.</param>
  /// <returns>`true` if one or more items could be received; otherwise, `false`.</returns>
  public bool TryReceiveAll(out IList<T> items);
}
