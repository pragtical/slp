using System.Threading.Tasks.Dataflow;

/// <summary>Provides a dataflow block that invokes a provided `System.Action` delegate for every data element received.</summary>
public class ActionBlock<TInput> {

  /// <summary>Gets a `System.Threading.Tasks.Task` object that represents the asynchronous operation and completion of the dataflow block.</summary>
  /// <returns>The completed task.</returns>
  public Task Completion { get; }

  /// <summary>Gets the number of input items waiting to be processed by this block.</summary>
  /// <returns>The number of input items waiting to be processed by this block.</returns>
  public int InputCount { get; }

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.Dataflow.ActionBlock` class with the specified action.</summary>
  /// <param name="action">The action to invoke with each data element received.</param>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`.</exception>
  public ActionBlock(Action<TInput> action);

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.Dataflow.ActionBlock` class with the specified action and configuration options.</summary>
  /// <param name="action">The action to invoke with each data element received.</param>
  /// <param name="dataflowBlockOptions">The options with which to configure this `System.Threading.Tasks.Dataflow.ActionBlock`.</param>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`. -or- `dataflowBlockOptions` is `null`.</exception>
  public ActionBlock(Action<TInput> action, ExecutionDataflowBlockOptions dataflowBlockOptions);

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.Dataflow.ActionBlock` class with the specified action.</summary>
  /// <param name="action">The action to invoke with each data element received.</param>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`.</exception>
  public ActionBlock(Func<TInput,Task> action);

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.Dataflow.ActionBlock` class with the specified action and configuration options.</summary>
  /// <param name="action">The action to invoke with each data element received.</param>
  /// <param name="dataflowBlockOptions">The options with which to configure this `System.Threading.Tasks.Dataflow.ActionBlock`.</param>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`. -or- `dataflowBlockOptions` is `null`.</exception>
  public ActionBlock(Func<TInput,Task> action, ExecutionDataflowBlockOptions dataflowBlockOptions);

  /// <summary>Signals to the dataflow block that it shouldn't accept or produce any more messages and shouldn't consume any more postponed messages.</summary>
  public void Complete();

  /// <summary>Posts an item to the target dataflow block.</summary>
  /// <param name="item">The item being offered to the target.</param>
  /// <returns>`true` if the item is posted to the dataflow block; otherwise, `false`.</returns>
  public bool Post(TInput item);

  /// <summary>Returns a string that represents the formatted name of this `System.Threading.Tasks.Dataflow.IDataflowBlock` instance.</summary>
  /// <returns>A string that represents the formatted name of this `System.Threading.Tasks.Dataflow.IDataflowBlock` instance.</returns>
  public string ToString();
}
