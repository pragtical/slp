/**
 * Options for web transport. Supported fields include `allowPooling`, `congestionControl`, `protocols` and `requireUnreliable`.
 */
declare class WebTransportOptions {

  /**
   * Allow the browser to reuse an eligible connection for multiple sessions. The default is a dedicated connection.
   */
  allowPooling: boolean;

  /**
   * A string indicating the application's preference that the congestion control algorithm used when sending data over this connection be tuned for either throughput or low-latency.
   */
  congestionControl: WebTransportCongestionControl;

  /**
   * An array of strings, each indicating an application-specific protocol name, listed in order of preference.
   */
  protocols: string[];

  /**
   * Require support for unreliable datagrams. If true, the connection must fail when the transport only supports reliable delivery.
   */
  requireUnreliable: boolean;

  /**
   * An array of objects, each defining the hash value of a server certificate along with the name of the algorithm that was used to generate it.
   */
  serverCertificateHashes: WebTransportHash[];
}
