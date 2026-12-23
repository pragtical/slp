using System.Threading.Tasks.Dataflow;

/// <summary>Represents a dataflow block that supports receiving messages without linking.</summary>
public interface IReceivableSourceBlock<TOutput> {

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
