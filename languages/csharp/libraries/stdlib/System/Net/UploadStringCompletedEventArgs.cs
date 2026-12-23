using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.UploadStringCompleted` event.</summary>
public class UploadStringCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets the server reply to a string upload operation that is started by calling an `erload:System.Net.WebClient.UploadStringAsync` method.</summary>
  /// <returns>A `System.Byte` array that contains the server reply.</returns>
  public string Result { get; }
}
