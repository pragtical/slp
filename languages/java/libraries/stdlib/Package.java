/**
 * Represents metadata about a run-time package associated with a class loader.
 */
public class Package extends NamedPackage, AnnotatedElement {

  /**
   * Return the name of this package.
   * @return The fully-qualified name of this package as defined in section 6.5.3 of The Java Language Specification, for example, `java.lang`
   */
  public String getName();

  /**
   * Return the title of the specification that this package implements.
   * @return the specification title, `null` is returned if it is not known.
   */
  public String getSpecificationTitle();

  /**
   * Returns the version number of the specification that this package implements.
   * @return the specification version, `null` is returned if it is not known.
   */
  public String getSpecificationVersion();

  /**
   * Return the name of the organization, vendor, or company that owns and maintains the specification of the classes that implement this package.
   * @return the specification vendor, `null` is returned if it is not known.
   */
  public String getSpecificationVendor();

  /**
   * Return the title of this package.
   * @return the title of the implementation, `null` is returned if it is not known.
   */
  public String getImplementationTitle();

  /**
   * Return the version of this implementation.
   * @return the version of the implementation, `null` is returned if it is not known.
   */
  public String getImplementationVersion();

  /**
   * Returns the vendor that implemented this package, `null` is returned if it is not known.
   * @return the vendor that implemented this package, `null` is returned if it is not known.
   */
  public String getImplementationVendor();

  /**
   * Returns true if this package is sealed.
   * @return true if the package is sealed, false otherwise
   */
  public boolean isSealed();

  /**
   * Returns true if this package is sealed with respect to the specified code source `url`.
   * @param url the code source URL
   * @return true if this package is sealed with respect to the given `url`
   */
  public boolean isSealed(URL url);

  /**
   * Compare this package's specification version with a desired version.
   * @param desired the version string of the desired version.
   * @return true if this package's version number is greater than or equal to the desired version number
   * @throws NumberFormatException if the current version is not known or the desired or current version is not of the correct dotted form.
   */
  public boolean isCompatibleWith(String desired);

  /**
   * Finds a package by name in the caller's class loader and its ancestors.
   * @param name A package name, such as "`java.lang`".
   * @return The `Package` of the given name defined by the caller's class loader or its ancestors, or `null` if not found.
   * @throws NullPointerException if `name` is `null`.
   */
  public static Package getPackage(String name);

  /**
   * Returns all of the `Package`s defined by the caller's class loader and its ancestors.
   * @return The array of `Package` objects defined by this class loader and its ancestors
   */
  public static Package[] getPackages();

  /**
   * Return the hash code computed from the package name.
   * @return the hash code computed from the package name.
   */
  public int hashCode();

  /**
   * Returns the string representation of this Package.
   * @return the string representation of the package.
   */
  public String toString();

  /**
   * Return the package annotation of the requested type, or `null` if it is absent.
   */
  public A getAnnotation(Class<A> annotationClass);

  /**
   * Returns true if an annotation for the specified type is present on this element, else false.
   * @param annotationClass the Class object corresponding to the annotation type
   * @return true if an annotation for the specified annotation type is present on this element, else false
   * @throws NullPointerException if the given annotation class is null
   */
  public boolean isAnnotationPresent(Class<? extends Annotation> annotationClass);

  /**
   * Collect annotations of the given type on this package, expanding repeatable annotation containers. An empty array means none were found.
   */
  public A[] getAnnotationsByType(Class<A> annotationClass);

  /**
   * Returns annotations that are present on this element.
   * @return annotations present on this element
   */
  public Annotation[] getAnnotations();

  /**
   * Find the specified annotation directly declared on this package. Return `null` when absent.
   */
  public A getDeclaredAnnotation(Class<A> annotationClass);

  /**
   * Read repeatable annotations declared on this package, in declaration order. The result is empty when none match.
   */
  public A[] getDeclaredAnnotationsByType(Class<A> annotationClass);

  /**
   * Returns annotations that are directly present on this element.
   * @return annotations directly present on this element
   */
  public Annotation[] getDeclaredAnnotations();
}
