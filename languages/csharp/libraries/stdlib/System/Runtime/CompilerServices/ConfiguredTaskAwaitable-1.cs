using System.Runtime.CompilerServices;

/// <summary>Provides an awaitable object that enables configured awaits on a task.</summary>
public struct ConfiguredTaskAwaitable<TResult> {

  /// <summary>Returns an awaiter for this awaitable object.</summary>
  /// <returns>The awaiter.</returns>
  public ConfiguredTaskAwaiter<TResult> GetAwaiter();

  /// <summary>Provides an awaiter for an awaitable object(`System.Runtime.CompilerServices.ConfiguredTaskAwaitable`).</summary>
  public struct ConfiguredTaskAwaiter<TResult> {

    /// <summary>Gets a value that specifies whether the task being awaited has been completed.</summary>
    /// <exception cref="T:System.NullReferenceException">The awaiter was not properly initialized.</exception>
    /// <returns>`true` if the task being awaited has been completed; otherwise, `false`.</returns>
    public bool IsCompleted { get; }

    /// <summary>Ends the await on the completed task.</summary>
    /// <exception cref="T:System.NullReferenceException">The awaiter was not properly initialized.</exception>
    /// <exception cref="T:System.OperationCanceledException">The task was canceled.</exception>
    /// <exception cref="T:System.Exception">The task completed in a faulted state.</exception>
    /// <exception cref="T:System.Threading.Tasks.TaskCanceledException">The task was canceled.</exception>
    /// <returns>The result of the completed task.</returns>
    public TResult GetResult();

    /// <summary>Schedules the continuation action for the task associated with this awaiter.</summary>
    /// <param name="continuation">The action to invoke when the await operation completes.</param>
    /// <exception cref="T:System.ArgumentNullException">The `continuation` argument is `null`.</exception>
    /// <exception cref="T:System.NullReferenceException">The awaiter was not properly initialized.</exception>
    public void OnCompleted(Action continuation);

    /// <summary>Schedules the continuation action for the task associated with this awaiter.</summary>
    /// <param name="continuation">The action to invoke when the await operation completes.</param>
    /// <exception cref="T:System.ArgumentNullException">The `continuation` argument is `null`.</exception>
    /// <exception cref="T:System.NullReferenceException">The awaiter was not properly initialized.</exception>
    public void UnsafeOnCompleted(Action continuation);
  }
}
