import java.net.CacheResponse;

/**
 * Represent channels for retrieving resources from the ResponseCache.
 */
public class CacheResponse {

  /**
   * Returns the response headers as a Map.
   * @return An immutable Map from response header field names to lists of field values. The status line has null as its field name.
   * @throws IOException if an I/O error occurs while getting the response headers
   */
  public Map<String, List<String>> getHeaders();

  /**
   * Returns the response body as an InputStream.
   * @return an InputStream from which the response body can be accessed
   * @throws IOException if an I/O error occurs while getting the response body
   */
  public InputStream getBody();
}
