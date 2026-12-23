import java.util.ResourceBundle;

/**
 * Resource bundles contain locale-specific objects.
 */
public class ResourceBundle {

  /**
   * Returns the base name of this bundle, if known, or `null` if unknown.
   * @return The base name of the resource bundle, as provided to and expected by the `ResourceBundle.getBundle(...)` methods.
   */
  public String getBaseBundleName();

  /**
   * Gets a string for the given key from this resource bundle or one of its parents.
   * @param key the key for the desired string
   * @throws NullPointerException if `key` is `null`
   * @throws MissingResourceException if no object for the given key can be found
   * @throws ClassCastException if the object found for the given key is not a string
   * @return the string for the given key
   */
  public String getString(String key);

  /**
   * Gets a string array for the given key from this resource bundle or one of its parents.
   * @param key the key for the desired string array
   * @throws NullPointerException if `key` is `null`
   * @throws MissingResourceException if no object for the given key can be found
   * @throws ClassCastException if the object found for the given key is not a string array
   * @return the string array for the given key
   */
  public String[] getStringArray(String key);

  /**
   * Gets an object for the given key from this resource bundle or one of its parents.
   * @param key the key for the desired object
   * @throws NullPointerException if `key` is `null`
   * @throws MissingResourceException if no object for the given key can be found
   * @return the object for the given key
   */
  public Object getObject(String key);

  /**
   * Returns the locale of this resource bundle.
   * @return the locale of this resource bundle
   */
  public Locale getLocale();

  /**
   * Gets a resource bundle using the specified base name, the default locale, and the caller module.
   * @param baseName the base name of the resource bundle, a fully qualified class name
   * @throws java.lang.NullPointerException if `baseName` is `null`
   * @throws MissingResourceException if no resource bundle for the specified base name can be found
   * @return a resource bundle for the given base name and the default locale
   */
  public static ResourceBundle getBundle(String baseName);

  /**
   * Returns a resource bundle using the specified base name, the default locale and the specified control.
   * @param baseName the base name of the resource bundle, a fully qualified class name
   * @param control the control which gives information for the resource bundle loading process
   * @return a resource bundle for the given base name and the default locale
   * @throws NullPointerException if `baseName` or `control` is `null`
   * @throws MissingResourceException if no resource bundle for the specified base name can be found
   * @throws IllegalArgumentException if the given `control` doesn't perform properly (e.g., `control.getCandidateLocales` returns null.) Note that validation of `control` is performed as needed.
   * @throws UnsupportedOperationException if this method is called in a named module
   */
  public static ResourceBundle getBundle(String baseName, Control control);

  /**
   * Gets a resource bundle using the specified base name and locale, and the caller module.
   * @param baseName the base name of the resource bundle, a fully qualified class name
   * @param locale the locale for which a resource bundle is desired
   * @throws NullPointerException if `baseName` or `locale` is `null`
   * @throws MissingResourceException if no resource bundle for the specified base name can be found
   * @return a resource bundle for the given base name and locale
   */
  public static ResourceBundle getBundle(String baseName, Locale locale);

  /**
   * Gets a resource bundle using the specified base name and the default locale on behalf of the specified module.
   * @param baseName the base name of the resource bundle, a fully qualified class name
   * @param module the module for which the resource bundle is searched
   * @throws NullPointerException if `baseName` or `module` is `null`
   * @throws MissingResourceException if no resource bundle for the specified base name can be found in the specified module
   * @return a resource bundle for the given base name and the default locale
   */
  public static ResourceBundle getBundle(String baseName, Module module);

  /**
   * Gets a resource bundle using the specified base name and locale on behalf of the specified module.
   * @param baseName the base name of the resource bundle, a fully qualified class name
   * @param targetLocale the locale for which a resource bundle is desired
   * @param module the module for which the resource bundle is searched
   * @throws NullPointerException if `baseName`, `targetLocale`, or `module` is `null`
   * @throws MissingResourceException if no resource bundle for the specified base name and locale can be found in the specified `module`
   * @return a resource bundle for the given base name and locale in the module
   */
  public static ResourceBundle getBundle(String baseName, Locale targetLocale, Module module);

  /**
   * Returns a resource bundle using the specified base name, target locale and control, and the caller's class loader.
   * @param baseName the base name of the resource bundle, a fully qualified class name
   * @param targetLocale the locale for which a resource bundle is desired
   * @param control the control which gives information for the resource bundle loading process
   * @return a resource bundle for the given base name and a `Locale` in `locales`
   * @throws NullPointerException if `baseName`, `locales` or `control` is `null`
   * @throws MissingResourceException if no resource bundle for the specified base name in any of the `locales` can be found.
   * @throws IllegalArgumentException if the given `control` doesn't perform properly (e.g., `control.getCandidateLocales` returns null.) Note that validation of `control` is performed as needed.
   * @throws UnsupportedOperationException if this method is called in a named module
   */
  public static ResourceBundle getBundle(String baseName, Locale targetLocale, Control control);

  /**
   * Gets a resource bundle using the specified base name, locale, and class loader.
   * @param baseName the base name of the resource bundle, a fully qualified class name
   * @param locale the locale for which a resource bundle is desired
   * @param loader the class loader from which to load the resource bundle
   * @return a resource bundle for the given base name and locale
   * @throws java.lang.NullPointerException if `baseName`, `locale`, or `loader` is `null`
   * @throws MissingResourceException if no resource bundle for the specified base name can be found
   */
  public static ResourceBundle getBundle(String baseName, Locale locale, ClassLoader loader);

  /**
   * Returns a resource bundle using the specified base name, target locale, class loader and control.
   * @param baseName the base name of the resource bundle, a fully qualified class name
   * @param targetLocale the locale for which a resource bundle is desired
   * @param loader the class loader from which to load the resource bundle
   * @param control the control which gives information for the resource bundle loading process
   * @return a resource bundle for the given base name and locale
   * @throws NullPointerException if `baseName`, `targetLocale`, `loader`, or `control` is `null`
   * @throws MissingResourceException if no resource bundle for the specified base name can be found
   * @throws IllegalArgumentException if the given `control` doesn't perform properly (e.g., `control.getCandidateLocales` returns null.) Note that validation of `control` is performed as needed.
   * @throws UnsupportedOperationException if this method is called in a named module
   */
  public static ResourceBundle getBundle(String baseName, Locale targetLocale, ClassLoader loader, Control control);

  /**
   * Removes all resource bundles from the cache that have been loaded by the caller's module.
   */
  public static void clearCache();

  /**
   * Removes all resource bundles from the cache that have been loaded by the given class loader.
   * @param loader the class loader
   * @throws NullPointerException if `loader` is null
   */
  public static void clearCache(ClassLoader loader);

  /**
   * Returns an enumeration of the keys.
   * @return an `Enumeration` of the keys contained in this `ResourceBundle` and its parent bundles.
   */
  public Enumeration<String> getKeys();

  /**
   * Determines whether the given `key` is contained in this `ResourceBundle` or its parent bundles.
   * @param key the resource `key`
   * @return `true` if the given `key` is contained in this `ResourceBundle` or its parent bundles; `false` otherwise.
   * @throws NullPointerException if `key` is `null`
   */
  public boolean containsKey(String key);

  /**
   * Returns a `Set` of all keys contained in this `ResourceBundle` and its parent bundles.
   * @return a `Set` of all keys contained in this `ResourceBundle` and its parent bundles.
   */
  public Set<String> keySet();
}
