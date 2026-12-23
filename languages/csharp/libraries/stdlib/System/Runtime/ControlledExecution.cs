using System.Runtime;

/// <summary>Enables code to be run and aborted asynchronously.</summary>
public class ControlledExecution {

  /// <summary>Runs code that can be aborted asynchronously.</summary>
  /// <param name="action">The delegate that represents the code to execute.</param>
  /// <param name="cancellationToken">The cancellation token that can be used to abort execution.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">The method is not supported on this platform.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current thread is already running the `System.Runtime.ControlledExecution.Run(System.Action,System.Threading.CancellationToken)` method.</exception>
  /// <exception cref="T:System.OperationCanceledException">The execution was aborted.</exception>
  public static void Run(Action action, CancellationToken cancellationToken);
}
