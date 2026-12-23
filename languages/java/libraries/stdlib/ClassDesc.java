import java.lang.constant.ClassDesc;

/**
 * A nominal descriptor for a `Class` constant.
 */
public interface ClassDesc extends ConstantDesc, TypeDescriptor, OfField {

  /**
   * Returns a `ClassDesc` for a class or interface type, given the name of the class or interface, such as `"java.lang.String"`.
   * @param name the fully qualified (dot-separated) binary class name
   * @return a `ClassDesc` describing the desired class
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalArgumentException if the name string is not in the correct format
   */
  public static ClassDesc of(String name);

  /**
   * Returns a `ClassDesc` for a class or interface type, given the name of the class or interface in internal form, such as `"java/lang/String"`.
   * @param name the fully qualified class name, in internal (slash-separated) form
   * @return a `ClassDesc` describing the desired class
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalArgumentException if the name string is not in the correct format
   */
  public static ClassDesc ofInternalName(String name);

  /**
   * Returns a `ClassDesc` for a class or interface type, given a package name and the unqualified (simple) name for the class or interface.
   * @param packageName the package name (dot-separated); if the package name is the empty string, the class is considered to be in the unnamed package
   * @param className the unqualified (simple) class name
   * @return a `ClassDesc` describing the desired class
   * @throws NullPointerException if any argument is `null`
   * @throws IllegalArgumentException if the package name or class name are not in the correct format
   */
  public static ClassDesc of(String packageName, String className);

  /**
   * Returns a `ClassDesc` given a descriptor string for a class, interface, array, or primitive type.
   * @param descriptor a field descriptor string
   * @return a `ClassDesc` describing the desired class
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalArgumentException if the descriptor string is not in the correct format
   */
  public static ClassDesc ofDescriptor(String descriptor);

  /**
   * Returns a `ClassDesc` for an array type whose component type is described by this `ClassDesc`.
   * @return a `ClassDesc` describing the array type
   * @throws IllegalStateException if the resulting `ClassDesc` would have an array rank of greater than 255
   */
  public ClassDesc arrayType();

  /**
   * Returns a `ClassDesc` for an array type of the specified rank, whose component type is described by this `ClassDesc`.
   * @param rank the rank of the array
   * @return a `ClassDesc` describing the array type
   * @throws IllegalArgumentException if the rank is less than or equal to zero or if the rank of the resulting array type is greater than 255
   */
  public ClassDesc arrayType(int rank);

  /**
   * Returns a `ClassDesc` for a nested class of the class or interface type described by this `ClassDesc`.
   * @param nestedName the unqualified name of the nested class
   * @return a `ClassDesc` describing the nested class
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalStateException if this `ClassDesc` does not describe a class or interface type
   * @throws IllegalArgumentException if the nested class name is invalid
   */
  public ClassDesc nested(String nestedName);

  /**
   * Returns a `ClassDesc` for a nested class of the class or interface type described by this `ClassDesc`.
   * @param firstNestedName the unqualified name of the first level of nested class
   * @param moreNestedNames the unqualified name(s) of the remaining levels of nested class
   * @return a `ClassDesc` describing the nested class
   * @throws NullPointerException if any argument or its contents is `null`
   * @throws IllegalStateException if this `ClassDesc` does not describe a class or interface type
   * @throws IllegalArgumentException if the nested class name is invalid
   */
  public ClassDesc nested(String firstNestedName, String... moreNestedNames);

  /**
   * Returns whether this `ClassDesc` describes an array type.
   * @return whether this `ClassDesc` describes an array type
   */
  public boolean isArray();

  /**
   * Returns whether this `ClassDesc` describes a primitive type.
   * @return whether this `ClassDesc` describes a primitive type
   */
  public boolean isPrimitive();

  /**
   * Returns whether this `ClassDesc` describes a class or interface type.
   * @return whether this `ClassDesc` describes a class or interface type
   */
  public boolean isClassOrInterface();

  /**
   * Returns the component type of this `ClassDesc`, if it describes an array type, or `null` otherwise.
   * @return a `ClassDesc` describing the component type, or `null` if this descriptor does not describe an array type
   */
  public ClassDesc componentType();

  /**
   * Returns the package name of this `ClassDesc`, if it describes a class or interface type.
   * @return the package name, or the empty string if the class is in the default package, or this `ClassDesc` does not describe a class or interface type
   */
  public String packageName();

  /**
   * Returns a human-readable name for this `ClassDesc`.
   */
  public String displayName();

  /**
   * Returns a field type descriptor string for this type
   * @return the descriptor string
   */
  public String descriptorString();

  /**
   * Resolves this descriptor reflectively, emulating the resolution behavior of JVMS 5.4.3 and the access control behavior of JVMS 5.4.4.
   * @param lookup The `MethodHandles.Lookup` to provide name resolution and access control context
   * @return the resolved constant value
   * @throws ReflectiveOperationException if a class, method, or field could not be reflectively resolved in the course of resolution
   * @throws LinkageError if a linkage error occurs
   */
  public Class<?> resolveConstantDesc(MethodHandles.Lookup lookup);

  /**
   * Compare the specified object with this descriptor for equality.
   * @param o the other object
   * @return whether this descriptor is equal to the other object
   */
  public boolean equals(Object o);
}
