import java.net.ResponseCache;

/**
 * Represents implementations of URLConnection caches.
 */
public class ResponseCache {

  /**
   * Gets the system-wide response cache.
   * @return the system-wide `ResponseCache`
   */
  public static ResponseCache getDefault();

  /**
   * Sets (or unsets) the system-wide cache.
   * @param responseCache The response cache, or `null` to unset the cache.
   */
  public static void setDefault(ResponseCache responseCache);

  /**
   * Retrieve the cached response based on the requesting uri, request method and request headers.
   * @param uri a `URI` used to reference the requested network resource
   * @param rqstMethod a `String` representing the request method
   * @param rqstHeaders a Map from request header field names to lists of field values representing the current request headers
   * @return a `CacheResponse` instance if available from cache, or null otherwise
   * @throws IOException if an I/O error occurs
   * @throws IllegalArgumentException if any one of the arguments is null
   */
  public CacheResponse get(URI uri, String rqstMethod, Map<String, List<String>> rqstHeaders);

  /**
   * The protocol handler calls this method after a resource has been retrieved, and the ResponseCache must decide whether or not to store the resource in its cache.
   * @param uri a `URI` used to reference the requested network resource
   * @param conn a URLConnection instance that is used to fetch the response to be cached
   * @return a `CacheRequest` for recording the response to be cached. Null return indicates that the caller does not intend to cache the response.
   * @throws IOException if an I/O error occurs
   * @throws IllegalArgumentException if any one of the arguments is null
   */
  public CacheRequest put(URI uri, URLConnection conn);
}
