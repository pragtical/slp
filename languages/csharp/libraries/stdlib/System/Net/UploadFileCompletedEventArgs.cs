using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.UploadFileCompleted` event.</summary>
public class UploadFileCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets the server reply to a data upload operation that is started by calling an `erload:System.Net.WebClient.UploadFileAsync` method.</summary>
  /// <returns>A `System.Byte` array that contains the server reply.</returns>
  public byte[] Result { get; }
}
