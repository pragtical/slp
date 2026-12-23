using System.Threading.Tasks;

/// <summary>Provides a value type that wraps a `System.Threading.Tasks.Task` and a `TResult`, only one of which is used.</summary>
public struct ValueTask<TResult> {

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

  /// <summary>Gets the result.</summary>
  /// <returns>The result.</returns>
  public TResult Result { get; }

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.ValueTask` class with a `System.Threading.Tasks.Sources.IValueTaskSource` object that represents the operation.</summary>
  /// <param name="source">The source.</param>
  /// <param name="token">An opaque value that is passed to the `System.Threading.Tasks.Sources.IValueTaskSource`.</param>
  public ValueTask(IValueTaskSource<TResult> source, short token);

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.ValueTask` class using the supplied task that represents the operation.</summary>
  /// <param name="task">The task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `task` argument is `null`.</exception>
  public ValueTask(Task<TResult> task);

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.ValueTask` class using the supplied result of a successful operation.</summary>
  /// <param name="result">The result.</param>
  public ValueTask(TResult result);

  /// <summary>Retrieves a `System.Threading.Tasks.Task` object that represents this `System.Threading.Tasks.ValueTask`.</summary>
  /// <returns>The `System.Threading.Tasks.Task` object that is wrapped in this `System.Threading.Tasks.ValueTask` if one exists, or a new `System.Threading.Tasks.Task` object that represents the result.</returns>
  public Task<TResult> AsTask();

  /// <summary>Configures an awaiter for this value.</summary>
  /// <param name="continueOnCapturedContext">`true` to attempt to marshal the continuation back to the captured context; otherwise, `false`.</param>
  /// <returns>The configured awaiter.</returns>
  public ConfiguredValueTaskAwaitable<TResult> ConfigureAwait(bool continueOnCapturedContext);

  /// <summary>Determines whether the specified object is equal to the current object.</summary>
  /// <param name="obj">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the specified `System.Threading.Tasks.ValueTask` object is equal to the current `System.Threading.Tasks.ValueTask` object.</summary>
  /// <param name="other">The object to compare with the current object.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(ValueTask<TResult> other);

  /// <summary>Creates an awaiter for this value.</summary>
  /// <returns>The awaiter.</returns>
  public ValueTaskAwaiter<TResult> GetAwaiter();

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Gets a `System.Threading.Tasks.ValueTask` that may be used at any point in the future.</summary>
  /// <returns>A task object for future use.</returns>
  public ValueTask<TResult> Preserve();

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
