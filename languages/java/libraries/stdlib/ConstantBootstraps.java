import java.lang.invoke.ConstantBootstraps;

/**
 * Bootstrap methods for dynamically-computed constants.
 */
public class ConstantBootstraps {

  /**
   * Returns a `null` object reference for the reference type specified by `type`.
   * @param lookup unused
   * @param name unused
   * @param type a reference type
   * @return a `null` value
   * @throws IllegalArgumentException if `type` is not a reference type
   */
  public static Object nullConstant(MethodHandles.Lookup lookup, String name, Class<?> type);

  /**
   * Returns a `Class` mirror for the primitive type whose type descriptor is specified by `name`.
   * @param lookup unused
   * @param name the descriptor (JVMS 4.3) of the desired primitive type
   * @param type the required result type (must be `Class.class`)
   * @return the `Class` mirror
   * @throws IllegalArgumentException if the name is not a descriptor for a primitive type or the type is not `Class.class`
   */
  public static Class<?> primitiveClass(MethodHandles.Lookup lookup, String name, Class<?> type);

  /**
   * Returns an `enum` constant of the type specified by `type` with the name specified by `name`.
   * @param lookup the lookup context describing the class performing the operation (normally stacked by the JVM)
   * @param name the name of the constant to return, which must exactly match an enum constant in the specified type.
   * @param type the `Class` object describing the enum type for which a constant is to be returned
   * @return the enum constant of the specified enum type with the specified name
   * @throws IllegalAccessError if the declaring class or the field is not accessible to the class performing the operation
   * @throws IllegalArgumentException if the specified enum type has no constant with the specified name, or the specified class object does not represent an enum type
   */
  public static E enumConstant(MethodHandles.Lookup lookup, String name, Class<E> type);

  /**
   * Returns the value of a static final field.
   * @param lookup the lookup context describing the class performing the operation (normally stacked by the JVM)
   * @param name the name of the field
   * @param type the type of the field
   * @param declaringClass the class in which the field is declared
   * @return the value of the field
   * @throws IllegalAccessError if the declaring class or the field is not accessible to the class performing the operation
   * @throws NoSuchFieldError if the specified field does not exist
   * @throws IncompatibleClassChangeError if the specified field is not `final`
   */
  public static Object getStaticFinal(MethodHandles.Lookup lookup, String name, Class<?> type, Class<?> declaringClass);

  /**
   * Returns the value of a static final field declared in the class which is the same as the field's type (or, for primitive-valued fields, declared in the wrapper class.) This is a simplified form of `#getStaticFinal(MethodHandles.Lookup, String, Class, Class)` for the case where a class declares distinguished constant instances of itself.
   * @param lookup the lookup context describing the class performing the operation (normally stacked by the JVM)
   * @param name the name of the field
   * @param type the type of the field
   * @return the value of the field
   * @throws IllegalAccessError if the declaring class or the field is not accessible to the class performing the operation
   * @throws NoSuchFieldError if the specified field does not exist
   * @throws IncompatibleClassChangeError if the specified field is not `final`
   */
  public static Object getStaticFinal(MethodHandles.Lookup lookup, String name, Class<?> type);

  /**
   * Returns the result of invoking a method handle with the provided arguments.
   * @param lookup unused
   * @param name unused
   * @param type the desired type of the value to be returned, which must be compatible with the return type of the method handle
   * @param handle the method handle to be invoked
   * @param args the arguments to pass to the method handle, as if with `MethodHandle#invokeWithArguments`. Each argument may be `null`.
   * @return the result of invoking the method handle
   * @throws WrongMethodTypeException if the handle's method type cannot be adjusted to take the given number of arguments, or if the handle's return type cannot be adjusted to the desired type
   * @throws ClassCastException if an argument or the result produced by invoking the handle cannot be converted by reference casting
   * @throws Throwable anything thrown by the method handle invocation
   */
  public static Object invoke(MethodHandles.Lookup lookup, String name, Class<?> type, MethodHandle handle, Object... args);

  /**
   * Finds a `VarHandle` for an instance field.
   * @param lookup the lookup context describing the class performing the operation (normally stacked by the JVM)
   * @param name the name of the field
   * @param type the required result type (must be `Class<VarHandle>`)
   * @param declaringClass the class in which the field is declared
   * @param fieldType the type of the field
   * @return the `VarHandle`
   * @throws IllegalAccessError if the declaring class or the field is not accessible to the class performing the operation
   * @throws NoSuchFieldError if the specified field does not exist
   * @throws IllegalArgumentException if the type is not `VarHandle`
   */
  public static VarHandle fieldVarHandle(MethodHandles.Lookup lookup, String name, Class<VarHandle> type, Class<?> declaringClass, Class<?> fieldType);

  /**
   * Finds a `VarHandle` for a static field.
   * @param lookup the lookup context describing the class performing the operation (normally stacked by the JVM)
   * @param name the name of the field
   * @param type the required result type (must be `Class<VarHandle>`)
   * @param declaringClass the class in which the field is declared
   * @param fieldType the type of the field
   * @return the `VarHandle`
   * @throws IllegalAccessError if the declaring class or the field is not accessible to the class performing the operation
   * @throws NoSuchFieldError if the specified field does not exist
   * @throws IllegalArgumentException if the type is not `VarHandle`
   */
  public static VarHandle staticFieldVarHandle(MethodHandles.Lookup lookup, String name, Class<VarHandle> type, Class<?> declaringClass, Class<?> fieldType);

  /**
   * Finds a `VarHandle` for an array type.
   * @param lookup the lookup context describing the class performing the operation (normally stacked by the JVM)
   * @param name unused
   * @param type the required result type (must be `Class<VarHandle>`)
   * @param arrayClass the type of the array
   * @return the `VarHandle`
   * @throws IllegalAccessError if the component type of the array is not accessible to the class performing the operation
   * @throws IllegalArgumentException if the type is not `VarHandle`
   */
  public static VarHandle arrayVarHandle(MethodHandles.Lookup lookup, String name, Class<VarHandle> type, Class<?> arrayClass);

  /**
   * Applies a conversion from a source type to a destination type.
   * @param lookup unused
   * @param name unused
   * @param dstType the destination type of the conversion
   * @param value the value to be converted, may be null
   * @return the converted value
   * @throws ClassCastException when `dstType` is `void`; when `dstType` is a reference type, and the reference cast fails; or when `dstType` is primitive, and `value` is an instance of a reference type that is not a wrapper class
   */
  public static Object explicitCast(MethodHandles.Lookup lookup, String name, Class<?> dstType, Object value);
}
