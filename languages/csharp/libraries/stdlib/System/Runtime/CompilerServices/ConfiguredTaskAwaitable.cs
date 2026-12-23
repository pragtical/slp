using System.Runtime.CompilerServices;

/// <summary>Provides an awaitable object that enables configured awaits on a task.</summary>
public struct ConfiguredTaskAwaitable {

  /// <summary>Returns an awaiter for this awaitable object.</summary>
  /// <returns>The awaiter.</returns>
  public ConfiguredTaskAwaiter GetAwaiter();

  /// <summary>Provides an awaiter for an awaitable (`System.Runtime.CompilerServices.ConfiguredTaskAwaitable`) object.</summary>
  public struct ConfiguredTaskAwaiter {

    /// <summary>Gets a value that specifies whether the task being awaited is completed.</summary>
    /// <exception cref="T:System.NullReferenceException">The awaiter was not properly initialized.</exception>
    /// <returns>`true` if the task being awaited is completed; otherwise, `false`.</returns>
    public bool IsCompleted { get; }

    /// <summary>Ends the await on the completed task.</summary>
    /// <exception cref="T:System.NullReferenceException">The awaiter was not properly initialized.</exception>
    /// <exception cref="T:System.OperationCanceledException">The task was canceled.</exception>
    /// <exception cref="T:System.Exception">The task completed in a faulted state.</exception>
    /// <exception cref="T:System.Threading.Tasks.TaskCanceledException">The task was canceled.</exception>
    public void GetResult();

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
