using System.Threading.Tasks;

/// <summary>Provides data for the event that is raised when a faulted `System.Threading.Tasks.Task`'s exception goes unobserved.</summary>
public class UnobservedTaskExceptionEventArgs : EventArgs {

  /// <summary>Gets the exception that went unobserved.</summary>
  /// <returns>The exception that went unobserved.</returns>
  public AggregateException Exception { get; }

  /// <summary>Gets a value that indicates whether this exception has been marked as "observed."</summary>
  /// <returns>`true` if this exception has been marked as "observed"; otherwise `false`.</returns>
  public bool Observed { get; }

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.UnobservedTaskExceptionEventArgs` class with the unobserved exception.</summary>
  /// <param name="exception">The Exception that has gone unobserved.</param>
  public UnobservedTaskExceptionEventArgs(AggregateException exception);

  /// <summary>Marks the `System.Threading.Tasks.UnobservedTaskExceptionEventArgs.Exception` as "observed," thus preventing it from triggering exception escalation policy, which, by default, terminates the process.</summary>
  public void SetObserved();
}
