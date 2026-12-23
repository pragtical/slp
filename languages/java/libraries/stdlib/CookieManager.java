import java.net.CookieManager;

/**
 * CookieManager provides a concrete implementation of `CookieHandler`, which separates the storage of cookies from the policy surrounding accepting and rejecting cookies.
 */
public class CookieManager extends CookieHandler {

  /**
   * Create a new cookie manager.
   */
  public CookieManager();

  /**
   * Create a new cookie manager with specified cookie store and cookie policy.
   * @param store a `CookieStore` to be used by cookie manager. if `null`, cookie manager will use a default one, which is an in-memory CookieStore implementation.
   * @param cookiePolicy a `CookiePolicy` instance to be used by cookie manager as policy callback. if `null`, ACCEPT_ORIGINAL_SERVER will be used.
   */
  public CookieManager(CookieStore store, CookiePolicy cookiePolicy);

  /**
   * To set the cookie policy of this cookie manager.
   * @param cookiePolicy the cookie policy. Can be `null`, which has no effects on current cookie policy.
   */
  public void setCookiePolicy(CookiePolicy cookiePolicy);

  /**
   * To retrieve current cookie store.
   * @return the cookie store currently used by cookie manager.
   */
  public CookieStore getCookieStore();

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
