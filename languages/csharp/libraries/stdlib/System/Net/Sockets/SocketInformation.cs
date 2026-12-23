using System.Net.Sockets;

/// <summary>Encapsulates the information that is necessary to duplicate a `System.Net.Sockets.Socket`.</summary>
public struct SocketInformation {

  /// <summary>Gets or sets the options for a `System.Net.Sockets.Socket`.</summary>
  /// <returns>A `System.Net.Sockets.SocketInformationOptions` instance.</returns>
  public SocketInformationOptions Options { get; set; }

  /// <summary>Gets or sets the protocol information for a `System.Net.Sockets.Socket`.</summary>
  /// <returns>An array of type `System.Byte`.</returns>
  public byte[] ProtocolInformation { get; set; }
}
