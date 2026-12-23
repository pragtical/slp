/**
 * Represents a run-time module, either `named` or unnamed.
 */
public class Module extends AnnotatedElement {

  /**
   * Returns `true` if this module is a named module.
   * @return `true` if this is a named module
   */
  public boolean isNamed();

  /**
   * Returns the module name or `null` if this module is an unnamed module.
   * @return The module name
   */
  public String getName();

  /**
   * Returns the `ClassLoader` for this module.
   * @return The class loader for this module
   */
  public ClassLoader getClassLoader();

  /**
   * Returns the module descriptor for this module or `null` if this module is an unnamed module.
   * @return The module descriptor for this module
   */
  public ModuleDescriptor getDescriptor();

  /**
   * Returns the module layer that contains this module or `null` if this module is not in a module layer.
   * @return The module layer that contains this module
   */
  public ModuleLayer getLayer();

  /**
   * Returns `true` if this module can access restricted methods.
   * @return `true` if this module can access restricted methods.
   */
  public boolean isNativeAccessEnabled();

  /**
   * Indicates if this module reads the given module.
   * @param other The other module
   * @return `true` if this module reads `other`
   */
  public boolean canRead(Module other);

  /**
   * If the caller's module is this module then update this module to read the given module.
   * @param other The other module
   * @return this module
   * @throws IllegalCallerException If this is a named module and the caller's module is not this module
   */
  public Module addReads(Module other);

  /**
   * Returns `true` if this module exports the given package to at least the given module.
   * @param pn The package name
   * @param other The other module
   * @return `true` if this module exports the package to at least the given module
   */
  public boolean isExported(String pn, Module other);

  /**
   * Returns `true` if this module has opened a package to at least the given module.
   * @param pn The package name
   * @param other The other module
   * @return `true` if this module has opened the package to at least the given module
   */
  public boolean isOpen(String pn, Module other);

  /**
   * Returns `true` if this module exports the given package unconditionally.
   * @param pn The package name
   * @return `true` if this module exports the package unconditionally
   */
  public boolean isExported(String pn);

  /**
   * Returns `true` if this module has opened a package unconditionally.
   * @param pn The package name
   * @return `true` if this module has opened the package unconditionally
   */
  public boolean isOpen(String pn);

  /**
   * If the caller's module is this module then update this module to export the given package to the given module.
   * @param pn The package name
   * @param other The module
   * @return this module
   * @throws IllegalArgumentException If `pn` is `null`, or this is a named module and the package `pn` is not a package in this module
   * @throws IllegalCallerException If this is a named module and the caller's module is not this module
   */
  public Module addExports(String pn, Module other);

  /**
   * If this module has opened the given package to at least the caller module, then update this module to also open the package to the given module.
   * @param pn The package name
   * @param other The module
   * @return this module
   * @throws IllegalArgumentException If `pn` is `null`, or this is a named module and the package `pn` is not a package in this module
   * @throws IllegalCallerException If this is a named module and this module has not opened the package to at least the caller's module
   */
  public Module addOpens(String pn, Module other);

  /**
   * If the caller's module is this module then update this module to add a service dependence on the given service type.
   * @param service The service type
   * @return this module
   * @throws IllegalCallerException If this is a named module and the caller's module is not this module
   */
  public Module addUses(Class<?> service);

  /**
   * Indicates if this module has a service dependence on the given service type.
   * @param service The service type
   * @return `true` if this module uses service type `st`
   */
  public boolean canUse(Class<?> service);

  /**
   * Returns the set of package names for the packages in this module.
   * @return the set of the package names of the packages in this module
   */
  public Set<String> getPackages();

  /**
   * Returns this element's annotation for the specified type if such an annotation is present, else null.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return this element's annotation for the specified annotation type if present on this element, else null
   * @throws NullPointerException if the given annotation class is null
   */
  public T getAnnotation(Class<T> annotationClass);

  /**
   * Returns annotations that are present on this element.
   * @return annotations present on this element
   */
  public Annotation[] getAnnotations();

  /**
   * Returns annotations that are directly present on this element.
   * @return annotations directly present on this element
   */
  public Annotation[] getDeclaredAnnotations();

  /**
   * Returns an input stream for reading a resource in this module.
   * @param name The resource name
   * @return An input stream for reading the resource or `null`
   * @throws IOException If an I/O error occurs
   */
  public InputStream getResourceAsStream(String name);

  /**
   * Returns the string representation of this module.
   * @return The string representation of this module
   */
  public String toString();
}
