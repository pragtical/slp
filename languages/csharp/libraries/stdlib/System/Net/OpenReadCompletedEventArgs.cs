using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.OpenReadCompleted` event.</summary>
public class OpenReadCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets a readable stream that contains data downloaded by a `erload:System.Net.WebClient.DownloadDataAsync` method.</summary>
  /// <returns>A `System.IO.Stream` that contains the downloaded data.</returns>
  public Stream Result { get; }
}
