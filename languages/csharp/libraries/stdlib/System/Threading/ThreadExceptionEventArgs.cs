using System.Threading;

/// <summary>Provides data for the `System.Windows.Forms.Application.ThreadException` event.</summary>
public class ThreadExceptionEventArgs : EventArgs {

  /// <summary>Gets the `System.Exception` that occurred.</summary>
  /// <returns>The `System.Exception` that occurred.</returns>
  public Exception Exception { get; }

  /// <summary>Initializes a new instance of the `System.Threading.ThreadExceptionEventArgs` class.</summary>
  /// <param name="t">The `System.Exception` that occurred.</param>
  public ThreadExceptionEventArgs(Exception t);
}
