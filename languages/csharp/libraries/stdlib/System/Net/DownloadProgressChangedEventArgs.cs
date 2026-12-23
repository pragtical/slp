using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.DownloadProgressChanged` event of a `System.Net.WebClient`.</summary>
public class DownloadProgressChangedEventArgs : ProgressChangedEventArgs {

  /// <summary>Gets the number of bytes received.</summary>
  /// <returns>An `System.Int64` value that indicates the number of bytes received.</returns>
  public long BytesReceived { get; }

  /// <summary>Gets the total number of bytes in a `System.Net.WebClient` data download operation.</summary>
  /// <returns>An `System.Int64` value that indicates the number of bytes that will be received.</returns>
  public long TotalBytesToReceive { get; }
}
