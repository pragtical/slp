using System.Net.NetworkInformation;

/// <summary>The exception that is thrown when a `erload:System.Net.NetworkInformation.Ping.Send` or `erload:System.Net.NetworkInformation.Ping.SendAsync` method calls a method that throws an exception.</summary>
public class PingException : InvalidOperationException {

  /// <summary>Initializes a new instance of the `System.Net.NetworkInformation.PingException` class using the specified message.</summary>
  /// <param name="message">A `System.String` that describes the error.</param>
  public PingException(string message);

  /// <summary>Initializes a new instance of the `System.Net.NetworkInformation.PingException` class using the specified message and inner exception.</summary>
  /// <param name="message">A `System.String` that describes the error.</param>
  /// <param name="innerException">The exception that causes the current exception.</param>
  public PingException(string message, Exception innerException);
}
