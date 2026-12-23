import java.lang.classfile.ClassHierarchyResolver;

/**
 * Provides class hierarchy information for `stack maps generation` and `verification`.
 */
public interface ClassHierarchyResolver {

  /**
   * {@return the default instance of `ClassHierarchyResolver` that gets `ClassHierarchyInfo` from system class loader with reflection}
   */
  public static ClassHierarchyResolver defaultResolver();

  /**
   * Returns the `ClassHierarchyInfo` for a given class name, or `null` if the name is unknown to the resolver.
   * @param classDesc descriptor of the class
   * @throws IllegalArgumentException if a class shouldn't be queried for hierarchy, such as when it is inaccessible
   */
  public ClassHierarchyInfo getClassInfo(ClassDesc classDesc);

  /**
   * Chains this `ClassHierarchyResolver` with another to be consulted if this resolver does not know about the specified class.
   * @param other the other resolver
   * @return the chained resolver
   */
  public ClassHierarchyResolver orElse(ClassHierarchyResolver other);

  /**
   * {@return a `ClassHierarchyResolver` that caches class hierarchy information from this resolver}
   * @param cacheFactory the factory for the cache
   */
  public ClassHierarchyResolver cached(Supplier<Map<ClassDesc, ClassHierarchyInfo>> cacheFactory);

  /**
   * {@return a `ClassHierarchyResolver` that caches class hierarchy information from this resolver}
   */
  public ClassHierarchyResolver cached();

  /**
   * {@return a `ClassHierarchyResolver` that extracts class hierarchy information from `class` files returned by a mapping function}
   * @param classStreamResolver maps class descriptors to `class` file input streams
   */
  public static ClassHierarchyResolver ofResourceParsing(Function<ClassDesc, InputStream> classStreamResolver);

  /**
   * {@return a `ClassHierarchyResolver` that extracts class hierarchy information from `class` files located by a class loader}
   * @param loader the class loader, to find class files
   */
  public static ClassHierarchyResolver ofResourceParsing(ClassLoader loader);

  /**
   * {@return a `ClassHierarchyResolver` that extracts class hierarchy information from collections of class hierarchy metadata}
   * @param interfaces a collection of classes known to be interfaces
   * @param classToSuperClass a map from classes to their super classes
   */
  public static ClassHierarchyResolver of(Collection<ClassDesc> interfaces, Map<ClassDesc, ClassDesc> classToSuperClass);

  /**
   * {@return a `ClassHierarchyResolver` that extracts class hierarchy information via classes loaded by a class loader with reflection}
   * @param loader the class loader
   */
  public static ClassHierarchyResolver ofClassLoading(ClassLoader loader);

  /**
   * {@return a `ClassHierarchyResolver` that extracts class hierarchy information via classes accessible to a `MethodHandles.Lookup` with reflection}
   * @param lookup the lookup, must be able to access classes to resolve
   */
  public static ClassHierarchyResolver ofClassLoading(MethodHandles.Lookup lookup);
}
