import java.net.URLClassLoader;

/**
 * This class loader is used to load classes and resources from a search path of URLs referring to both JAR files and directories.
 */
public class URLClassLoader extends SecureClassLoader, Closeable {

  /**
   * Constructs a new URLClassLoader for the given URLs.
   * @param urls the URLs from which to load classes and resources
   * @param parent the parent class loader for delegation, can be `null` for the bootstrap class loader
   * @throws NullPointerException if `urls` or any of its elements is `null`.
   */
  public URLClassLoader(URL[] urls, ClassLoader parent);

  /**
   * Constructs a new URLClassLoader for the specified URLs using the `system class loader as the parent`.
   * @param urls the URLs from which to load classes and resources
   * @throws NullPointerException if `urls` or any of its elements is `null`.
   */
  public URLClassLoader(URL[] urls);

  /**
   * Constructs a new URLClassLoader for the specified URLs, parent class loader, and URLStreamHandlerFactory.
   * @param urls the URLs from which to load classes and resources
   * @param parent the parent class loader for delegation, can be `null` for the bootstrap class loader
   * @param factory the URLStreamHandlerFactory to use when creating URLs
   * @throws NullPointerException if `urls` or any of its elements is `null`.
   */
  public URLClassLoader(URL[] urls, ClassLoader parent, URLStreamHandlerFactory factory);

  /**
   * Constructs a new named `URLClassLoader` for the specified URLs.
   * @param name class loader name; or `null` if not named
   * @param urls the URLs from which to load classes and resources
   * @param parent the parent class loader for delegation, can be `null` for the bootstrap class loader
   * @throws IllegalArgumentException if the given name is empty.
   * @throws NullPointerException if `urls` or any of its elements is `null`.
   */
  public URLClassLoader(String name, URL[] urls, ClassLoader parent);

  /**
   * Constructs a new named `URLClassLoader` for the specified URLs, parent class loader, and URLStreamHandlerFactory.
   * @param name class loader name; or `null` if not named
   * @param urls the URLs from which to load classes and resources
   * @param parent the parent class loader for delegation, can be `null` for the bootstrap class loader
   * @param factory the URLStreamHandlerFactory to use when creating URLs
   * @throws IllegalArgumentException if the given name is empty.
   * @throws NullPointerException if `urls` or any of its elements is `null`.
   */
  public URLClassLoader(String name, URL[] urls, ClassLoader parent, URLStreamHandlerFactory factory);

  /**
   * Returns an input stream for reading the specified resource.
   * @param name The resource name
   * @return An input stream for reading the resource, or `null` if the resource could not be found
   * @throws NullPointerException If `name` is `null`
   */
  public InputStream getResourceAsStream(String name);

  /**
   * Closes this URLClassLoader, so that it can no longer be used to load new classes or resources that are defined by this loader.
   */
  public void close();

  /**
   * Returns the search path of URLs for loading classes and resources.
   * @return the search path of URLs for loading classes and resources.
   */
  public URL[] getURLs();

  /**
   * Finds the resource with the specified name on the URL search path.
   * @param name the name of the resource
   * @return a `URL` for the resource, or `null` if the resource could not be found, or if the loader is closed.
   */
  public URL findResource(String name);

  /**
   * Returns an Enumeration of URLs representing all of the resources on the URL search path having the specified name.
   * @param name the resource name
   * @throws IOException if an I/O exception occurs
   * @return An `Enumeration` of `URL`s. If the loader is closed, the Enumeration contains no elements.
   */
  public Enumeration<URL> findResources(String name);

  /**
   * Creates a new instance of URLClassLoader for the specified URLs and parent class loader.
   * @param urls the URLs to search for classes and resources
   * @param parent the parent class loader for delegation
   * @throws NullPointerException if `urls` or any of its elements is `null`.
   * @return the resulting class loader
   */
  public static URLClassLoader newInstance(URL[] urls, ClassLoader parent);

  /**
   * Creates a new instance of URLClassLoader for the specified URLs and default parent class loader.
   * @param urls the URLs to search for classes and resources
   * @throws NullPointerException if `urls` or any of its elements is `null`.
   * @return the resulting class loader
   */
  public static URLClassLoader newInstance(URL[] urls);
}
