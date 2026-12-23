import java.util.spi.ResourceBundleControlProvider;

/**
 * An interface for service providers that provide implementations of `java.util.ResourceBundle.Control`.
 */
public interface ResourceBundleControlProvider {

  /**
   * Returns a `ResourceBundle.Control` instance that is used to handle resource bundle loading for the given `baseName`.
   * @param baseName the base name of the resource bundle
   * @return a `ResourceBundle.Control` instance, or `null` if the given `baseName` is not applicable to this provider.
   * @throws NullPointerException if `baseName` is `null`
   */
  public ResourceBundle.Control getControl(String baseName);
}
