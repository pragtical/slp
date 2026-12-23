import java.lang.constant.MethodHandleDesc;

/**
 * A nominal descriptor for a `MethodHandle` constant.
 */
public interface MethodHandleDesc extends ConstantDesc {

  /**
   * Creates a `MethodHandleDesc` corresponding to an invocation of a declared method, invocation of a constructor, or access to a field.
   * @param kind The kind of method handle to be described
   * @param owner a `ClassDesc` describing the class containing the method, constructor, or field
   * @param name the unqualified name of the method or field (ignored if `kind` is `CONSTRUCTOR`)
   * @param lookupDescriptor a method descriptor string the lookup type, if the request is for a method invocation, or describing the invocation type, if the request is for a field or constructor
   * @return the `MethodHandleDesc`
   * @throws NullPointerException if any of the non-ignored arguments are null
   * @throws IllegalArgumentException if the descriptor string is not a valid method or field descriptor
   */
  public static DirectMethodHandleDesc of(DirectMethodHandleDesc.Kind kind, ClassDesc owner, String name, String lookupDescriptor);

  /**
   * Creates a `MethodHandleDesc` corresponding to an invocation of a declared method or constructor.
   * @param kind The kind of method handle to be described; must be one of `SPECIAL, VIRTUAL, STATIC, INTERFACE_SPECIAL, INTERFACE_VIRTUAL, INTERFACE_STATIC, CONSTRUCTOR`
   * @param owner a `ClassDesc` describing the class containing the method or constructor
   * @param name the unqualified name of the method (ignored if `kind` is `CONSTRUCTOR`)
   * @param lookupMethodType a `MethodTypeDesc` describing the lookup type
   * @return the `MethodHandleDesc`
   * @throws NullPointerException if any non-ignored arguments are null
   * @throws IllegalArgumentException if the `name` has the incorrect format, or the kind is invalid
   */
  public static DirectMethodHandleDesc ofMethod(DirectMethodHandleDesc.Kind kind, ClassDesc owner, String name, MethodTypeDesc lookupMethodType);

  /**
   * Creates a `MethodHandleDesc` corresponding to a method handle that accesses a field.
   * @param kind the kind of the method handle to be described; must be one of `GETTER`, `SETTER`, `STATIC_GETTER`, or `STATIC_SETTER`
   * @param owner a `ClassDesc` describing the class containing the field
   * @param fieldName the unqualified name of the field
   * @param fieldType a `ClassDesc` describing the type of the field
   * @return the `MethodHandleDesc`
   * @throws NullPointerException if any of the arguments are null
   * @throws IllegalArgumentException if the `kind` is not one of the valid values or if the field name is not valid
   */
  public static DirectMethodHandleDesc ofField(DirectMethodHandleDesc.Kind kind, ClassDesc owner, String fieldName, ClassDesc fieldType);

  /**
   * Returns a `MethodHandleDesc` corresponding to invocation of a constructor
   * @param owner a `ClassDesc` describing the class containing the constructor
   * @param paramTypes `ClassDesc`s describing the parameter types of the constructor
   * @return the `MethodHandleDesc`
   * @throws NullPointerException if any argument or its contents is `null`
   */
  public static DirectMethodHandleDesc ofConstructor(ClassDesc owner, ClassDesc... paramTypes);

  /**
   * Returns a `MethodHandleDesc` that describes this method handle adapted to a different type, as if by `MethodHandle#asType(MethodType)`.
   * @param type a `MethodHandleDesc` describing the new method type
   * @return a `MethodHandleDesc` for the adapted method handle
   * @throws NullPointerException if the argument is `null`
   */
  public MethodHandleDesc asType(MethodTypeDesc type);

  /**
   * Returns a `MethodTypeDesc` describing the invocation type of the method handle described by this nominal descriptor.
   * @return a `MethodHandleDesc` describing the method handle type
   */
  public MethodTypeDesc invocationType();

  /**
   * Resolves this descriptor reflectively, emulating the resolution behavior of JVMS 5.4.3 and the access control behavior of JVMS 5.4.4.
   * @param lookup The `MethodHandles.Lookup` to provide name resolution and access control context
   * @return the resolved constant value
   * @throws ReflectiveOperationException if a class, method, or field could not be reflectively resolved in the course of resolution
   * @throws LinkageError if a linkage error occurs
   */
  public MethodHandle resolveConstantDesc(MethodHandles.Lookup lookup);

  /**
   * Compares the specified object with this descriptor for equality.
   * @param o the other object
   * @return whether this descriptor is equal to the other object
   */
  public boolean equals(Object o);
}
