using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.UploadDataCompleted` event.</summary>
public class UploadDataCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets the server reply to a data upload operation started by calling an `erload:System.Net.WebClient.UploadDataAsync` method.</summary>
  /// <returns>A `System.Byte` array containing the server reply.</returns>
  public byte[] Result { get; }
}
