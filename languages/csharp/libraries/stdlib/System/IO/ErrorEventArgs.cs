using System.IO;

/// <summary>Provides data for the `System.IO.FileSystemWatcher.Error` event.</summary>
public class ErrorEventArgs : EventArgs {

  /// <summary>Initializes a new instance of the `System.IO.ErrorEventArgs` class.</summary>
  /// <param name="exception">An `System.Exception` that represents the error that occurred.</param>
  public ErrorEventArgs(Exception exception);

  /// <summary>Gets the `System.Exception` that represents the error that occurred.</summary>
  /// <returns>An `System.Exception` that represents the error that occurred.</returns>
  public Exception GetException();
}
