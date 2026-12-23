import java.lang.classfile.attribute.ModuleProvideInfo;

/**
 * Models a single "provides" declaration in the `ModuleAttribute`.
 */
public interface ModuleProvideInfo {

  /**
   * Returns the service interface representing the provided service.
   */
  public ClassEntry provides();

  /**
   * Returns the classes providing the service implementation.
   */
  public List<ClassEntry> providesWith();

  /**
   * Returns a service provision description.
   * @param provides the service class interface
   * @param providesWith the service class implementations, must not be empty
   * @throws IllegalArgumentException if the number of implementations exceeds the limit of `u2`
   */
  public static ModuleProvideInfo of(ClassEntry provides, List<ClassEntry> providesWith);

  /**
   * Returns a service provision description.
   * @param provides the service class interface
   * @param providesWith the service class implementations, must not be empty
   * @throws IllegalArgumentException if the number of implementations exceeds the limit of `u2`
   */
  public static ModuleProvideInfo of(ClassEntry provides, ClassEntry... providesWith);

  /**
   * Returns a service provision description.
   * @param provides the service class interface
   * @param providesWith the service class implementations, must not be empty
   * @throws IllegalArgumentException if `provides` or any of `providesWith` represents a primitive type, or the number of implementations exceeds the limit of `u2`
   */
  public static ModuleProvideInfo of(ClassDesc provides, List<ClassDesc> providesWith);

  /**
   * Returns a service provision description.
   * @param provides the service class interface
   * @param providesWith the service class implementations, must not be empty
   * @throws IllegalArgumentException if `provides` or any of `providesWith` represents a primitive type, or the number of implementations exceeds the limit of `u2`
   */
  public static ModuleProvideInfo of(ClassDesc provides, ClassDesc... providesWith);
}
