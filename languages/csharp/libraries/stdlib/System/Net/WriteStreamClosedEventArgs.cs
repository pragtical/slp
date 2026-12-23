using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.WriteStreamClosed` event.</summary>
public class WriteStreamClosedEventArgs : EventArgs {

  /// <summary>Gets the error value when a write stream is closed.</summary>
  /// <returns>Returns `System.Exception`.</returns>
  public Exception Error { get; }

  /// <summary>Initializes a new instance of the `System.Net.WriteStreamClosedEventArgs` class.</summary>
  public WriteStreamClosedEventArgs();
}
