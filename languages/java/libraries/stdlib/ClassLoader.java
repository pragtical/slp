/**
 * A class loader is an object that is responsible for loading classes.
 */
public class ClassLoader {

  /**
   * Returns the name of this class loader or `null` if this class loader is not named.
   * @return name of this class loader; or `null` if this class loader is not named.
   */
  public String getName();

  /**
   * Loads the class with the specified binary name.
   * @param name The binary name of the class
   * @return The resulting `Class` object
   * @throws ClassNotFoundException If the class was not found
   */
  public Class<?> loadClass(String name);

  /**
   * Finds the resource with the given name.
   * @param name The resource name
   * @return `URL` object for reading the resource; `null` if the resource could not be found, a `URL` could not be constructed to locate the resource, or the resource is in a package that is not opened unconditionally.
   * @throws NullPointerException If `name` is `null`
   */
  public URL getResource(String name);

  /**
   * Finds all the resources with the given name.
   * @param name The resource name
   * @throws IOException If I/O errors occur
   * @throws NullPointerException If `name` is `null`
   */
  public Enumeration<URL> getResources(String name);

  /**
   * Returns a stream whose elements are the URLs of all the resources with the given name.
   * @param name The resource name
   * @return A stream of resource `URL` objects. If no resources could be found, the stream will be empty. Resources for which a `URL` cannot be constructed, or are in a package that is not opened unconditionally, will not be in the stream.
   * @throws NullPointerException If `name` is `null`
   */
  public Stream<URL> resources(String name);

  /**
   * Returns `true` if this class loader is registered as `parallel capable`, otherwise `false`.
   * @return `true` if this class loader is parallel capable, otherwise `false`.
   */
  public boolean isRegisteredAsParallelCapable();

  /**
   * Find a resource of the specified name from the search path used to load classes.
   * @param name The resource name
   * @return A `URL` to the resource; `null` if the resource could not be found, a URL could not be constructed to locate the resource, or the resource is in a package that is not opened unconditionally.
   */
  public static URL getSystemResource(String name);

  /**
   * Finds all resources of the specified name from the search path used to load classes.
   * @param name The resource name
   * @throws IOException If I/O errors occur
   */
  public static Enumeration<URL> getSystemResources(String name);

  /**
   * Returns an input stream for reading the specified resource.
   * @param name The resource name
   * @return An input stream for reading the resource; `null` if the resource could not be found, or the resource is in a package that is not opened unconditionally.
   * @throws NullPointerException If `name` is `null`
   */
  public InputStream getResourceAsStream(String name);

  /**
   * Open for reading, a resource of the specified name from the search path used to load classes.
   * @param name The resource name
   * @return An input stream for reading the resource; `null` if the resource could not be found, or the resource is in a package that is not opened unconditionally.
   */
  public static InputStream getSystemResourceAsStream(String name);

  /**
   * Returns the parent class loader for delegation.
   * @return The parent `ClassLoader`
   */
  public ClassLoader getParent();

  /**
   * Returns the unnamed `Module` for this class loader.
   * @return The unnamed Module for this class loader
   */
  public Module getUnnamedModule();

  /**
   * Returns the platform class loader.
   * @return The platform `ClassLoader`.
   */
  public static ClassLoader getPlatformClassLoader();

  /**
   * Returns the system class loader.
   * @return The system `ClassLoader`
   * @throws IllegalStateException If invoked recursively during the construction of the class loader specified by the "`java.system.class.loader`" property.
   */
  public static ClassLoader getSystemClassLoader();

  /**
   * Returns a `Package` of the given name that has been defined by this class loader.
   * @param name The package name
   * @return The `Package` of the given name that has been defined by this class loader, or `null` if not found
   * @throws NullPointerException if `name` is `null`.
   */
  public Package getDefinedPackage(String name);

  /**
   * Returns all of the `Package`s that have been defined by this class loader.
   * @return The array of `Package` objects that have been defined by this class loader; or a zero length array if no package has been defined by this class loader.
   */
  public Package[] getDefinedPackages();

  /**
   * Sets the default assertion status for this class loader.
   * @param enabled `true` if classes loaded by this class loader will henceforth have assertions enabled by default, `false` if they will have assertions disabled by default.
   */
  public void setDefaultAssertionStatus(boolean enabled);

  /**
   * Sets the package default assertion status for the named package.
   * @param packageName The name of the package whose package default assertion status is to be set. A `null` value indicates the unnamed package that is "current" (see section 7.4.2 of The Java Language Specification.)
   * @param enabled `true` if classes loaded by this classloader and belonging to the named package or any of its subpackages will have assertions enabled by default, `false` if they will have assertions disabled by default.
   */
  public void setPackageAssertionStatus(String packageName, boolean enabled);

  /**
   * Sets the desired assertion status for the named top-level class in this class loader and any nested classes contained therein.
   * @param className The fully qualified class name of the top-level class whose assertion status is to be set.
   * @param enabled `true` if the named class is to have assertions enabled when (and if) it is initialized, `false` if the class is to have assertions disabled.
   */
  public void setClassAssertionStatus(String className, boolean enabled);

  /**
   * Sets the default assertion status for this class loader to `false` and discards any package defaults or class assertion status settings associated with the class loader.
   */
  public void clearAssertionStatus();
}
