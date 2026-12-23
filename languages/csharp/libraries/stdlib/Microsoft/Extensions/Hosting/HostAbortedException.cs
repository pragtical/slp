using Microsoft.Extensions.Hosting;

/// <summary>The exception that is thrown when an `Microsoft.Extensions.Hosting.IHost` is stopped to indicate the Host is stopping gracefully. This exception should not be thrown or handled by user code.</summary>
public class HostAbortedException : Exception {

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Hosting.HostAbortedException` class with a system-supplied error message.</summary>
  public HostAbortedException();

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Hosting.HostAbortedException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public HostAbortedException(string message);

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Hosting.HostAbortedException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public HostAbortedException(string message, Exception innerException);
}
