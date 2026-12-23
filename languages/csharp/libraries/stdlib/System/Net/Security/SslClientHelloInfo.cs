using System.Net.Security;

/// <summary>This struct contains information from received TLS Client Hello frame.</summary>
public struct SslClientHelloInfo {

  /// <summary>Gets the host server specified by the client.</summary>
  public string ServerName { get; }

  /// <summary>Gets the TLS/SSL protocols offered by client.</summary>
  /// <returns>A bitwise combination of the enumeration values that specify the TLS or SSL protocols.</returns>
  public SslProtocols SslProtocols { get; }

  /// <summary>Initializes a new instance of the `System.Net.Security.SslClientHelloInfo`.</summary>
  /// <param name="serverName">Host server value specified by the client.</param>
  /// <param name="sslProtocols">TLS/SSL protocols offered by the client.</param>
  public SslClientHelloInfo(string serverName, SslProtocols sslProtocols);
}
