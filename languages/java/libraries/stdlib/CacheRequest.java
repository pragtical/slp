import java.net.CacheRequest;

/**
 * Represents channels for storing resources in the ResponseCache.
 */
public class CacheRequest {

  /**
   * Returns an OutputStream to which the response body can be written.
   * @return an OutputStream to which the response body can be written
   * @throws IOException if an I/O error occurs while writing the response body
   */
  public OutputStream getBody();

  /**
   * Aborts the attempt to cache the response.
   */
  public void abort();
}
