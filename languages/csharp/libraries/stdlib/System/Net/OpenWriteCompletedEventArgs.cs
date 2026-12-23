using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.OpenWriteCompleted` event.</summary>
public class OpenWriteCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets a writable stream that is used to send data to a server.</summary>
  /// <returns>A `System.IO.Stream` where you can write data to be uploaded.</returns>
  public Stream Result { get; }
}
