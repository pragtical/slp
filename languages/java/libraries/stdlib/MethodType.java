import java.lang.invoke.MethodType;

/**
 * A method type represents the arguments and return type accepted and returned by a method handle, or the arguments and return type passed and expected by a method handle caller.
 */
public class MethodType extends Constable, TypeDescriptor, OfMethod, Serializable {

  /**
   * Finds or creates an instance of the given method type.
   * @param rtype the return type
   * @param ptypes the parameter types
   * @return a method type with the given components
   * @throws NullPointerException if `rtype` or `ptypes` or any element of `ptypes` is null
   * @throws IllegalArgumentException if any element of `ptypes` is `void.class`
   */
  public static MethodType methodType(Class<?> rtype, Class<?>[] ptypes);

  /**
   * Finds or creates a method type with the given components.
   * @param rtype the return type
   * @param ptypes the parameter types
   * @return a method type with the given components
   * @throws NullPointerException if `rtype` or `ptypes` or any element of `ptypes` is null
   * @throws IllegalArgumentException if any element of `ptypes` is `void.class`
   */
  public static MethodType methodType(Class<?> rtype, List<Class<?>> ptypes);

  /**
   * Finds or creates a method type with the given components.
   * @param rtype the return type
   * @param ptype0 the first parameter type
   * @param ptypes the remaining parameter types
   * @return a method type with the given components
   * @throws NullPointerException if `rtype` or `ptype0` or `ptypes` or any element of `ptypes` is null
   * @throws IllegalArgumentException if `ptype0` or `ptypes` or any element of `ptypes` is `void.class`
   */
  public static MethodType methodType(Class<?> rtype, Class<?> ptype0, Class<?>... ptypes);

  /**
   * Finds or creates a method type with the given components.
   * @param rtype the return type
   * @return a method type with the given return value
   * @throws NullPointerException if `rtype` is null
   */
  public static MethodType methodType(Class<?> rtype);

  /**
   * Finds or creates a method type with the given components.
   * @param rtype the return type
   * @param ptype0 the parameter type
   * @return a method type with the given return value and parameter type
   * @throws NullPointerException if `rtype` or `ptype0` is null
   * @throws IllegalArgumentException if `ptype0` is `void.class`
   */
  public static MethodType methodType(Class<?> rtype, Class<?> ptype0);

  /**
   * Finds or creates a method type with the given components.
   * @param rtype the return type
   * @param ptypes the method type which supplies the parameter types
   * @return a method type with the given components
   * @throws NullPointerException if `rtype` or `ptypes` is null
   */
  public static MethodType methodType(Class<?> rtype, MethodType ptypes);

  /**
   * Finds or creates a method type whose components are `Object` with an optional trailing `Object[]` array.
   * @param objectArgCount number of parameters (excluding the final array parameter if any)
   * @param finalArray whether there will be a trailing array parameter, of type `Object[]`
   * @return a generally applicable method type, for all calls of the given fixed argument count and a collected array of further arguments
   * @throws IllegalArgumentException if `objectArgCount` is negative or greater than 255 (or 254, if `finalArray` is true)
   */
  public static MethodType genericMethodType(int objectArgCount, boolean finalArray);

  /**
   * Finds or creates a method type whose components are all `Object`.
   * @param objectArgCount number of parameters
   * @return a generally applicable method type, for all calls of the given argument count
   * @throws IllegalArgumentException if `objectArgCount` is negative or greater than 255
   */
  public static MethodType genericMethodType(int objectArgCount);

  /**
   * Finds or creates a method type with a single different parameter type.
   * @param num the index (zero-based) of the parameter type to change
   * @param nptype a new parameter type to replace the old one with
   * @return the same type, except with the selected parameter changed
   * @throws IndexOutOfBoundsException if `num` is not a valid index into `parameterArray()`
   * @throws IllegalArgumentException if `nptype` is `void.class`
   * @throws NullPointerException if `nptype` is null
   */
  public MethodType changeParameterType(int num, Class<?> nptype);

  /**
   * Finds or creates a method type with additional parameter types.
   * @param num the position (zero-based) of the inserted parameter type(s)
   * @param ptypesToInsert zero or more new parameter types to insert into the parameter list
   * @return the same type, except with the selected parameter(s) inserted
   * @throws IndexOutOfBoundsException if `num` is negative or greater than `parameterCount()`
   * @throws IllegalArgumentException if any element of `ptypesToInsert` is `void.class` or if the resulting method type would have more than 255 parameter slots
   * @throws NullPointerException if `ptypesToInsert` or any of its elements is null
   */
  public MethodType insertParameterTypes(int num, Class<?>... ptypesToInsert);

  /**
   * Finds or creates a method type with additional parameter types.
   * @param ptypesToInsert zero or more new parameter types to insert after the end of the parameter list
   * @return the same type, except with the selected parameter(s) appended
   * @throws IllegalArgumentException if any element of `ptypesToInsert` is `void.class` or if the resulting method type would have more than 255 parameter slots
   * @throws NullPointerException if `ptypesToInsert` or any of its elements is null
   */
  public MethodType appendParameterTypes(Class<?>... ptypesToInsert);

  /**
   * Finds or creates a method type with additional parameter types.
   * @param num the position (zero-based) of the inserted parameter type(s)
   * @param ptypesToInsert zero or more new parameter types to insert into the parameter list
   * @return the same type, except with the selected parameter(s) inserted
   * @throws IndexOutOfBoundsException if `num` is negative or greater than `parameterCount()`
   * @throws IllegalArgumentException if any element of `ptypesToInsert` is `void.class` or if the resulting method type would have more than 255 parameter slots
   * @throws NullPointerException if `ptypesToInsert` or any of its elements is null
   */
  public MethodType insertParameterTypes(int num, List<Class<?>> ptypesToInsert);

  /**
   * Finds or creates a method type with additional parameter types.
   * @param ptypesToInsert zero or more new parameter types to insert after the end of the parameter list
   * @return the same type, except with the selected parameter(s) appended
   * @throws IllegalArgumentException if any element of `ptypesToInsert` is `void.class` or if the resulting method type would have more than 255 parameter slots
   * @throws NullPointerException if `ptypesToInsert` or any of its elements is null
   */
  public MethodType appendParameterTypes(List<Class<?>> ptypesToInsert);

  /**
   * Finds or creates a method type with some parameter types omitted.
   * @param start the index (zero-based) of the first parameter type to remove
   * @param end the index (greater than `start`) of the first parameter type after not to remove
   * @return the same type, except with the selected parameter(s) removed
   * @throws IndexOutOfBoundsException if `start` is negative or greater than `parameterCount()` or if `end` is negative or greater than `parameterCount()` or if `start` is greater than `end`
   */
  public MethodType dropParameterTypes(int start, int end);

  /**
   * Finds or creates a method type with a different return type.
   * @param nrtype a return parameter type to replace the old one with
   * @return the same type, except with the return type change
   * @throws NullPointerException if `nrtype` is null
   */
  public MethodType changeReturnType(Class<?> nrtype);

  /**
   * Reports if this type contains a primitive argument or return value.
   * @return true if any of the types are primitives
   */
  public boolean hasPrimitives();

  /**
   * Reports if this type contains a wrapper argument or return value.
   * @return true if any of the types are wrappers
   */
  public boolean hasWrappers();

  /**
   * Erases all reference types to `Object`.
   * @return a version of the original type with all reference types replaced
   */
  public MethodType erase();

  /**
   * Converts all types, both reference and primitive, to `Object`.
   * @return a version of the original type with all types replaced
   */
  public MethodType generic();

  /**
   * Converts all primitive types to their corresponding wrapper types.
   * @return a version of the original type with all primitive types replaced
   */
  public MethodType wrap();

  /**
   * Converts all wrapper types to their corresponding primitive types.
   * @return a version of the original type with all wrapper types replaced
   */
  public MethodType unwrap();

  /**
   * Returns the parameter type at the specified index, within this method type.
   * @param num the index (zero-based) of the desired parameter type
   * @return the selected parameter type
   * @throws IndexOutOfBoundsException if `num` is not a valid index into `parameterArray()`
   */
  public Class<?> parameterType(int num);

  /**
   * Returns the number of parameter types in this method type.
   * @return the number of parameter types
   */
  public int parameterCount();

  /**
   * Returns the return type of this method type.
   * @return the return type
   */
  public Class<?> returnType();

  /**
   * Presents the parameter types as a list (a convenience method).
   * @return the parameter types (as an immutable list)
   */
  public List<Class<?>> parameterList();

  /**
   * Returns the last parameter type of this method type.
   * @return the last parameter type if any, else `void.class`
   */
  public Class<?> lastParameterType();

  /**
   * Presents the parameter types as an array (a convenience method).
   * @return the parameter types (as a fresh copy if necessary)
   */
  public Class<?>[] parameterArray();

  /**
   * Compares the specified object with this type for equality.
   * @param x object to compare
   */
  public boolean equals(Object x);

  /**
   * Returns the hash code value for this method type.
   * @return the hash code value for this method type
   */
  public int hashCode();

  /**
   * Returns a string representation of the method type, of the form `"(PT0,PT1...)RT"`.
   */
  public String toString();

  /**
   * Finds or creates an instance of a method type of the given method descriptor (JVMS 4.3.3).
   * @param descriptor a method descriptor string
   * @param loader the class loader in which to look up the types
   * @return a method type of the given method descriptor
   * @throws NullPointerException if the string is `null`
   * @throws IllegalArgumentException if the string is not a method descriptor
   * @throws TypeNotPresentException if a named type cannot be found
   */
  public static MethodType fromMethodDescriptorString(String descriptor, ClassLoader loader);

  /**
   * Returns the descriptor string for this method type.
   */
  public String toMethodDescriptorString();

  /**
   * Returns the descriptor string for this method type.
   */
  public String descriptorString();

  /**
   * Returns a nominal descriptor for this instance, if one can be constructed, or an empty `Optional` if one cannot be.
   * @return An `Optional` containing the resulting nominal descriptor, or an empty `Optional` if one cannot be constructed.
   */
  public Optional<MethodTypeDesc> describeConstable();
}
