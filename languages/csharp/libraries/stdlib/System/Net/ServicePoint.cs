using System.Net;

/// <summary>Provides connection management for HTTP connections.</summary>
public class ServicePoint {

  /// <summary>Gets the Uniform Resource Identifier (URI) of the server that this `System.Net.ServicePoint` object connects to.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Net.ServicePoint` is in host mode.</exception>
  /// <returns>An instance of the `System.Uri` class that contains the URI of the Internet server that this `System.Net.ServicePoint` object connects to.</returns>
  public Uri Address { get; }

  /// <summary>Specifies the delegate to associate a local `System.Net.IPEndPoint` with a `System.Net.ServicePoint`.</summary>
  /// <returns>A delegate that forces a `System.Net.ServicePoint` to use a particular local Internet Protocol (IP) address and port number. The default value is `null`.</returns>
  public BindIPEndPoint BindIPEndPointDelegate { get; set; }

  /// <summary>Gets the certificate received for this `System.Net.ServicePoint` object.</summary>
  /// <returns>An instance of the `System.Security.Cryptography.X509Certificates.X509Certificate` class that contains the security certificate received for this `System.Net.ServicePoint` object.</returns>
  public X509Certificate Certificate { get; }

  /// <summary>Gets the last client certificate sent to the server.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Certificate` object that contains the public values of the last client certificate sent to the server.</returns>
  public X509Certificate ClientCertificate { get; }

  /// <summary>Gets or sets the number of milliseconds after which an active `System.Net.ServicePoint` connection is closed.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is a negative number less than -1.</exception>
  /// <returns>A `System.Int32` that specifies the number of milliseconds that an active `System.Net.ServicePoint` connection remains open. The default is -1, which allows an active `System.Net.ServicePoint` connection to stay connected indefinitely. Set this property to 0 to force `System.Net.ServicePoint` connections to close after servicing a request.</returns>
  public int ConnectionLeaseTimeout { get; set; }

  /// <summary>Gets or sets the maximum number of connections allowed on this `System.Net.ServicePoint` object.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The connection limit is equal to or less than 0.</exception>
  /// <returns>The maximum number of connections allowed on this `System.Net.ServicePoint` object.</returns>
  public int ConnectionLimit { get; set; }

  /// <summary>Gets the connection name.</summary>
  /// <returns>A `System.String` that represents the connection name.</returns>
  public string ConnectionName { get; }

  /// <summary>Gets the number of open connections associated with this `System.Net.ServicePoint` object.</summary>
  /// <returns>The number of open connections associated with this `System.Net.ServicePoint` object.</returns>
  public int CurrentConnections { get; }

  /// <summary>Gets or sets a `System.Boolean` value that determines whether 100-Continue behavior is used.</summary>
  /// <returns>`true` to expect 100-Continue responses for `POST` requests; otherwise, `false`. The default value is `true`.</returns>
  public bool Expect100Continue { get; set; }

  /// <summary>Gets the date and time that the `System.Net.ServicePoint` object was last connected to a host.</summary>
  /// <returns>A `System.DateTime` object that contains the date and time at which the `System.Net.ServicePoint` object was last connected.</returns>
  public DateTime IdleSince { get; }

  /// <summary>Gets or sets the amount of time a connection associated with the `System.Net.ServicePoint` object can remain idle before the connection is closed.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`System.Net.ServicePoint.MaxIdleTime` is set to less than `System.Threading.Timeout.Infinite` or greater than `System.Int32.MaxValue`.</exception>
  /// <returns>The length of time, in milliseconds, that a connection associated with the `System.Net.ServicePoint` object can remain idle before it is closed and reused for another connection.</returns>
  public int MaxIdleTime { get; set; }

  /// <summary>Gets the version of the HTTP protocol that the `System.Net.ServicePoint` object uses.</summary>
  /// <returns>A `System.Version` object that contains the HTTP protocol version that the `System.Net.ServicePoint` object uses.</returns>
  public Version ProtocolVersion { get; }

  /// <summary>Gets or sets the size of the receiving buffer for the socket used by this `System.Net.ServicePoint`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for a set operation is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>A `System.Int32` that contains the size, in bytes, of the receive buffer. The default is 8192.</returns>
  public int ReceiveBufferSize { get; set; }

  /// <summary>Indicates whether the `System.Net.ServicePoint` object supports pipelined connections.</summary>
  /// <returns>`true` if the `System.Net.ServicePoint` object supports pipelined connections; otherwise, `false`.</returns>
  public bool SupportsPipelining { get; }

  /// <summary>Gets or sets a `System.Boolean` value that determines whether the Nagle algorithm is used on connections managed by this `System.Net.ServicePoint` object.</summary>
  /// <returns>`true` to use the Nagle algorithm; otherwise, `false`. The default value is `true`.</returns>
  public bool UseNagleAlgorithm { get; set; }

  /// <summary>Removes the specified connection group from this `System.Net.ServicePoint` object.</summary>
  /// <param name="connectionGroupName">The name of the connection group that contains the connections to close and remove from this service point.</param>
  /// <returns>A `System.Boolean` value that indicates whether the connection group was closed.</returns>
  public bool CloseConnectionGroup(string connectionGroupName);

  /// <summary>Enables or disables the keep-alive option on a TCP connection.</summary>
  /// <param name="enabled">If set to true, then the TCP keep-alive option on a TCP connection will be enabled using the specified `keepAliveTime` and `keepAliveInterval` values. If set to false, then the TCP keep-alive option is disabled and the remaining parameters are ignored. The default value is false.</param>
  /// <param name="keepAliveTime">Specifies the timeout, in milliseconds, with no activity until the first keep-alive packet is sent. The value must be greater than 0. If a value of less than or equal to zero is passed an `System.ArgumentOutOfRangeException` is thrown.</param>
  /// <param name="keepAliveInterval">Specifies the interval, in milliseconds, between when successive keep-alive packets are sent if no acknowledgement is received. The value must be greater than 0. If a value of less than or equal to zero is passed an `System.ArgumentOutOfRangeException` is thrown.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value specified for `keepAliveTime` or `keepAliveInterval` parameter is less than or equal to 0.</exception>
  public void SetTcpKeepAlive(bool enabled, int keepAliveTime, int keepAliveInterval);
}
