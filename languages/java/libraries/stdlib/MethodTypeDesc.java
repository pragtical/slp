import java.lang.constant.MethodTypeDesc;

/**
 * A nominal descriptor for a `MethodType` constant.
 */
public interface MethodTypeDesc extends ConstantDesc, TypeDescriptor, OfMethod {

  /**
   * Creates a `MethodTypeDesc` given a method descriptor string.
   * @param descriptor a method descriptor string
   * @return a `MethodTypeDesc` describing the desired method type
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalArgumentException if the descriptor string is not a valid method descriptor
   */
  public static MethodTypeDesc ofDescriptor(String descriptor);

  /**
   * {@return a `MethodTypeDesc` with the given return type and no parameter types}
   * @param returnDesc a `ClassDesc` describing the return type
   * @throws NullPointerException if `returnDesc` is `null`
   */
  public static MethodTypeDesc of(ClassDesc returnDesc);

  /**
   * {@return a `MethodTypeDesc` given the return type and a list of parameter types}
   * @param returnDesc a `ClassDesc` describing the return type
   * @param paramDescs a `List` of `ClassDesc`s describing the parameter types
   * @throws NullPointerException if any argument or its contents are `null`
   * @throws IllegalArgumentException if any element of `paramDescs` is a `ClassDesc` for `void`
   */
  public static MethodTypeDesc of(ClassDesc returnDesc, List<ClassDesc> paramDescs);

  /**
   * Returns a `MethodTypeDesc` given the return type and parameter types.
   * @param returnDesc a `ClassDesc` describing the return type
   * @param paramDescs `ClassDesc`s describing the argument types
   * @return a `MethodTypeDesc` describing the desired method type
   * @throws NullPointerException if any argument or its contents are `null`
   * @throws IllegalArgumentException if any element of `paramDescs` is a `ClassDesc` for `void`
   */
  public static MethodTypeDesc of(ClassDesc returnDesc, ClassDesc... paramDescs);

  /**
   * Gets the return type of the method type described by this `MethodTypeDesc`.
   * @return a `ClassDesc` describing the return type of the method type
   */
  public ClassDesc returnType();

  /**
   * Returns the number of parameters of the method type described by this `MethodTypeDesc`.
   * @return the number of parameters
   */
  public int parameterCount();

  /**
   * Returns the parameter type of the `index`'th parameter of the method type described by this `MethodTypeDesc`.
   * @param index the index of the parameter to retrieve
   * @return a `ClassDesc` describing the desired parameter type
   * @throws IndexOutOfBoundsException if the index is outside the half-open range `[0, parameterCount())`
   */
  public ClassDesc parameterType(int index);

  /**
   * Returns the parameter types as an immutable `List`.
   * @return a `List` of `ClassDesc` describing the parameter types
   */
  public List<ClassDesc> parameterList();

  /**
   * Returns the parameter types as an array.
   * @return an array of `ClassDesc` describing the parameter types
   */
  public ClassDesc[] parameterArray();

  /**
   * Returns a `MethodTypeDesc` that is identical to this one, except with the specified return type.
   * @param returnType a `ClassDesc` describing the new return type
   * @return a `MethodTypeDesc` describing the desired method type
   * @throws NullPointerException if the argument is `null`
   */
  public MethodTypeDesc changeReturnType(ClassDesc returnType);

  /**
   * Returns a `MethodTypeDesc` that is identical to this one, except that a single parameter type has been changed to the specified type.
   * @param index the index of the parameter to change
   * @param paramType a `ClassDesc` describing the new parameter type
   * @return a `MethodTypeDesc` describing the desired method type
   * @throws NullPointerException if any argument is `null`
   * @throws IndexOutOfBoundsException if the index is outside the half-open range `[0, parameterCount)`
   */
  public MethodTypeDesc changeParameterType(int index, ClassDesc paramType);

  /**
   * Returns a `MethodTypeDesc` that is identical to this one, except that a range of parameter types have been removed.
   * @param start the index of the first parameter to remove
   * @param end the index after the last parameter to remove
   * @return a `MethodTypeDesc` describing the desired method type
   * @throws IndexOutOfBoundsException if `start` is outside the half-open range `[0, parameterCount)`, or `end` is outside the closed range `[0, parameterCount]`, or if `start > end`
   */
  public MethodTypeDesc dropParameterTypes(int start, int end);

  /**
   * Returns a `MethodTypeDesc` that is identical to this one, except that a range of additional parameter types have been inserted.
   * @param pos the index at which to insert the first inserted parameter
   * @param paramTypes `ClassDesc`s describing the new parameter types to insert
   * @return a `MethodTypeDesc` describing the desired method type
   * @throws NullPointerException if any argument or its contents are `null`
   * @throws IndexOutOfBoundsException if `pos` is outside the closed range `[0, parameterCount]`
   * @throws IllegalArgumentException if any element of `paramTypes` is a `ClassDesc` for `void`
   */
  public MethodTypeDesc insertParameterTypes(int pos, ClassDesc... paramTypes);

  /**
   * Returns the method type descriptor string.
   * @return the method type descriptor string
   */
  public String descriptorString();

  /**
   * Returns a human-readable descriptor for this method type, using the canonical names for parameter and return types.
   * @return the human-readable descriptor for this method type
   */
  public String displayDescriptor();

  /**
   * Resolves this descriptor reflectively, emulating the resolution behavior of JVMS 5.4.3 and the access control behavior of JVMS 5.4.4.
   * @param lookup The `MethodHandles.Lookup` to provide name resolution and access control context
   * @return the resolved constant value
   * @throws ReflectiveOperationException if a class, method, or field could not be reflectively resolved in the course of resolution
   * @throws LinkageError if a linkage error occurs
   */
  public MethodType resolveConstantDesc(MethodHandles.Lookup lookup);

  /**
   * Compares the specified object with this descriptor for equality.
   * @param o the other object
   * @return whether this descriptor is equal to the other object
   */
  public boolean equals(Object o);
}
