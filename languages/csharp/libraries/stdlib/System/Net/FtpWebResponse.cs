using System.Net;

/// <summary>Encapsulates a File Transfer Protocol (FTP) server's response to a request.</summary>
public class FtpWebResponse : WebResponse {

  /// <summary>Gets the message sent by the FTP server when a connection is established prior to logon.</summary>
  /// <returns>A `System.String` that contains the banner message sent by the server; otherwise, `System.String.Empty` if no message is sent.</returns>
  public string BannerMessage { get; }

  /// <summary>Gets the length of the data received from the FTP server.</summary>
  /// <returns>An `System.Int64` value that contains the number of bytes of data received from the FTP server.</returns>
  public long ContentLength { get; }

  /// <summary>Gets the message sent by the server when the FTP session is ending.</summary>
  /// <returns>A `System.String` that contains the exit message sent by the server; otherwise, `System.String.Empty` if no message is sent.</returns>
  public string ExitMessage { get; }

  /// <summary>Gets an empty `System.Net.WebHeaderCollection` object.</summary>
  /// <returns>An empty `System.Net.WebHeaderCollection` object.</returns>
  public WebHeaderCollection Headers { get; }

  /// <summary>Gets the date and time that a file on an FTP server was last modified.</summary>
  /// <returns>A `System.DateTime` that contains the last modified date and time for a file.</returns>
  public DateTime LastModified { get; }

  /// <summary>Gets the URI that sent the response to the request.</summary>
  /// <returns>A `System.Uri` instance that identifies the resource associated with this response.</returns>
  public Uri ResponseUri { get; }

  /// <summary>Gets the most recent status code sent from the FTP server.</summary>
  /// <returns>An `System.Net.FtpStatusCode` value that indicates the most recent status code returned with this response.</returns>
  public FtpStatusCode StatusCode { get; }

  /// <summary>Gets text that describes a status code sent from the FTP server.</summary>
  /// <returns>A `System.String` instance that contains the status code and message returned with this response.</returns>
  public string StatusDescription { get; }

  /// <summary>Gets a value that indicates whether the `System.Net.FtpWebResponse.Headers` property is supported by the `System.Net.FtpWebResponse` instance.</summary>
  /// <returns>Returns `System.Boolean`. `true` if the `System.Net.FtpWebResponse.Headers` property is supported by the `System.Net.FtpWebResponse` instance; otherwise, `false`.</returns>
  public bool SupportsHeaders { get; }

  /// <summary>Gets the message sent by the FTP server when authentication is complete.</summary>
  /// <returns>A `System.String` that contains the welcome message sent by the server; otherwise, `System.String.Empty` if no message is sent.</returns>
  public string WelcomeMessage { get; }

  /// <summary>Frees the resources held by the response.</summary>
  public void Close();

  /// <summary>Retrieves the stream that contains response data sent from an FTP server.</summary>
  /// <exception cref="T:System.InvalidOperationException">The response did not return a data stream.</exception>
  /// <returns>A readable `System.IO.Stream` instance that contains data returned with the response; otherwise, `System.IO.Stream.Null` if no response data was returned by the server.</returns>
  public Stream GetResponseStream();
}
