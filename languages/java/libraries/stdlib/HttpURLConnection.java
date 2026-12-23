import java.net.HttpURLConnection;

/**
 * A URLConnection with support for HTTP-specific features.
 */
public class HttpURLConnection extends URLConnection {

  /**
   * Supplies an `Authenticator` to be used when authentication is requested through the HTTP protocol for this `HttpURLConnection`.
   * @param auth The `Authenticator` that should be used by this `HttpURLConnection`.
   * @throws UnsupportedOperationException if setting an Authenticator is not supported by the underlying implementation.
   * @throws IllegalStateException if URLConnection is already connected.
   * @throws NullPointerException if the supplied `auth` is `null`.
   */
  public void setAuthenticator(Authenticator auth);

  /**
   * Returns the key for the `n`^(th) header field.
   * @param n an index, where `n >=0`.
   * @return the key for the `n`^(th) header field, or `null` if the key does not exist.
   */
  public String getHeaderFieldKey(int n);

  /**
   * This method is used to enable streaming of a HTTP request body without internal buffering, when the content length is known in advance.
   * @param contentLength The number of bytes which will be written to the OutputStream.
   * @throws IllegalStateException if URLConnection is already connected or if a different streaming mode is already enabled.
   * @throws IllegalArgumentException if a content length less than zero is specified.
   */
  public void setFixedLengthStreamingMode(int contentLength);

  /**
   * This method is used to enable streaming of a HTTP request body without internal buffering, when the content length is known in advance.
   * @param contentLength The number of bytes which will be written to the OutputStream.
   * @throws IllegalStateException if URLConnection is already connected or if a different streaming mode is already enabled.
   * @throws IllegalArgumentException if a content length less than zero is specified.
   */
  public void setFixedLengthStreamingMode(long contentLength);

  /**
   * This method is used to enable streaming of a HTTP request body without internal buffering, when the content length is not known in advance.
   * @throws IllegalStateException if URLConnection is already connected or if a different streaming mode is already enabled.
   */
  public void setChunkedStreamingMode(int chunklen);

  /**
   * Returns the value for the `n`^(th) header field.
   * @param n an index, where `n>=0`.
   * @return the value of the `n`^(th) header field, or `null` if the value does not exist.
   */
  public String getHeaderField(int n);

  /**
   * Sets whether HTTP redirects (requests with response code 3xx) should be automatically followed by this class.
   * @param set a `boolean` indicating whether or not to follow HTTP redirects.
   */
  public static void setFollowRedirects(boolean set);

  /**
   * Returns a `boolean` indicating whether or not HTTP redirects (3xx) should be automatically followed.
   * @return `true` if HTTP redirects should be automatically followed, `false` if not.
   */
  public static boolean getFollowRedirects();

  /**
   * Sets whether HTTP redirects (requests with response code 3xx) should be automatically followed by this `HttpURLConnection` instance.
   * @param followRedirects a `boolean` indicating whether or not to follow HTTP redirects.
   */
  public void setInstanceFollowRedirects(boolean followRedirects);

  /**
   * Returns the value of this `HttpURLConnection`'s `instanceFollowRedirects` field.
   * @return the value of this `HttpURLConnection`'s `instanceFollowRedirects` field.
   */
  public boolean getInstanceFollowRedirects();

  /**
   * Set the method for the URL request, one of: <UL> <LI>GET <LI>POST <LI>HEAD <LI>OPTIONS <LI>PUT <LI>DELETE <LI>TRACE </UL> are legal, subject to protocol restrictions.
   * @param method the HTTP method
   * @throws ProtocolException if the method cannot be reset or if the requested method isn't valid for HTTP.
   */
  public void setRequestMethod(String method);

  /**
   * Get the request method.
   * @return the HTTP request method
   */
  public String getRequestMethod();

  /**
   * Gets the status code from an HTTP response message.
   * @throws IOException if an error occurred connecting to the server.
   * @return the HTTP Status-Code, or -1
   */
  public int getResponseCode();

  /**
   * Gets the HTTP response message, if any, returned along with the response code from a server.
   * @throws IOException if an error occurred connecting to the server.
   * @return the HTTP response message, or `null`
   */
  public String getResponseMessage();

  /**
   * Returns the value of the named field parsed as date.
   * @param name the name of the header field.
   * @param defaultValue a default value.
   * @return the value of the field, parsed as a date. The value of the `defaultValue` argument is returned if the field is missing or malformed.
   */
  public long getHeaderFieldDate(String name, long defaultValue);

  /**
   * Indicates that other requests to the server are unlikely in the near future.
   */
  public void disconnect();

  /**
   * Indicates if the connection is going through a proxy.
   * @return a boolean indicating if the connection is using a proxy.
   */
  public boolean usingProxy();

  /**
   * Returns a `SocketPermission` object representing the permission necessary to connect to the destination host and port.
   * @throws IOException if an error occurs while computing the permission.
   * @return a `SocketPermission` object representing the permission necessary to connect to the destination host and port.
   */
  public Permission getPermission();

  /**
   * Returns the error stream if the connection failed but the server sent useful data nonetheless.
   * @return an error stream if any, null if there have been no errors, the connection is not connected or the server sent no useful data.
   */
  public InputStream getErrorStream();

  /**
   * HTTP Status-Code 200: OK.
   */
  public static final int HTTP_OK;

  /**
   * HTTP Status-Code 201: Created.
   */
  public static final int HTTP_CREATED;

  /**
   * HTTP Status-Code 202: Accepted.
   */
  public static final int HTTP_ACCEPTED;

  /**
   * HTTP Status-Code 203: Non-Authoritative Information.
   */
  public static final int HTTP_NOT_AUTHORITATIVE;

  /**
   * HTTP Status-Code 204: No Content.
   */
  public static final int HTTP_NO_CONTENT;

  /**
   * HTTP Status-Code 205: Reset Content.
   */
  public static final int HTTP_RESET;

  /**
   * HTTP Status-Code 206: Partial Content.
   */
  public static final int HTTP_PARTIAL;

  /**
   * HTTP Status-Code 300: Multiple Choices.
   */
  public static final int HTTP_MULT_CHOICE;

  /**
   * HTTP Status-Code 301: Moved Permanently.
   */
  public static final int HTTP_MOVED_PERM;

  /**
   * HTTP Status-Code 302: Temporary Redirect.
   */
  public static final int HTTP_MOVED_TEMP;

  /**
   * HTTP Status-Code 303: See Other.
   */
  public static final int HTTP_SEE_OTHER;

  /**
   * HTTP Status-Code 304: Not Modified.
   */
  public static final int HTTP_NOT_MODIFIED;

  /**
   * HTTP Status-Code 305: Use Proxy.
   */
  public static final int HTTP_USE_PROXY;

  /**
   * HTTP Status-Code 400: Bad Request.
   */
  public static final int HTTP_BAD_REQUEST;

  /**
   * HTTP Status-Code 401: Unauthorized.
   */
  public static final int HTTP_UNAUTHORIZED;

  /**
   * HTTP Status-Code 402: Payment Required.
   */
  public static final int HTTP_PAYMENT_REQUIRED;

  /**
   * HTTP Status-Code 403: Forbidden.
   */
  public static final int HTTP_FORBIDDEN;

  /**
   * HTTP Status-Code 404: Not Found.
   */
  public static final int HTTP_NOT_FOUND;

  /**
   * HTTP Status-Code 405: Method Not Allowed.
   */
  public static final int HTTP_BAD_METHOD;

  /**
   * HTTP Status-Code 406: Not Acceptable.
   */
  public static final int HTTP_NOT_ACCEPTABLE;

  /**
   * HTTP Status-Code 407: Proxy Authentication Required.
   */
  public static final int HTTP_PROXY_AUTH;

  /**
   * HTTP Status-Code 408: Request Time-Out.
   */
  public static final int HTTP_CLIENT_TIMEOUT;

  /**
   * HTTP Status-Code 409: Conflict.
   */
  public static final int HTTP_CONFLICT;

  /**
   * HTTP Status-Code 410: Gone.
   */
  public static final int HTTP_GONE;

  /**
   * HTTP Status-Code 411: Length Required.
   */
  public static final int HTTP_LENGTH_REQUIRED;

  /**
   * HTTP Status-Code 412: Precondition Failed.
   */
  public static final int HTTP_PRECON_FAILED;

  /**
   * HTTP Status-Code 413: Request Entity Too Large.
   */
  public static final int HTTP_ENTITY_TOO_LARGE;

  /**
   * HTTP Status-Code 414: Request-URI Too Large.
   */
  public static final int HTTP_REQ_TOO_LONG;

  /**
   * HTTP Status-Code 415: Unsupported Media Type.
   */
  public static final int HTTP_UNSUPPORTED_TYPE;

  /**
   * HTTP Status-Code 500: Internal Server Error.
   */
  public static final int HTTP_SERVER_ERROR;

  /**
   * HTTP Status-Code 500: Internal Server Error.
   */
  public static final int HTTP_INTERNAL_ERROR;

  /**
   * HTTP Status-Code 501: Not Implemented.
   */
  public static final int HTTP_NOT_IMPLEMENTED;

  /**
   * HTTP Status-Code 502: Bad Gateway.
   */
  public static final int HTTP_BAD_GATEWAY;

  /**
   * HTTP Status-Code 503: Service Unavailable.
   */
  public static final int HTTP_UNAVAILABLE;

  /**
   * HTTP Status-Code 504: Gateway Timeout.
   */
  public static final int HTTP_GATEWAY_TIMEOUT;

  /**
   * HTTP Status-Code 505: HTTP Version Not Supported.
   */
  public static final int HTTP_VERSION;
}
