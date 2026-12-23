using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.UploadValuesCompleted` event.</summary>
public class UploadValuesCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets the server reply to a data upload operation started by calling an `erload:System.Net.WebClient.UploadValuesAsync` method.</summary>
  /// <returns>A `System.Byte` array containing the server reply.</returns>
  public byte[] Result { get; }
}
