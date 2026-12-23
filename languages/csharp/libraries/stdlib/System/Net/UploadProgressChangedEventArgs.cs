using System.Net;

/// <summary>Provides data for the `System.Net.WebClient.UploadProgressChanged` event of a `System.Net.WebClient`.</summary>
public class UploadProgressChangedEventArgs : ProgressChangedEventArgs {

  /// <summary>Gets the number of bytes received.</summary>
  /// <returns>An `System.Int64` value that indicates the number of bytes received.</returns>
  public long BytesReceived { get; }

  /// <summary>Gets the number of bytes sent.</summary>
  /// <returns>An `System.Int64` value that indicates the number of bytes sent.</returns>
  public long BytesSent { get; }

  /// <summary>Gets the total number of bytes in a `System.Net.WebClient` data upload operation.</summary>
  /// <returns>An `System.Int64` value that indicates the number of bytes that will be received.</returns>
  public long TotalBytesToReceive { get; }

  /// <summary>Gets the total number of bytes to send.</summary>
  /// <returns>An `System.Int64` value that indicates the number of bytes that will be sent.</returns>
  public long TotalBytesToSend { get; }
}
