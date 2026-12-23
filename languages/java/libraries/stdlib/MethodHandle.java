import java.lang.invoke.MethodHandle;

/**
 * A method handle is a typed, directly executable reference to an underlying method, constructor, field, or similar low-level operation, with optional transformations of arguments or return values.
 */
public class MethodHandle extends Constable {

  /**
   * Reports the type of this method handle.
   * @return the method handle type
   */
  public MethodType type();

  /**
   * Invokes the method handle, allowing any caller type descriptor, but requiring an exact type match.
   * @param args the signature-polymorphic parameter list, statically represented using varargs
   * @return the signature-polymorphic result, statically represented using `Object`
   * @throws WrongMethodTypeException if the target's type is not identical with the caller's symbolic type descriptor
   * @throws Throwable anything thrown by the underlying method propagates unchanged through the method handle call
   */
  public Object invokeExact(Object... args);

  /**
   * Invokes the method handle, allowing any caller type descriptor, and optionally performing conversions on arguments and return values.
   * @param args the signature-polymorphic parameter list, statically represented using varargs
   * @return the signature-polymorphic result, statically represented using `Object`
   * @throws WrongMethodTypeException if the target's type cannot be adjusted to the caller's symbolic type descriptor
   * @throws ClassCastException if the target's type can be adjusted to the caller, but a reference cast fails
   * @throws Throwable anything thrown by the underlying method propagates unchanged through the method handle call
   */
  public Object invoke(Object... args);

  /**
   * Performs a variable arity invocation, passing the arguments in the given array to the method handle, as if via an inexact `invoke` from a call site which mentions only the type `Object`, and whose actual argument count is the length of the argument array.
   * @param arguments the arguments to pass to the target
   * @return the result returned by the target
   * @throws ClassCastException if an argument cannot be converted by reference casting
   * @throws WrongMethodTypeException if the target's type cannot be adjusted to take the given number of `Object` arguments
   * @throws Throwable anything thrown by the target method invocation
   */
  public Object invokeWithArguments(Object... arguments);

  /**
   * Performs a variable arity invocation, passing the arguments in the given list to the method handle, as if via an inexact `invoke` from a call site which mentions only the type `Object`, and whose actual argument count is the length of the argument list.
   * @param arguments the arguments to pass to the target
   * @return the result returned by the target
   * @throws NullPointerException if `arguments` is a null reference
   * @throws ClassCastException if an argument cannot be converted by reference casting
   * @throws WrongMethodTypeException if the target's type cannot be adjusted to take the given number of `Object` arguments
   * @throws Throwable anything thrown by the target method invocation
   */
  public Object invokeWithArguments(List<?> arguments);

  /**
   * Produces an adapter method handle which adapts the type of the current method handle to a new type.
   * @param newType the expected type of the new method handle
   * @return a method handle which delegates to `this` after performing any necessary argument conversions, and arranges for any necessary return value conversions
   * @throws NullPointerException if `newType` is a null reference
   * @throws WrongMethodTypeException if the conversion cannot be made
   */
  public MethodHandle asType(MethodType newType);

  /**
   * Makes an array-spreading method handle, which accepts a trailing array argument and spreads its elements as positional arguments.
   * @param arrayType usually `Object[]`, the type of the array argument from which to extract the spread arguments
   * @param arrayLength the number of arguments to spread from an incoming array argument
   * @return a new method handle which spreads its final array argument, before calling the original method handle
   * @throws NullPointerException if `arrayType` is a null reference
   * @throws IllegalArgumentException if `arrayType` is not an array type, or if target does not have at least `arrayLength` parameter types, or if `arrayLength` is negative, or if the resulting method handle's type would have too many parameters
   * @throws WrongMethodTypeException if the implied `asType` call fails
   */
  public MethodHandle asSpreader(Class<?> arrayType, int arrayLength);

  /**
   * Makes an array-spreading method handle, which accepts an array argument at a given position and spreads its elements as positional arguments in place of the array.
   * @param spreadArgPos the position (zero-based index) in the argument list at which spreading should start.
   * @param arrayType usually `Object[]`, the type of the array argument from which to extract the spread arguments
   * @param arrayLength the number of arguments to spread from an incoming array argument
   * @return a new method handle which spreads an array argument at a given position, before calling the original method handle
   * @throws NullPointerException if `arrayType` is a null reference
   * @throws WrongMethodTypeException if the implied `asType` call fails
   */
  public MethodHandle asSpreader(int spreadArgPos, Class<?> arrayType, int arrayLength);

  /**
   * Adapts this method handle to be `variable arity` if the boolean flag is true, else `fixed arity`.
   * @param makeVarargs true if the return method handle should have variable arity behavior
   * @return a method handle of the same type, with possibly adjusted variable arity behavior
   * @throws IllegalArgumentException if `makeVarargs` is true and this method handle does not have a trailing array parameter
   */
  public MethodHandle withVarargs(boolean makeVarargs);

  /**
   * Makes an array-collecting method handle, which accepts a given number of trailing positional arguments and collects them into an array argument.
   * @param arrayType often `Object[]`, the type of the array argument which will collect the arguments
   * @param arrayLength the number of arguments to collect into a new array argument
   * @return a new method handle which collects some trailing argument into an array, before calling the original method handle
   * @throws NullPointerException if `arrayType` is a null reference
   * @throws WrongMethodTypeException if the implied `asType` call fails
   */
  public MethodHandle asCollector(Class<?> arrayType, int arrayLength);

  /**
   * Makes an array-collecting method handle, which accepts a given number of positional arguments starting at a given position, and collects them into an array argument.
   * @param collectArgPos the zero-based position in the parameter list at which to start collecting.
   * @param arrayType often `Object[]`, the type of the array argument which will collect the arguments
   * @param arrayLength the number of arguments to collect into a new array argument
   * @return a new method handle which collects some arguments into an array, before calling the original method handle
   * @throws NullPointerException if `arrayType` is a null reference
   * @throws WrongMethodTypeException if the implied `asType` call fails
   */
  public MethodHandle asCollector(int collectArgPos, Class<?> arrayType, int arrayLength);

  /**
   * Makes a variable arity adapter which is able to accept any number of trailing positional arguments and collect them into an array argument.
   * @param arrayType often `Object[]`, the type of the array argument which will collect the arguments
   * @return a new method handle which can collect any number of trailing arguments into an array, before calling the original method handle
   * @throws NullPointerException if `arrayType` is a null reference
   * @throws IllegalArgumentException if `arrayType` is not an array type or `arrayType` is not assignable to this method handle's trailing parameter type
   */
  public MethodHandle asVarargsCollector(Class<?> arrayType);

  /**
   * Determines if this method handle supports `variable arity` calls.
   * @return true if this method handle accepts more than one arity of plain, inexact `invoke` calls
   */
  public boolean isVarargsCollector();

  /**
   * Makes a fixed arity method handle which is otherwise equivalent to the current method handle.
   * @return a new method handle which accepts only a fixed number of arguments
   */
  public MethodHandle asFixedArity();

  /**
   * Binds a value `x` to the first argument of a method handle, without invoking it.
   * @param x the value to bind to the first argument of the target
   * @return a new method handle which prepends the given value to the incoming argument list, before calling the original method handle
   * @throws IllegalArgumentException if the target does not have a leading parameter type that is a reference type
   * @throws ClassCastException if `x` cannot be converted to the leading parameter type of the target
   */
  public MethodHandle bindTo(Object x);

  /**
   * Return a nominal descriptor for this instance, if one can be constructed, or an empty `Optional` if one cannot be.
   * @return An `Optional` containing the resulting nominal descriptor, or an empty `Optional` if one cannot be constructed.
   */
  public Optional<MethodHandleDesc> describeConstable();

  /**
   * Returns a string representation of the method handle, starting with the string `"MethodHandle"` and ending with the string representation of the method handle's type.
   * @return a string representation of the method handle
   */
  public String toString();
}
