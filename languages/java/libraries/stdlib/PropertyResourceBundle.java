import java.util.PropertyResourceBundle;

/**
 * `PropertyResourceBundle` is a concrete subclass of `ResourceBundle` that manages resources for a locale using a set of static strings from a property file.
 */
public class PropertyResourceBundle extends ResourceBundle {

  /**
   * Creates a property resource bundle from an `InputStream`.
   * @param stream an InputStream that represents a property file to read from.
   * @throws IOException if an I/O error occurs
   * @throws NullPointerException if `stream` is null
   * @throws IllegalArgumentException if `stream` contains a malformed Unicode escape sequence.
   * @throws MalformedInputException if the system property `java.util.PropertyResourceBundle.encoding` is set to "UTF-8" and `stream` contains an invalid UTF-8 byte sequence.
   * @throws UnmappableCharacterException if the system property `java.util.PropertyResourceBundle.encoding` is set to "UTF-8" and `stream` contains an unmappable UTF-8 byte sequence.
   */
  public PropertyResourceBundle(InputStream stream);

  /**
   * Creates a property resource bundle from a `Reader`.
   * @param reader a Reader that represents a property file to read from.
   * @throws IOException if an I/O error occurs
   * @throws NullPointerException if `reader` is null
   * @throws IllegalArgumentException if a malformed Unicode escape sequence appears from `reader`.
   */
  public PropertyResourceBundle(Reader reader);

  /**
   * Look up `key` in this bundle. A missing entry returns `null` so the caller can try the parent bundle.
   */
  public Object handleGetObject(String key);

  /**
   * Returns an `Enumeration` of the keys contained in this `ResourceBundle` and its parent bundles.
   * @return an `Enumeration` of the keys contained in this `ResourceBundle` and its parent bundles.
   */
  public Enumeration<String> getKeys();
}
