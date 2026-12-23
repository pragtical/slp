using System.Threading.Tasks.Dataflow;

/// <summary>Represents a dataflow block.</summary>
public interface IDataflowBlock {

  /// <summary>Gets a `System.Threading.Tasks.Task` that represents the asynchronous operation and completion of the dataflow block.</summary>
  /// <returns>The task.</returns>
  public Task Completion { get; }

  /// <summary>Signals to the `System.Threading.Tasks.Dataflow.IDataflowBlock` that it should not accept nor produce any more messages nor consume any more postponed messages.</summary>
  public void Complete();

  /// <summary>Causes the `System.Threading.Tasks.Dataflow.IDataflowBlock` to complete in a `System.Threading.Tasks.TaskStatus.Faulted` state.</summary>
  /// <param name="exception">The `System.Exception` that caused the faulting.</param>
  /// <exception cref="T:System.ArgumentNullException">The `exception` is `null`.</exception>
  public void Fault(Exception exception);
}
