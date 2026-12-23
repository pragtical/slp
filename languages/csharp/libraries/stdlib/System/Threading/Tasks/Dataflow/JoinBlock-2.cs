using System.Threading.Tasks.Dataflow;

/// <summary>Provides a dataflow block that joins across multiple dataflow sources, not necessarily of the same type, waiting for one item to arrive for each type before they're all released together as a tuple consisting of one item per type.</summary>
public class JoinBlock<T1,T2> {

  /// <summary>Gets a `System.Threading.Tasks.Task` that represents the asynchronous operation and completion of the dataflow block.</summary>
  /// <returns>The task.</returns>
  public Task Completion { get; }

  /// <summary>Gets the number of output items available to be received from this block.</summary>
  /// <returns>The number of output items.</returns>
  public int OutputCount { get; }

  /// <summary>Gets a target that may be used to offer messages of the first type.</summary>
  /// <returns>The target.</returns>
  public ITargetBlock<T1> Target1 { get; }

  /// <summary>Gets a target that may be used to offer messages of the second type.</summary>
  /// <returns>The target.</returns>
  public ITargetBlock<T2> Target2 { get; }

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.JoinBlock`.</summary>
  public JoinBlock();

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.JoinBlock`.</summary>
  /// <param name="dataflowBlockOptions">The options with which to configure this `System.Threading.Tasks.Dataflow.JoinBlock`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `dataflowBlockOptions` is `null`.</exception>
  public JoinBlock(GroupingDataflowBlockOptions dataflowBlockOptions);

  /// <summary>Signals to the `System.Threading.Tasks.Dataflow.IDataflowBlock` that it should not accept nor produce any more messages nor consume any more postponed messages.</summary>
  public void Complete();

  /// <summary>Links the `System.Threading.Tasks.Dataflow.ISourceBlock` to the specified `System.Threading.Tasks.Dataflow.ITargetBlock` .</summary>
  /// <param name="target">Links the `System.Threading.Tasks.Dataflow.ISourceBlock` to the specified `System.Threading.Tasks.Dataflow.ITargetBlock` .</param>
  /// <param name="linkOptions">A `System.Threading.Tasks.Dataflow.DataflowLinkOptions` instance that configures the link.</param>
  /// <exception cref="T:System.ArgumentNullException">`target` is `null` (Nothing in Visual Basic) or `linkOptions` is `null` (Nothing in Visual Basic).</exception>
  /// <returns>An IDisposable that, upon calling Dispose, will unlink the source from the target.</returns>
  public IDisposable LinkTo(ITargetBlock<Tuple<T1,T2>> target, DataflowLinkOptions linkOptions);

  /// <summary>Returns a string that represents the formatted name of this `System.Threading.Tasks.Dataflow.IDataflowBlock` instance.</summary>
  /// <returns>A string that represents the formatted name of this `System.Threading.Tasks.Dataflow.IDataflowBlock` instance.</returns>
  public string ToString();

  /// <summary>Attempts to synchronously receive an available output item from the `System.Threading.Tasks.Dataflow.IReceivableSourceBlock`.</summary>
  /// <param name="filter">The predicate value must successfully pass in order for it to be received. `filter` may be `null`, in which case all items will pass.</param>
  /// <param name="item">The item received from the source.</param>
  /// <returns>`true` if an item could be received; otherwise, `false`.</returns>
  public bool TryReceive(Predicate<Tuple<T1,T2>> filter, out Tuple<T1,T2> item);

  /// <summary>Attempts to synchronously receive all available items from the `System.Threading.Tasks.Dataflow.IReceivableSourceBlock`.</summary>
  /// <param name="items">The items received from the source.</param>
  /// <returns>`true` if one or more items could be received; otherwise, `false`.</returns>
  public bool TryReceiveAll(out IList<Tuple<T1,T2>> items);
}
