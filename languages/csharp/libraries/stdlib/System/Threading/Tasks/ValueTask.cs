using System.Threading.Tasks;

/// <summary>Provides an awaitable result of an asynchronous operation.</summary>
public struct ValueTask {

  /// <summary>Gets a task that has already completed successfully.</summary>
  public static ValueTask CompletedTask { get; }

  /// <summary>Gets a value that indicates whether this object represents a canceled operation.</summary>
  /// <returns>`true` if this object represents a canceled operation; otherwise, `false`.</returns>
  public bool IsCanceled { get; }

  /// <summary>Gets a value that indicates whether this object represents a completed operation.</summary>
  /// <returns>`true` if this object represents a completed operation; otherwise, `false`.</returns>
  public bool IsCompleted { get; }

  /// <summary>Gets a value that indicates whether this object represents a successfully completed operation.</summary>
  /// <returns>`true` if this object represents a successfully completed operation; otherwise, `false`.</returns>
  public bool IsCompletedSuccessfully { get; }

  /// <summary>Gets a value that indicates whether this object represents a failed operation.</summary>
  /// <returns>`true` if this object represents a failed operation; otherwise, `false`.</returns>
  public bool IsFaulted { get; }

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.ValueTask` class using the supplied `System.Threading.Tasks.Sources.IValueTaskSource` object that represents the operation.</summary>
  /// <param name="source">An object that represents the operation.</param>
  /// <param name="token">An opaque value that is passed through to the `System.Threading.Tasks.Sources.IValueTaskSource`.</param>
  public ValueTask(IValueTaskSource source, short token);

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.ValueTask` class using the supplied task that represents the operation.</summary>
  /// <param name="task">The task that represents the operation.</param>
  public ValueTask(Task task);

  /// <summary>Retrieves a `System.Threading.Tasks.Task` object that represents this `System.Threading.Tasks.ValueTask`.</summary>
  /// <returns>The `System.Threading.Tasks.Task` object that is wrapped in this `System.Threading.Tasks.ValueTask` if one exists, or a new `System.Threading.Tasks.Task` object that represents the result.</returns>
  public Task AsTask();

  /// <summary>Configures an awaiter for this value.</summary>
  /// <param name="continueOnCapturedContext">`true` to attempt to marshal the continuation back to the captured context; otherwise, `false`.</param>
  /// <returns>The configured awaiter.</returns>
  public ConfiguredValueTaskAwaitable ConfigureAwait(bool continueOnCapturedContext);

  /// <summary>Determines whether the specified object is equal to the current `System.Threading.Tasks.ValueTask` instance.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the specified `System.Threading.Tasks.ValueTask` object is equal to the current `System.Threading.Tasks.ValueTask` object.</summary>
  /// <param name="other">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(ValueTask other);

  /// <summary>Creates a `System.Threading.Tasks.ValueTask` that has completed due to cancellation with the specified cancellation token.</summary>
  /// <param name="cancellationToken">The cancellation token with which to complete the task.</param>
  /// <returns>The canceled task.</returns>
  public static ValueTask FromCanceled(CancellationToken cancellationToken);

  /// <summary>Creates a `System.Threading.Tasks.ValueTask` that has completed due to cancellation with the specified cancellation token.</summary>
  /// <param name="cancellationToken">The cancellation token with which to complete the task.</param>
  /// <returns>The canceled task.</returns>
  public static ValueTask<TResult> FromCanceled<TResult>(CancellationToken cancellationToken);

  /// <summary>Creates a `System.Threading.Tasks.ValueTask` that has completed with the specified exception.</summary>
  /// <param name="exception">The exception with which to complete the task.</param>
  /// <returns>The faulted task.</returns>
  public static ValueTask FromException(Exception exception);

  /// <summary>Creates a `System.Threading.Tasks.ValueTask` that has completed with the specified exception.</summary>
  /// <param name="exception">The exception with which to complete the task.</param>
  /// <returns>The faulted task.</returns>
  public static ValueTask<TResult> FromException<TResult>(Exception exception);

  /// <summary>Creates a `System.Threading.Tasks.ValueTask` that's completed successfully with the specified result.</summary>
  /// <param name="result">The result to store into the completed task.</param>
  /// <returns>The successfully completed task.</returns>
  public static ValueTask<TResult> FromResult<TResult>(TResult result);

  /// <summary>Creates an awaiter for this value.</summary>
  /// <returns>The awaiter.</returns>
  public ValueTaskAwaiter GetAwaiter();

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Gets a `System.Threading.Tasks.ValueTask` that may be used at any point in the future.</summary>
  /// <returns>The preserved `System.Threading.Tasks.ValueTask`.</returns>
  public ValueTask Preserve();
}
