using System.Net.Sockets;

/// <summary>Presents UDP receive result information from a call to the `System.Net.Sockets.UdpClient.ReceiveAsync` method.</summary>
public struct UdpReceiveResult {

  /// <summary>Gets a buffer with the data received in the UDP packet.</summary>
  /// <returns>A `System.Byte` array with the data received in the UDP packet.</returns>
  public byte[] Buffer { get; }

  /// <summary>Gets the remote endpoint from which the UDP packet was received.</summary>
  /// <returns>The remote endpoint from which the UDP packet was received.</returns>
  public IPEndPoint RemoteEndPoint { get; }

  /// <summary>Initializes a new instance of the `System.Net.Sockets.UdpReceiveResult` class.</summary>
  /// <param name="buffer">A buffer for data to receive in the UDP packet.</param>
  /// <param name="remoteEndPoint">The remote endpoint of the UDP packet.</param>
  public UdpReceiveResult(byte[] buffer, IPEndPoint remoteEndPoint);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="other">The object to compare with this instance.</param>
  /// <returns>`true` if `other` is an instance of `System.Net.Sockets.UdpReceiveResult` and equals the value of the instance; otherwise, `false`.</returns>
  public bool Equals(UdpReceiveResult other);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">The object to compare with this instance.</param>
  /// <returns>`true` if `obj` is an instance of `System.Net.Sockets.UdpReceiveResult` and equals the value of the instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();
}
