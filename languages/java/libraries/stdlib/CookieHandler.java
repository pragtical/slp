import java.net.CookieHandler;

/**
 * A CookieHandler object provides a callback mechanism to hook up a HTTP state management policy implementation into the HTTP protocol handler.
 */
public class CookieHandler {

  /**
   * Gets the system-wide cookie handler.
   * @return the system-wide cookie handler; A null return means there is no system-wide cookie handler currently set.
   */
  public static CookieHandler getDefault();

  /**
   * Sets (or unsets) the system-wide cookie handler.
   * @param cHandler The HTTP cookie handler, or `null` to unset.
   */
  public static void setDefault(CookieHandler cHandler);

  /**
   * Gets all the applicable cookies from a cookie cache for the specified uri in the request header.
   * @param uri a `URI` representing the intended use for the cookies
   * @param requestHeaders a Map from request header field names to lists of field values representing the current request headers
   * @return an immutable map from state management headers, with field names "Cookie" or "Cookie2" to a list of cookies containing state information
   * @throws IOException if an I/O error occurs
   * @throws IllegalArgumentException if either argument is null
   */
  public Map<String, List<String>> get(URI uri, Map<String, List<String>> requestHeaders);

  /**
   * Sets all the applicable cookies, examples are response header fields that are named Set-Cookie2, present in the response headers into a cookie cache.
   * @param uri a `URI` where the cookies come from
   * @param responseHeaders an immutable map from field names to lists of field values representing the response header fields returned
   * @throws IOException if an I/O error occurs
   * @throws IllegalArgumentException if either argument is null
   */
  public void put(URI uri, Map<String, List<String>> responseHeaders);
}
