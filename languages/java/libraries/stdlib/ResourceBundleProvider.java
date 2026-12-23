import java.util.spi.ResourceBundleProvider;

/**
 * `ResourceBundleProvider` is a service provider interface for resource bundles.
 */
public interface ResourceBundleProvider {

  /**
   * Returns a `ResourceBundle` for the given bundle name and locale.
   * @param baseName the base bundle name of the resource bundle, a fully qualified class name
   * @param locale the locale for which the resource bundle should be loaded
   * @return the ResourceBundle created for the given parameters, or null if no `ResourceBundle` for the given parameters is found
   */
  public ResourceBundle getBundle(String baseName, Locale locale);
}
