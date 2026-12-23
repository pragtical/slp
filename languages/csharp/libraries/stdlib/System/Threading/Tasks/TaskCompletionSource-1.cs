using System.Threading.Tasks;

/// <summary>Represents the producer side of a `System.Threading.Tasks.Task` unbound to a delegate, providing access to the consumer side through the `System.Threading.Tasks.TaskCompletionSource.Task` property.</summary>
public class TaskCompletionSource<TResult> {

  /// <summary>Gets the `System.Threading.Tasks.Task` created by this `System.Threading.Tasks.TaskCompletionSource`.</summary>
  /// <returns>Returns the `System.Threading.Tasks.Task` created by this `System.Threading.Tasks.TaskCompletionSource`.</returns>
  public Task<TResult> Task { get; }

  /// <summary>Creates a `System.Threading.Tasks.TaskCompletionSource`.</summary>
  public TaskCompletionSource();

  /// <summary>Creates a `System.Threading.Tasks.TaskCompletionSource` with the specified state.</summary>
  /// <param name="state">The state to use as the underlying `System.Threading.Tasks.Task`'s AsyncState.</param>
  public TaskCompletionSource(object state);

  /// <summary>Creates a `System.Threading.Tasks.TaskCompletionSource` with the specified state and options.</summary>
  /// <param name="state">The state to use as the underlying `System.Threading.Tasks.Task`'s AsyncState.</param>
  /// <param name="creationOptions">The options to use when creating the underlying `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` represent options invalid for use with a `System.Threading.Tasks.TaskCompletionSource`.</exception>
  public TaskCompletionSource(object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.TaskCompletionSource` with the specified options.</summary>
  /// <param name="creationOptions">The options to use when creating the underlying `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` represent options invalid for use with a `System.Threading.Tasks.TaskCompletionSource`.</exception>
  public TaskCompletionSource(TaskCreationOptions creationOptions);

  /// <summary>Transitions the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.Canceled` state.</summary>
  /// <exception cref="T:System.InvalidOperationException">The underlying `System.Threading.Tasks.Task` is already in one of the three final states: `System.Threading.Tasks.TaskStatus.RanToCompletion`, `System.Threading.Tasks.TaskStatus.Faulted`, or `System.Threading.Tasks.TaskStatus.Canceled`, or if the underlying `System.Threading.Tasks.Task` has already been disposed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.TaskCompletionSource.Task` was disposed.</exception>
  public void SetCanceled();

  /// <summary>Transitions the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.Canceled` state using the specified token.</summary>
  /// <param name="cancellationToken">The cancellation token with which to cancel the `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.InvalidOperationException">The underlying `System.Threading.Tasks.Task` is already in one of the three final states: `System.Threading.Tasks.TaskStatus.RanToCompletion`, `System.Threading.Tasks.TaskStatus.Faulted`, or `System.Threading.Tasks.TaskStatus.Canceled`.</exception>
  public void SetCanceled(CancellationToken cancellationToken);

  /// <summary>Transitions the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.Faulted` state and binds a collection of exception objects to it.</summary>
  /// <param name="exceptions">The collection of exceptions to bind to this `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.TaskCompletionSource.Task` was disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `exceptions` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">There are one or more null elements in `exceptions`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying `System.Threading.Tasks.Task` is already in one of the three final states: `System.Threading.Tasks.TaskStatus.RanToCompletion`, `System.Threading.Tasks.TaskStatus.Faulted`, or `System.Threading.Tasks.TaskStatus.Canceled`.</exception>
  public void SetException(IEnumerable<Exception> exceptions);

  /// <summary>Transitions the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.Faulted` state and binds it to a specified exception.</summary>
  /// <param name="exception">The exception to bind to this `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.TaskCompletionSource.Task` was disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `exception` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying `System.Threading.Tasks.Task` is already in one of the three final states: `System.Threading.Tasks.TaskStatus.RanToCompletion`, `System.Threading.Tasks.TaskStatus.Faulted`, or `System.Threading.Tasks.TaskStatus.Canceled`.</exception>
  public void SetException(Exception exception);

  /// <summary>Transitions the underlying `System.Threading.Tasks.Task` into the same completion state as the specified `completedTask`.</summary>
  /// <param name="completedTask">The completed task whose completion status (including result, exception, or cancellation information) should be copied to the underlying task.</param>
  /// <exception cref="T:System.ArgumentNullException">`completedTask` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`completedTask` is not completed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying `System.Threading.Tasks.Task` is already in one of the three final states: `System.Threading.Tasks.TaskStatus.RanToCompletion`, `System.Threading.Tasks.TaskStatus.Faulted`, or `System.Threading.Tasks.TaskStatus.Canceled`.</exception>
  public void SetFromTask(Task<TResult> completedTask);

  /// <summary>Transitions the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.RanToCompletion` state.</summary>
  /// <param name="result">The result value to bind to this `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.TaskCompletionSource.Task` was disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying `System.Threading.Tasks.Task` is already in one of the three final states: `System.Threading.Tasks.TaskStatus.RanToCompletion`, `System.Threading.Tasks.TaskStatus.Faulted`, or `System.Threading.Tasks.TaskStatus.Canceled`.</exception>
  public void SetResult(TResult result);

  /// <summary>Attempts to transition the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.Canceled` state.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.TaskCompletionSource.Task` was disposed.</exception>
  /// <returns>`true` if the operation was successful; false if the operation was unsuccessful or the object has already been disposed.</returns>
  public bool TrySetCanceled();

  /// <summary>Attempts to transition the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.Canceled` state and enables a cancellation token to be stored in the canceled task.</summary>
  /// <param name="cancellationToken">A cancellation token.</param>
  /// <returns>`true` if the operation is successful; otherwise, `false`.</returns>
  public bool TrySetCanceled(CancellationToken cancellationToken);

  /// <summary>Attempts to transition the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.Faulted` state and binds a collection of exception objects to it.</summary>
  /// <param name="exceptions">The collection of exceptions to bind to this `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.TaskCompletionSource.Task` was disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `exceptions` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">There are one or more null elements in `exceptions`. -or- The `exceptions` collection is empty.</exception>
  /// <returns>`true` if the operation was successful; otherwise, `false`.</returns>
  public bool TrySetException(IEnumerable<Exception> exceptions);

  /// <summary>Attempts to transition the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.Faulted` state and binds it to a specified exception.</summary>
  /// <param name="exception">The exception to bind to this `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.TaskCompletionSource.Task` was disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `exception` argument is `null`.</exception>
  /// <returns>`true` if the operation was successful; otherwise, `false`.</returns>
  public bool TrySetException(Exception exception);

  /// <summary>Attempts to transition the underlying `System.Threading.Tasks.Task` into the same completion state as the specified `completedTask`.</summary>
  /// <param name="completedTask">The completed task whose completion status (including result, exception, or cancellation information) should be copied to the underlying task.</param>
  /// <exception cref="T:System.ArgumentNullException">`completedTask` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`completedTask` is not completed.</exception>
  /// <returns>`true` if the operation was successful; otherwise, `false`.</returns>
  public bool TrySetFromTask(Task<TResult> completedTask);

  /// <summary>Attempts to transition the underlying `System.Threading.Tasks.Task` into the `System.Threading.Tasks.TaskStatus.RanToCompletion` state.</summary>
  /// <param name="result">The result value to bind to this `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.TaskCompletionSource.Task` was disposed.</exception>
  /// <returns>`true` if the operation was successful; otherwise, `false`.</returns>
  public bool TrySetResult(TResult result);
}
