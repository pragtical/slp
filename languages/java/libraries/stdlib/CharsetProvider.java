import java.nio.charset.spi.CharsetProvider;

/**
 * Charset service-provider class.
 */
public class CharsetProvider {

  /**
   * Creates an iterator that iterates over the charsets supported by this provider.
   * @return The new iterator
   */
  public Iterator<Charset> charsets();

  /**
   * Retrieves a charset for the given charset name.
   * @param charsetName The name of the requested charset; may be either a canonical name or an alias
   * @return A charset object for the named charset, or `null` if the named charset is not supported by this provider
   */
  public Charset charsetForName(String charsetName);
}
