using System.Threading;

/// <summary>Provides the functionality that allows a common language runtime host to participate in the flow, or migration, of the execution context.</summary>
public class HostExecutionContextManager {

  /// <summary>Initializes a new instance of the `System.Threading.HostExecutionContextManager` class.</summary>
  public HostExecutionContextManager();

  /// <summary>Captures the host execution context from the current thread.</summary>
  /// <returns>A `System.Threading.HostExecutionContext` object representing the host execution context of the current thread.</returns>
  public HostExecutionContext Capture();

  /// <summary>Restores the host execution context to its prior state.</summary>
  /// <param name="previousState">The previous context state to revert to.</param>
  /// <exception cref="T:System.InvalidOperationException">`previousState` is `null`. -or- `previousState` was not created on the current thread. -or- `previousState` is not the last state for the `System.Threading.HostExecutionContext`.</exception>
  public void Revert(object previousState);

  /// <summary>Sets the current host execution context to the specified host execution context.</summary>
  /// <param name="hostExecutionContext">The `System.Threading.HostExecutionContext` to be set.</param>
  /// <exception cref="T:System.InvalidOperationException">`hostExecutionContext` was not acquired through a capture operation. -or- `hostExecutionContext` has been the argument to a previous `System.Threading.HostExecutionContextManager.SetHostExecutionContext(System.Threading.HostExecutionContext)` method call.</exception>
  /// <returns>An object for restoring the `System.Threading.HostExecutionContext` to its previous state.</returns>
  public object SetHostExecutionContext(HostExecutionContext hostExecutionContext);
}
