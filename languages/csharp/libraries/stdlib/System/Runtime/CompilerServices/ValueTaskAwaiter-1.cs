using System.Runtime.CompilerServices;

/// <summary>Provides an awaiter for a `System.Threading.Tasks.ValueTask`.</summary>
public struct ValueTaskAwaiter<TResult> {

  /// <summary>Gets a value that indicates whether the `System.Threading.Tasks.ValueTask` has completed.</summary>
  /// <returns>`true` if the `System.Threading.Tasks.ValueTask` has completed; otherwise, `false`.</returns>
  public bool IsCompleted { get; }

  /// <summary>Gets the result of the ValueTask.</summary>
  /// <returns>The result of the completed task.</returns>
  public TResult GetResult();

  /// <summary>Schedules the continuation action for this `System.Threading.Tasks.ValueTask`.</summary>
  /// <param name="continuation">The action to perform when the wait operation completes.</param>
  public void OnCompleted(Action continuation);

  /// <summary>Schedules the continuation action for this ValueTask.</summary>
  /// <param name="continuation">The continuation action for this `System.Threading.Tasks.ValueTask`.</param>
  public void UnsafeOnCompleted(Action continuation);
}
