import java.lang.constant.DynamicConstantDesc;

/**
 * A nominal descriptor for a dynamic constant (one described in the constant pool with `Constant_Dynamic_info`.)
 */
public class DynamicConstantDesc extends ConstantDesc {

  /**
   * Returns a nominal descriptor for a dynamic constant, transforming it into a more specific type if the constant bootstrap is a well-known one and a more specific nominal descriptor type (e.g., ClassDesc) is available.
   * @param bootstrapMethod a `DirectMethodHandleDesc` describing the bootstrap method for the constant
   * @param constantName The unqualified name that would appear in the `NameAndType` operand of the `LDC` for this constant
   * @param constantType a `ClassDesc` describing the type that would appear in the `NameAndType` operand of the `LDC` for this constant
   * @param bootstrapArgs `ConstantDesc`s describing the static arguments to the bootstrap, that would appear in the `BootstrapMethods` attribute
   * @return the nominal descriptor
   * @throws NullPointerException if any argument is null
   * @throws IllegalArgumentException if the `name` has the incorrect format
   */
  public static ConstantDesc ofCanonical(DirectMethodHandleDesc bootstrapMethod, String constantName, ClassDesc constantType, ConstantDesc[] bootstrapArgs);

  /**
   * Returns a nominal descriptor for a dynamic constant.
   * @param bootstrapMethod a `DirectMethodHandleDesc` describing the bootstrap method for the constant
   * @param constantName The unqualified name that would appear in the `NameAndType` operand of the `LDC` for this constant
   * @param constantType a `ClassDesc` describing the type that would appear in the `NameAndType` operand of the `LDC` for this constant
   * @param bootstrapArgs `ConstantDesc`s describing the static arguments to the bootstrap, that would appear in the `BootstrapMethods` attribute
   * @return the nominal descriptor
   * @throws NullPointerException if any argument is null
   * @throws IllegalArgumentException if the `name` has the incorrect format
   */
  public static DynamicConstantDesc<T> ofNamed(DirectMethodHandleDesc bootstrapMethod, String constantName, ClassDesc constantType, ConstantDesc... bootstrapArgs);

  /**
   * Returns a nominal descriptor for a dynamic constant whose name parameter is `ConstantDescs#DEFAULT_NAME`, and whose type parameter is always the same as the bootstrap method return type.
   * @param bootstrapMethod a `DirectMethodHandleDesc` describing the bootstrap method for the constant
   * @param bootstrapArgs `ConstantDesc`s describing the static arguments to the bootstrap, that would appear in the `BootstrapMethods` attribute
   * @return the nominal descriptor
   * @throws NullPointerException if any argument is null
   */
  public static DynamicConstantDesc<T> of(DirectMethodHandleDesc bootstrapMethod, ConstantDesc... bootstrapArgs);

  /**
   * Returns a nominal descriptor for a dynamic constant whose bootstrap has no static arguments, whose name parameter is `ConstantDescs#DEFAULT_NAME`, and whose type parameter is always the same as the bootstrap method return type.
   * @param bootstrapMethod a `DirectMethodHandleDesc` describing the bootstrap method for the constant
   * @return the nominal descriptor
   * @throws NullPointerException if any argument is null
   */
  public static DynamicConstantDesc<T> of(DirectMethodHandleDesc bootstrapMethod);

  /**
   * Returns the name that would appear in the `NameAndType` operand of the `LDC` for this constant.
   * @return the constant name
   */
  public String constantName();

  /**
   * Returns a `ClassDesc` describing the type that would appear in the `NameAndType` operand of the `LDC` for this constant.
   * @return the constant type
   */
  public ClassDesc constantType();

  /**
   * Returns a `MethodHandleDesc` describing the bootstrap method for this constant.
   * @return the bootstrap method
   */
  public DirectMethodHandleDesc bootstrapMethod();

  /**
   * Returns the bootstrap arguments for this constant.
   * @return the bootstrap arguments
   */
  public ConstantDesc[] bootstrapArgs();

  /**
   * Returns the bootstrap arguments for this constant as an immutable `List`.
   * @return a `List` of the bootstrap arguments
   */
  public List<ConstantDesc> bootstrapArgsList();

  /**
   * Resolves this descriptor reflectively, emulating the resolution behavior of JVMS 5.4.3 and the access control behavior of JVMS 5.4.4.
   * @param lookup The `MethodHandles.Lookup` to provide name resolution and access control context
   * @return the resolved constant value
   * @throws ReflectiveOperationException if a class, method, or field could not be reflectively resolved in the course of resolution
   * @throws LinkageError if a linkage error occurs
   */
  public T resolveConstantDesc(MethodHandles.Lookup lookup);

  /**
   * Compares the specified object with this descriptor for equality.
   * @param o the `DynamicConstantDesc` to compare to this `DynamicConstantDesc`
   * @return `true` if the specified `DynamicConstantDesc` is equal to this `DynamicConstantDesc`.
   */
  public boolean equals(Object o);

  /**
   * Return a hash for this `DynamicConstantDesc`. Equal instances must have the same hash, but a matching hash alone does not establish equality.
   */
  public int hashCode();

  /**
   * Returns a compact textual description of this constant description, including the bootstrap method, the constant name and type, and the static bootstrap arguments.
   * @return A compact textual description of this call site descriptor
   */
  public String toString();
}
