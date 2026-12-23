import java.util.spi.AbstractResourceBundleProvider;

/**
 * `AbstractResourceBundleProvider` is an abstract class that provides the basic support for a provider implementation class for `ResourceBundleProvider`.
 */
public class AbstractResourceBundleProvider extends ResourceBundleProvider {

  /**
   * Returns a `ResourceBundle` for the given `baseName` and `locale`.
   * @param baseName the base bundle name of the resource bundle, a fully qualified class name.
   * @param locale the locale for which the resource bundle should be instantiated
   * @return `ResourceBundle` of the given `baseName` and `locale`, or `null` if no resource bundle is found
   * @throws NullPointerException if `baseName` or `locale` is `null`
   * @throws UncheckedIOException if any IO exception occurred during resource bundle loading
   */
  public ResourceBundle getBundle(String baseName, Locale locale);
}
