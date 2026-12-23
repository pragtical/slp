using System.Runtime.CompilerServices;

/// <summary>Represents an object that waits for the completion of an asynchronous task and provides a parameter for the result.</summary>
public struct TaskAwaiter<TResult> {

  /// <summary>Gets a value that indicates whether the asynchronous task has completed.</summary>
  /// <exception cref="T:System.NullReferenceException">The `System.Runtime.CompilerServices.TaskAwaiter` object was not properly initialized.</exception>
  /// <returns>`true` if the task has completed; otherwise, `false`.</returns>
  public bool IsCompleted { get; }

  /// <summary>Ends the wait for the completion of the asynchronous task.</summary>
  /// <exception cref="T:System.NullReferenceException">The `System.Runtime.CompilerServices.TaskAwaiter` object was not properly initialized.</exception>
  /// <exception cref="T:System.OperationCanceledException">The task was canceled.</exception>
  /// <exception cref="T:System.Exception">The task completed in a `System.Threading.Tasks.TaskStatus.Faulted` state.</exception>
  /// <exception cref="T:System.Threading.Tasks.TaskCanceledException">The task was canceled.</exception>
  /// <returns>The result of the completed task.</returns>
  public TResult GetResult();

  /// <summary>Sets the action to perform when the `System.Runtime.CompilerServices.TaskAwaiter` object stops waiting for the asynchronous task to complete.</summary>
  /// <param name="continuation">The action to perform when the wait operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`continuation` is `null`.</exception>
  /// <exception cref="T:System.NullReferenceException">The `System.Runtime.CompilerServices.TaskAwaiter` object was not properly initialized.</exception>
  public void OnCompleted(Action continuation);

  /// <summary>Schedules the continuation action for the asynchronous task associated with this awaiter.</summary>
  /// <param name="continuation">The action to invoke when the await operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">`continuation` is `null`.</exception>
  /// <exception cref="T:System.NullReferenceException">The awaiter was not properly initialized.</exception>
  public void UnsafeOnCompleted(Action continuation);
}
