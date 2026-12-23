using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.DownloadDataCompleted` event.</summary>
public class DownloadDataCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets the data that is downloaded by a `erload:System.Net.WebClient.DownloadDataAsync` method.</summary>
  /// <returns>A `System.Byte` array that contains the downloaded data.</returns>
  public byte[] Result { get; }
}
