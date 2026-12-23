using System.Net;

/// <summary>Provides the interface for retrieving credentials for a host, port, and authentication type.</summary>
public interface ICredentialsByHost {

  /// <summary>Returns the credential for the specified host, port, and authentication protocol.</summary>
  /// <param name="host">The host computer that is authenticating the client.</param>
  /// <param name="port">The port on `host` that the client will communicate with.</param>
  /// <param name="authenticationType">The authentication protocol.</param>
  /// <returns>A `System.Net.NetworkCredential` for the specified host, port, and authentication protocol, or `null` if there are no credentials available for the specified host, port, and authentication protocol.</returns>
  public NetworkCredential GetCredential(string host, int port, string authenticationType);
}
