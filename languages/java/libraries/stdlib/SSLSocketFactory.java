import javax.net.ssl.SSLSocketFactory;

/**
 * `SSLSocketFactory`s create `SSLSocket`s.
 */
public class SSLSocketFactory extends SocketFactory {

  /**
   * Returns the default SSL socket factory.
   * @return the default `SocketFactory`
   */
  public static SocketFactory getDefault();

  /**
   * Returns the list of cipher suites which are enabled by default.
   * @return array of the cipher suites enabled by default
   */
  public String[] getDefaultCipherSuites();

  /**
   * Returns the names of the cipher suites which could be enabled for use on an SSL connection.
   * @return an array of cipher suite names
   */
  public String[] getSupportedCipherSuites();

  /**
   * Returns a socket layered over an existing socket connected to the named host, at the given port.
   * @param s the existing socket
   * @param host the server host
   * @param port the server port
   * @param autoClose close the underlying socket when this socket is closed
   * @return a socket connected to the specified host and port
   * @throws IOException if an I/O error occurs when creating the socket
   * @throws NullPointerException if the parameter s is null
   */
  public Socket createSocket(Socket s, String host, int port, boolean autoClose);

  /**
   * Creates a server mode `Socket` layered over an existing connected socket, and is able to read data which has already been consumed/removed from the `Socket`'s underlying `InputStream`.
   * @param s the existing socket
   * @param consumed the consumed inbound network data that has already been removed from the existing `Socket` `InputStream`. This parameter may be `null` if no data has been removed.
   * @param autoClose close the underlying socket when this socket is closed.
   * @return the `Socket` compliant with the socket options established for this factory
   * @throws IOException if an I/O error occurs when creating the socket
   * @throws UnsupportedOperationException if the underlying provider does not implement the operation
   * @throws NullPointerException if `s` is `null`
   */
  public Socket createSocket(Socket s, InputStream consumed, boolean autoClose);
}
