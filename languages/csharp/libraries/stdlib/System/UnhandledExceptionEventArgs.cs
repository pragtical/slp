using System;

/// <summary>Provides data for the event that is raised when there is an exception that is not handled in any application domain.</summary>
public class UnhandledExceptionEventArgs : EventArgs {

  /// <summary>Gets the unhandled exception object.</summary>
  /// <returns>The unhandled exception object.</returns>
  public object ExceptionObject { get; }

  /// <summary>Gets a value that indicates whether the common language runtime is terminating.</summary>
  /// <returns>`true` if the runtime is terminating; otherwise, `false`.</returns>
  public bool IsTerminating { get; }

  /// <summary>Initializes a new instance of the `System.UnhandledExceptionEventArgs` class with the exception object and a common language runtime termination flag.</summary>
  /// <param name="exception">The exception that is not handled.</param>
  /// <param name="isTerminating">`true` if the runtime is terminating; otherwise, `false`.</param>
  public UnhandledExceptionEventArgs(object exception, bool isTerminating);
}
