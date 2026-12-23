using System.Threading.Tasks.Sources;

/// <summary>Represents an object that can be wrapped by a `System.Threading.Tasks.ValueTask`.</summary>
public interface IValueTaskSource<TResult> {

  /// <summary>Gets the result of the `System.Threading.Tasks.Sources.IValueTaskSource`.</summary>
  /// <param name="token">An opaque value that was provided to the `System.Threading.Tasks.ValueTask` constructor.</param>
  /// <returns>The result of the `System.Threading.Tasks.Sources.IValueTaskSource`.</returns>
  public TResult GetResult(short token);

  /// <summary>Gets the status of the current operation.</summary>
  /// <param name="token">Opaque value that was provided to the `System.Threading.Tasks.ValueTask`'s constructor.</param>
  /// <returns>A value that indicates the status of the current operation.</returns>
  public ValueTaskSourceStatus GetStatus(short token);

  /// <summary>Schedules the continuation action for this `System.Threading.Tasks.Sources.IValueTaskSource`.</summary>
  /// <param name="continuation">The continuation to invoke when the operation has completed.</param>
  /// <param name="state">The state object to pass to `continuation` when it's invoked.</param>
  /// <param name="token">An opaque value that was provided to the `System.Threading.Tasks.ValueTask` constructor.</param>
  /// <param name="flags">The flags describing the behavior of the continuation.</param>
  public void OnCompleted(Action<object> continuation, object state, short token, ValueTaskSourceOnCompletedFlags flags);
}
