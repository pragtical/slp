using System.Net.Sockets;

/// <summary>Specifies whether a `System.Net.Sockets.Socket` will remain connected after a call to the `System.Net.Sockets.Socket.Close` or `System.Net.Sockets.TcpClient.Close` methods and the length of time it will remain connected, if data remains to be sent.</summary>
public class LingerOption {

  /// <summary>Gets or sets a value that indicates whether to linger after the `System.Net.Sockets.Socket` is closed.</summary>
  /// <returns>`true` if the `System.Net.Sockets.Socket` should linger after `System.Net.Sockets.Socket.Close` is called; otherwise, `false`.</returns>
  public bool Enabled { get; set; }

  /// <summary>Gets or sets the amount of time to remain connected after calling the `System.Net.Sockets.Socket.Close` method if data remains to be sent.</summary>
  /// <returns>The amount of time, in seconds, to remain connected after calling `System.Net.Sockets.Socket.Close`.</returns>
  public int LingerTime { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.Sockets.LingerOption` class.</summary>
  /// <param name="enable">`true` to remain connected after the `System.Net.Sockets.Socket.Close` method is called; otherwise, `false`.</param>
  /// <param name="seconds">The number of seconds to remain connected after the `System.Net.Sockets.Socket.Close` method is called.</param>
  public LingerOption(bool enable, int seconds);

  /// <summary>Determines whether the specified object is equal to the current `System.Net.Sockets.LingerOption` instance.</summary>
  /// <param name="comparand">The object to compare with the current `System.Net.Sockets.LingerOption` instance.</param>
  /// <returns>`true` if the specified object is equal to the current `System.Net.Sockets.LingerOption` instance; otherwise, `false`.</returns>
  public bool Equals(object comparand);

  /// <summary>Returns a hash value for a `System.Net.Sockets.LingerOption` instance.</summary>
  /// <returns>An integer hash value.</returns>
  public int GetHashCode();
}
