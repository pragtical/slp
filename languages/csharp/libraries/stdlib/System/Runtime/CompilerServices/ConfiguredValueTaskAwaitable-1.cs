using System.Runtime.CompilerServices;

/// <summary>Provides an awaitable type that enables configured awaits on a `System.Threading.Tasks.ValueTask`.</summary>
public struct ConfiguredValueTaskAwaitable<TResult> {

  /// <summary>Returns an awaiter for this `System.Runtime.CompilerServices.ConfiguredValueTaskAwaitable` instance.</summary>
  /// <returns>The awaiter for this instance.</returns>
  public ConfiguredValueTaskAwaiter<TResult> GetAwaiter();

  /// <summary>Provides an awaiter for a `System.Runtime.CompilerServices.ConfiguredValueTaskAwaitable`.</summary>
  public struct ConfiguredValueTaskAwaiter<TResult> {

    /// <summary>Gets a value that indicates whether the `System.Runtime.CompilerServices.ConfiguredValueTaskAwaitable` has completed.</summary>
    /// <returns>`true` if the `System.Runtime.CompilerServices.ConfiguredValueTaskAwaitable` has completed; otherwise, `false`.</returns>
    public bool IsCompleted { get; }

    /// <summary>Gets the result of the `System.Threading.Tasks.ValueTask`.</summary>
    /// <returns>The result of the `System.Threading.Tasks.ValueTask`.</returns>
    public TResult GetResult();

    /// <summary>Schedules the continuation action for the `System.Runtime.CompilerServices.ConfiguredValueTaskAwaitable`.</summary>
    /// <param name="continuation">The continuation action for the `System.Runtime.CompilerServices.ConfiguredValueTaskAwaitable`.</param>
    public void OnCompleted(Action continuation);

    /// <summary>Schedules the continuation action for the `System.Runtime.CompilerServices.ConfiguredValueTaskAwaitable`.</summary>
    /// <param name="continuation">The continuation action for the `System.Runtime.CompilerServices.ConfiguredValueTaskAwaitable`.</param>
    public void UnsafeOnCompleted(Action continuation);
  }
}
