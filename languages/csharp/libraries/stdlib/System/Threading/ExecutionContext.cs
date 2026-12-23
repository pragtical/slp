using System.Threading;

/// <summary>Manages the execution context for the current thread. This class cannot be inherited.</summary>
public class ExecutionContext {

  /// <summary>Captures the execution context from the current thread.</summary>
  /// <returns>An `System.Threading.ExecutionContext` object representing the execution context for the current thread.</returns>
  public static ExecutionContext Capture();

  /// <summary>Creates a copy of the current execution context.</summary>
  /// <exception cref="T:System.InvalidOperationException">This context cannot be copied because it is used. Only newly captured contexts can be copied.</exception>
  /// <returns>An `System.Threading.ExecutionContext` object representing the current execution context.</returns>
  public ExecutionContext CreateCopy();

  /// <summary>Releases all resources used by the current instance of the `System.Threading.ExecutionContext` class.</summary>
  public void Dispose();

  /// <summary>Sets the specified `System.Runtime.Serialization.SerializationInfo` object with the logical context information needed to recreate an instance of the current execution context.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` object to be populated with serialization information.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` structure representing the destination context of the serialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Indicates whether the flow of the execution context is currently suppressed.</summary>
  /// <returns>`true` if the flow is suppressed; otherwise, `false`.</returns>
  public static bool IsFlowSuppressed();

  /// <summary>Restores a captured execution context on to the current thread.</summary>
  /// <param name="executionContext">The ExecutionContext to set.</param>
  /// <exception cref="T:System.InvalidOperationException">`executionContext` is `null`.</exception>
  public static void Restore(ExecutionContext executionContext);

  /// <summary>Restores the flow of the execution context across asynchronous threads.</summary>
  /// <exception cref="T:System.InvalidOperationException">The context flow cannot be restored because it is not being suppressed.</exception>
  public static void RestoreFlow();

  /// <summary>Runs a method in a specified execution context on the current thread.</summary>
  /// <param name="executionContext">The `System.Threading.ExecutionContext` to set.</param>
  /// <param name="callback">A `System.Threading.ContextCallback` delegate that represents the method to be run in the provided execution context.</param>
  /// <param name="state">The object to pass to the callback method.</param>
  /// <exception cref="T:System.InvalidOperationException">`executionContext` is `null`. -or- `executionContext` was not acquired through a capture operation. -or- `executionContext` has already been used as the argument to a `System.Threading.ExecutionContext.Run(System.Threading.ExecutionContext,System.Threading.ContextCallback,System.Object)` call.</exception>
  public static void Run(ExecutionContext executionContext, ContextCallback callback, object state);

  /// <summary>Suppresses the flow of the execution context across asynchronous threads.</summary>
  /// <exception cref="T:System.InvalidOperationException">The context flow is already suppressed.</exception>
  /// <returns>An `System.Threading.AsyncFlowControl` structure for restoring the flow.</returns>
  public static AsyncFlowControl SuppressFlow();
}
