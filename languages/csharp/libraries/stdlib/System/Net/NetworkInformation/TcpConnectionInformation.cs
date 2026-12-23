using System.Net.NetworkInformation;

/// <summary>Provides information about the Transmission Control Protocol (TCP) connections on the local computer.</summary>
public class TcpConnectionInformation {

  /// <summary>Gets the local endpoint of a Transmission Control Protocol (TCP) connection.</summary>
  /// <returns>An `System.Net.IPEndPoint` instance that contains the IP address and port on the local computer.</returns>
  public IPEndPoint LocalEndPoint { get; }

  /// <summary>Gets the remote endpoint of a Transmission Control Protocol (TCP) connection.</summary>
  /// <returns>An `System.Net.IPEndPoint` instance that contains the IP address and port on the remote computer.</returns>
  public IPEndPoint RemoteEndPoint { get; }

  /// <summary>Gets the state of this Transmission Control Protocol (TCP) connection.</summary>
  /// <returns>One of the `System.Net.NetworkInformation.TcpState` enumeration values.</returns>
  public TcpState State { get; }
}
