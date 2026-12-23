using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.DownloadStringCompleted` event.</summary>
public class DownloadStringCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets the data that is downloaded by a `erload:System.Net.WebClient.DownloadStringAsync` method.</summary>
  /// <returns>A `System.String` that contains the downloaded data.</returns>
  public string Result { get; }
}
