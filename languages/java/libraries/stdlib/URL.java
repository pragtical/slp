import java.net.URL;

/**
 * Class `URL` represents a Uniform Resource Locator, a pointer to a "resource" on the World Wide Web.
 */
public class URL extends Serializable {

  /**
   * Creates a `URL` object from the specified `protocol`, `host`, `port` number, and `file`.
   * @param protocol the name of the protocol to use.
   * @param host the name of the host.
   * @param port the port number on the host.
   * @param file the file on the host
   * @throws MalformedURLException if an unknown protocol or the port is a negative number other than -1, or if the underlying stream handler implementation rejects, or is known to reject, the `URL`
   */
  public URL(String protocol, String host, int port, String file);

  /**
   * Creates a URL from the specified `protocol` name, `host` name, and `file` name.
   * @param protocol the name of the protocol to use.
   * @param host the name of the host.
   * @param file the file on the host.
   * @throws MalformedURLException if an unknown protocol is specified, or if the underlying stream handler implementation rejects, or is known to reject, the `URL`
   */
  public URL(String protocol, String host, String file);

  /**
   * Creates a `URL` object from the specified `protocol`, `host`, `port` number, `file`, and `handler`.
   * @param protocol the name of the protocol to use.
   * @param host the name of the host.
   * @param port the port number on the host.
   * @param file the file on the host
   * @param handler the stream handler for the URL.
   * @throws MalformedURLException if an unknown protocol or the port is a negative number other than -1, or if the underlying stream handler implementation rejects, or is known to reject, the `URL`
   */
  public URL(String protocol, String host, int port, String file, URLStreamHandler handler);

  /**
   * Creates a `URL` object from the `String` representation.
   * @param spec the `String` to parse as a URL.
   */
  public URL(String spec);

  /**
   * Creates a URL by parsing the given spec within a specified context.
   * @param context the context in which to parse the specification.
   * @param spec the `String` to parse as a URL.
   */
  public URL(URL context, String spec);

  /**
   * Creates a URL by parsing the given spec with the specified handler within a specified context.
   * @param context the context in which to parse the specification.
   * @param spec the `String` to parse as a URL.
   * @param handler the stream handler for the URL.
   */
  public URL(URL context, String spec, URLStreamHandler handler);

  /**
   * Creates a URL from a URI, as if by invoking `uri.toURL()`, but associating it with the given `URLStreamHandler`, if allowed.
   * @param uri the `URI` from which the returned `URL` should be built
   * @param handler a custom protocol stream handler for the returned `URL`. Can be `null`, in which case the default stream handler for the protocol if any, will be used.
   * @return a new `URL` instance created from the given `URI` and associated with the given `URLStreamHandler`, if any
   * @throws NullPointerException if `uri` is `null`
   * @throws IllegalArgumentException if no protocol is specified (the `uri scheme` is `null`), or if the `URLStreamHandler` is not `null` and can not be set for the given protocol
   * @throws MalformedURLException if an unknown protocol is found, or the given URI fails to comply with the specific syntax of the associated protocol, or the underlying stream handler's `parseURL method` throws `IllegalArgumentException`
   */
  public static URL of(URI uri, URLStreamHandler handler);

  /**
   * Gets the query part of this `URL`.
   * @return the query part of this `URL`, or <CODE>null</CODE> if one does not exist
   */
  public String getQuery();

  /**
   * Gets the path part of this `URL`.
   * @return the path part of this `URL`, or an empty string if one does not exist
   */
  public String getPath();

  /**
   * Gets the userInfo part of this `URL`.
   * @return the userInfo part of this `URL`, or <CODE>null</CODE> if one does not exist
   */
  public String getUserInfo();

  /**
   * Gets the authority part of this `URL`.
   * @return the authority part of this `URL`
   */
  public String getAuthority();

  /**
   * Gets the port number of this `URL`.
   * @return the port number, or -1 if the port is not set
   */
  public int getPort();

  /**
   * Gets the default port number of the protocol associated with this `URL`.
   * @return the port number
   */
  public int getDefaultPort();

  /**
   * Gets the protocol name of this `URL`.
   * @return the protocol of this `URL`.
   */
  public String getProtocol();

  /**
   * Gets the host name of this `URL`, if applicable.
   * @return the host name of this `URL`.
   */
  public String getHost();

  /**
   * Gets the file name of this `URL`.
   * @return the file name of this `URL`, or an empty string if one does not exist
   */
  public String getFile();

  /**
   * Gets the anchor (also known as the "reference") of this `URL`.
   * @return the anchor (also known as the "reference") of this `URL`, or <CODE>null</CODE> if one does not exist
   */
  public String getRef();

  /**
   * Compares this URL for equality with another object.
   * @param obj the URL to compare against.
   * @return `true` if the objects are the same; `false` otherwise.
   */
  public boolean equals(Object obj);

  /**
   * Creates an integer suitable for hash table indexing.
   * @return a hash code for this `URL`.
   */
  public int hashCode();

  /**
   * Compares two URLs, excluding the fragment component.
   * @param other the `URL` to compare against.
   * @return `true` if they reference the same remote object; `false` otherwise.
   */
  public boolean sameFile(URL other);

  /**
   * Constructs a string representation of this `URL`.
   * @return a string representation of this object.
   */
  public String toString();

  /**
   * Constructs a string representation of this `URL`.
   * @return a string representation of this object.
   */
  public String toExternalForm();

  /**
   * Returns a `java.net.URI` equivalent to this URL.
   * @throws URISyntaxException if this URL is not formatted strictly according to RFC 2396 and cannot be converted to a URI.
   * @return a URI instance equivalent to this URL.
   */
  public URI toURI();

  /**
   * Returns a `URLConnection` instance that represents a connection to the remote object referred to by the `URL`.
   * @return a `URLConnection` linking to the URL.
   * @throws IOException if an I/O exception occurs.
   */
  public URLConnection openConnection();

  /**
   * Same as `#openConnection()`, except that the connection will be made through the specified proxy; Protocol handlers that do not support proxying will ignore the proxy parameter and make a normal connection.
   * @param proxy the Proxy through which this connection will be made. If direct connection is desired, Proxy.NO_PROXY should be specified.
   * @return a `URLConnection` to the URL.
   * @throws IOException if an I/O exception occurs.
   * @throws IllegalArgumentException will be thrown if proxy is null, or proxy has the wrong type
   * @throws UnsupportedOperationException if the subclass that implements the protocol handler doesn't support this method.
   */
  public URLConnection openConnection(Proxy proxy);

  /**
   * Opens a connection to this `URL` and returns an `InputStream` for reading from that connection.
   * @return an input stream for reading from the URL connection.
   * @throws IOException if an I/O exception occurs.
   */
  public InputStream openStream();

  /**
   * Gets the contents of this URL.
   * @return the contents of this URL.
   * @throws IOException if an I/O exception occurs.
   */
  public Object getContent();

  /**
   * Gets the contents of this URL.
   * @param classes an array of Java types
   * @return the content object of this URL that is the first match of the types specified in the classes array. null if none of the requested types are supported.
   * @throws IOException if an I/O exception occurs.
   */
  public Object getContent(Class<?>[] classes);

  /**
   * Sets an application's `URLStreamHandlerFactory`.
   * @param fac the desired factory.
   * @throws Error if the application has already set a factory.
   */
  public static void setURLStreamHandlerFactory(URLStreamHandlerFactory fac);
}
