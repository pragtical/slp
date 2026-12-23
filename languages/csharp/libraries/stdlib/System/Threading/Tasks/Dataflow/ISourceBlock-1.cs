using System.Threading.Tasks.Dataflow;

/// <summary>Represents a dataflow block that is a source of data.</summary>
public interface ISourceBlock<TOutput> {

  /// <summary>Called by a linked `System.Threading.Tasks.Dataflow.ITargetBlock` to accept and consume a `System.Threading.Tasks.Dataflow.DataflowMessageHeader` previously offered by this `System.Threading.Tasks.Dataflow.ISourceBlock`.</summary>
  /// <param name="messageHeader">The `System.Threading.Tasks.Dataflow.DataflowMessageHeader` of the message being consumed.</param>
  /// <param name="target">The `System.Threading.Tasks.Dataflow.ITargetBlock` consuming the message.</param>
  /// <param name="messageConsumed">`true` if the message was successfully consumed; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">The messageHeader is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The target is `null`.</exception>
  /// <returns>The value of the consumed message. This may correspond to a different `System.Threading.Tasks.Dataflow.DataflowMessageHeader` instance than was previously reserved and passed as the `messageHeader` to `System.Threading.Tasks.Dataflow.ISourceBlock.ConsumeMessage(System.Threading.Tasks.Dataflow.DataflowMessageHeader,System.Threading.Tasks.Dataflow.ITargetBlock{},System.Boolean@)`. The consuming `System.Threading.Tasks.Dataflow.ITargetBlock` must use the returned value instead of the value passed as `messageValue` through `System.Threading.Tasks.Dataflow.ITargetBlock.OfferMessage(System.Threading.Tasks.Dataflow.DataflowMessageHeader,,System.Threading.Tasks.Dataflow.ISourceBlock{},System.Boolean)`. If the message requested is not available, the return value will be null.</returns>
  public TOutput ConsumeMessage(DataflowMessageHeader messageHeader, ITargetBlock<TOutput> target, out bool messageConsumed);

  /// <summary>Links the `System.Threading.Tasks.Dataflow.ISourceBlock` to the specified `System.Threading.Tasks.Dataflow.ITargetBlock`.</summary>
  /// <param name="target">The `System.Threading.Tasks.Dataflow.ITargetBlock` to which to connect this source.</param>
  /// <param name="linkOptions">A `System.Threading.Tasks.Dataflow.DataflowLinkOptions` instance that configures the link.</param>
  /// <exception cref="T:System.ArgumentNullException">`target` is null (Nothing in Visual Basic) or `linkOptions` is null (Nothing in Visual Basic).</exception>
  /// <returns>An IDisposable that, upon calling Dispose, will unlink the source from the target.</returns>
  public IDisposable LinkTo(ITargetBlock<TOutput> target, DataflowLinkOptions linkOptions);

  /// <summary>Called by a linked `System.Threading.Tasks.Dataflow.ITargetBlock` to release a previously reserved `System.Threading.Tasks.Dataflow.DataflowMessageHeader` by this `System.Threading.Tasks.Dataflow.ISourceBlock`.</summary>
  /// <param name="messageHeader">The `System.Threading.Tasks.Dataflow.DataflowMessageHeader` of the reserved message being released.</param>
  /// <param name="target">The `System.Threading.Tasks.Dataflow.ITargetBlock` releasing the message it previously reserved.</param>
  /// <exception cref="T:System.ArgumentException">The `messageHeader` is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `target` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `target` did not have the message reserved.</exception>
  public void ReleaseReservation(DataflowMessageHeader messageHeader, ITargetBlock<TOutput> target);

  /// <summary>Called by a linked `System.Threading.Tasks.Dataflow.ITargetBlock` to reserve a previously offered `System.Threading.Tasks.Dataflow.DataflowMessageHeader` by this `System.Threading.Tasks.Dataflow.ISourceBlock`.</summary>
  /// <param name="messageHeader">The `System.Threading.Tasks.Dataflow.DataflowMessageHeader` of the message being reserved.</param>
  /// <param name="target">The `System.Threading.Tasks.Dataflow.ITargetBlock` reserving the message.</param>
  /// <exception cref="T:System.ArgumentException">The `messageHeader` is not valid.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `target` is `null`.</exception>
  /// <returns>`true` if the message was successfully reserved; otherwise, `false`.</returns>
  public bool ReserveMessage(DataflowMessageHeader messageHeader, ITargetBlock<TOutput> target);
}
