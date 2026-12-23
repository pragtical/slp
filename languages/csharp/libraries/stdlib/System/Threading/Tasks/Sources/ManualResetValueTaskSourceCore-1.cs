using System.Threading.Tasks.Sources;

/// <summary>Provides the core logic for implementing a manual-reset `System.Threading.Tasks.Sources.IValueTaskSource` or `System.Threading.Tasks.Sources.IValueTaskSource`.</summary>
public struct ManualResetValueTaskSourceCore<TResult> {

  /// <summary>Gets or sets whether to force continuations to run asynchronously.</summary>
  /// <returns>`true` to force continuations to run asynchronously; otherwise, `false`.</returns>
  public bool RunContinuationsAsynchronously { get; set; }

  /// <summary>Gets the operation version.</summary>
  /// <returns>The operation version.</returns>
  public short Version { get; }

  /// <summary>Gets the result of the operation.</summary>
  /// <param name="token">Opaque value that was provided to the `System.Threading.Tasks.ValueTask`'s constructor.</param>
  /// <returns>The result of the operation.</returns>
  public TResult GetResult(short token);

  /// <summary>Gets the status of the operation.</summary>
  /// <param name="token">Opaque value that was provided to the `System.Threading.Tasks.ValueTask`'s constructor.</param>
  /// <returns>A value that indicates the status of the operation.</returns>
  public ValueTaskSourceStatus GetStatus(short token);

  /// <summary>Schedules the continuation action for this operation.</summary>
  /// <param name="continuation">The continuation to invoke when the operation has completed.</param>
  /// <param name="state">The state object to pass to `continuation` when it's invoked.</param>
  /// <param name="token">Opaque value that was provided to the `System.Threading.Tasks.ValueTask`'s constructor.</param>
  /// <param name="flags">The flags describing the behavior of the continuation.</param>
  public void OnCompleted(Action<object> continuation, object state, short token, ValueTaskSourceOnCompletedFlags flags);

  /// <summary>Resets to prepare for the next operation.</summary>
  public void Reset();

  /// <summary>Completes with an error.</summary>
  /// <param name="error">The exception to set.</param>
  public void SetException(Exception error);

  /// <summary>Completes with a successful result.</summary>
  /// <param name="result">The result.</param>
  public void SetResult(TResult result);
}
