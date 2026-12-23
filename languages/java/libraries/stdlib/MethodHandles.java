import java.lang.invoke.MethodHandles;

/**
 * This class consists exclusively of static methods that operate on or return method handles.
 */
public class MethodHandles {

  /**
   * Returns a `lookup object` with full capabilities to emulate all supported bytecode behaviors of the caller.
   * @return a lookup object for the caller of this method, with `original` and `full privilege access`.
   * @throws IllegalCallerException if there is no caller frame on the stack.
   */
  public static Lookup lookup();

  /**
   * Returns a `lookup object` which is trusted minimally.
   * @return a lookup object which is trusted minimally
   */
  public static Lookup publicLookup();

  /**
   * Returns a `lookup` object on a target class to emulate all supported bytecode behaviors, including private access.
   * @param targetClass the target class
   * @param caller the caller lookup object
   * @return a lookup object for the target class, with private access
   * @throws IllegalArgumentException if `targetClass` is a primitive type or void or array class
   * @throws NullPointerException if `targetClass` or `caller` is `null`
   * @throws IllegalAccessException if any of the other access checks specified above fails
   */
  public static Lookup privateLookupIn(Class<?> targetClass, Lookup caller);

  /**
   * Returns the class data associated with the lookup class of the given `caller` lookup object, or `null`.
   * @param caller the lookup context describing the class performing the operation (normally stacked by the JVM)
   * @param name must be `ConstantDescs#DEFAULT_NAME` (`"_"`)
   * @param type the type of the class data
   * @return the value of the class data if present in the lookup class; otherwise `null`
   * @throws IllegalArgumentException if name is not `"_"`
   * @throws IllegalAccessException if the lookup context does not have `original` access
   * @throws ClassCastException if the class data cannot be converted to the given `type`
   * @throws NullPointerException if `caller` or `type` argument is `null`
   */
  public static T classData(Lookup caller, String name, Class<T> type);

  /**
   * Returns the element at the specified index in the `class data`, if the class data associated with the lookup class of the given `caller` lookup object is a `List`.
   * @param caller the lookup context describing the class performing the operation (normally stacked by the JVM)
   * @param name must be `java.lang.constant.ConstantDescs#DEFAULT_NAME` (`"_"`)
   * @param type the type of the element at the given index in the class data
   * @param index index of the element in the class data
   * @return the element at the given index in the class data if the class data is present; otherwise `null`
   * @throws IllegalArgumentException if name is not `"_"`
   * @throws IllegalAccessException if the lookup context does not have `original` access
   * @throws ClassCastException if the class data cannot be converted to `List` or the element at the specified index cannot be converted to the given type
   * @throws IndexOutOfBoundsException if the index is out of range
   * @throws NullPointerException if `caller` or `type` argument is `null`; or if unboxing operation fails because the element at the given index is `null`
   */
  public static T classDataAt(Lookup caller, String name, Class<T> type, int index);

  /**
   * Performs an unchecked "crack" of a direct method handle.
   * @param expected a class object representing the desired result type `T`
   * @param target a direct method handle to crack into symbolic reference components
   * @return a reference to the method, constructor, or field object
   * @throws NullPointerException if either argument is `null`
   * @throws IllegalArgumentException if the target is not a direct method handle
   * @throws ClassCastException if the member is not of the expected type
   */
  public static T reflectAs(Class<T> expected, MethodHandle target);

  /**
   * Produces a method handle constructing arrays of a desired type, as if by the `anewarray` bytecode.
   * @param arrayClass an array type
   * @return a method handle which can create arrays of the given type
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalArgumentException if `arrayClass` is not an array type
   */
  public static MethodHandle arrayConstructor(Class<?> arrayClass);

  /**
   * Produces a method handle returning the length of an array, as if by the `arraylength` bytecode.
   * @param arrayClass an array type
   * @return a method handle which can retrieve the length of an array of the given array type
   * @throws NullPointerException if the argument is `null`
   * @throws IllegalArgumentException if arrayClass is not an array type
   */
  public static MethodHandle arrayLength(Class<?> arrayClass);

  /**
   * Produces a method handle giving read access to elements of an array, as if by the `aaload` bytecode.
   * @param arrayClass an array type
   * @return a method handle which can load values from the given array type
   * @throws NullPointerException if the argument is null
   * @throws IllegalArgumentException if arrayClass is not an array type
   */
  public static MethodHandle arrayElementGetter(Class<?> arrayClass);

  /**
   * Produces a method handle giving write access to elements of an array, as if by the `astore` bytecode.
   * @param arrayClass the class of an array
   * @return a method handle which can store values into the array type
   * @throws NullPointerException if the argument is null
   * @throws IllegalArgumentException if arrayClass is not an array type
   */
  public static MethodHandle arrayElementSetter(Class<?> arrayClass);

  /**
   * Produces a VarHandle giving access to elements of an array of type `arrayClass`.
   * @param arrayClass the class of an array, of type `T[]`
   * @return a VarHandle giving access to elements of an array
   * @throws NullPointerException if the arrayClass is null
   * @throws IllegalArgumentException if arrayClass is not an array type
   */
  public static VarHandle arrayElementVarHandle(Class<?> arrayClass);

  /**
   * Produces a VarHandle giving access to elements of a `byte[]` array viewed as if it were a different primitive array type, such as `int[]` or `long[]`.
   * @param viewArrayClass the view array class, with a component type of type `T`
   * @param byteOrder the endianness of the view array elements, as stored in the underlying `byte` array
   * @return a VarHandle giving access to elements of a `byte[]` array viewed as if elements corresponding to the components type of the view array class
   * @throws NullPointerException if viewArrayClass or byteOrder is null
   * @throws IllegalArgumentException if viewArrayClass is not an array type
   * @throws UnsupportedOperationException if the component type of viewArrayClass is not supported as a variable type
   */
  public static VarHandle byteArrayViewVarHandle(Class<?> viewArrayClass, ByteOrder byteOrder);

  /**
   * Produces a VarHandle giving access to elements of a `ByteBuffer` viewed as if it were an array of elements of a different primitive component type to that of `byte`, such as `int[]` or `long[]`.
   * @param viewArrayClass the view array class, with a component type of type `T`
   * @param byteOrder the endianness of the view array elements, as stored in the underlying `ByteBuffer` (Note this overrides the endianness of a `ByteBuffer`)
   * @return a VarHandle giving access to elements of a `ByteBuffer` viewed as if elements corresponding to the components type of the view array class
   * @throws NullPointerException if viewArrayClass or byteOrder is null
   * @throws IllegalArgumentException if viewArrayClass is not an array type
   * @throws UnsupportedOperationException if the component type of viewArrayClass is not supported as a variable type
   */
  public static VarHandle byteBufferViewVarHandle(Class<?> viewArrayClass, ByteOrder byteOrder);

  /**
   * Produces a method handle which will invoke any method handle of the given `type`, with a given number of trailing arguments replaced by a single trailing `Object[]` array.
   * @param type the desired target type
   * @param leadingArgCount number of fixed arguments, to be passed unchanged to the target
   * @return a method handle suitable for invoking any method handle of the given type
   * @throws NullPointerException if `type` is null
   * @throws IllegalArgumentException if `leadingArgCount` is not in the range from 0 to `type.parameterCount()` inclusive, or if the resulting method handle's type would have too many parameters
   */
  public static MethodHandle spreadInvoker(MethodType type, int leadingArgCount);

  /**
   * Produces a special invoker method handle which can be used to invoke any method handle of the given type, as if by `invokeExact`.
   * @param type the desired target type
   * @return a method handle suitable for invoking any method handle of the given type
   * @throws IllegalArgumentException if the resulting method handle's type would have too many parameters
   */
  public static MethodHandle exactInvoker(MethodType type);

  /**
   * Produces a special invoker method handle which can be used to invoke any method handle compatible with the given type, as if by `invoke`.
   * @param type the desired target type
   * @return a method handle suitable for invoking any method handle convertible to the given type
   * @throws IllegalArgumentException if the resulting method handle's type would have too many parameters
   */
  public static MethodHandle invoker(MethodType type);

  /**
   * Produces a special invoker method handle which can be used to invoke a signature-polymorphic access mode method on any VarHandle whose associated access mode type is compatible with the given type.
   * @param accessMode the VarHandle access mode
   * @param type the desired target type
   * @return a method handle suitable for invoking an access mode method of any VarHandle whose access mode type is of the given type.
   */
  public static MethodHandle varHandleExactInvoker(VarHandle.AccessMode accessMode, MethodType type);

  /**
   * Produces a special invoker method handle which can be used to invoke a signature-polymorphic access mode method on any VarHandle whose associated access mode type is compatible with the given type.
   * @param accessMode the VarHandle access mode
   * @param type the desired target type
   * @return a method handle suitable for invoking an access mode method of any VarHandle whose access mode type is convertible to the given type.
   */
  public static MethodHandle varHandleInvoker(VarHandle.AccessMode accessMode, MethodType type);

  /**
   * Produces a method handle which adapts the type of the given method handle to a new type by pairwise argument and return type conversion.
   * @param target the method handle to invoke after arguments are retyped
   * @param newType the expected type of the new method handle
   * @return a method handle which delegates to the target after performing any necessary argument conversions, and arranges for any necessary return value conversions
   * @throws NullPointerException if either argument is null
   * @throws WrongMethodTypeException if the conversion cannot be made
   */
  public static MethodHandle explicitCastArguments(MethodHandle target, MethodType newType);

  /**
   * Produces a method handle which adapts the calling sequence of the given method handle to a new type, by reordering the arguments.
   * @param target the method handle to invoke after arguments are reordered
   * @param newType the expected type of the new method handle
   * @param reorder an index array which controls the reordering
   * @return a method handle which delegates to the target after it drops unused arguments and moves and/or duplicates the other arguments
   * @throws NullPointerException if any argument is null
   */
  public static MethodHandle permuteArguments(MethodHandle target, MethodType newType, int... reorder);

  /**
   * Produces a method handle of the requested return type which returns the given constant value every time it is invoked.
   * @param type the return type of the desired method handle
   * @param value the value to return
   * @return a method handle of the given return type and no arguments, which always returns the given value
   * @throws NullPointerException if the `type` argument is null
   * @throws ClassCastException if the value cannot be converted to the required return type
   * @throws IllegalArgumentException if the given type is `void.class`
   */
  public static MethodHandle constant(Class<?> type, Object value);

  /**
   * Produces a method handle which returns its sole argument when invoked.
   * @param type the type of the sole parameter and return value of the desired method handle
   * @return a unary method handle which accepts and returns the given type
   * @throws NullPointerException if the argument is null
   * @throws IllegalArgumentException if the given type is `void.class`
   */
  public static MethodHandle identity(Class<?> type);

  /**
   * Produces a constant method handle of the requested return type which returns the default value for that type every time it is invoked.
   * @param type the expected return type of the desired method handle
   * @return a constant method handle that takes no arguments and returns the default value of the given type (or void, if the type is void)
   * @throws NullPointerException if the argument is null
   */
  public static MethodHandle zero(Class<?> type);

  /**
   * Produces a method handle of the requested type which ignores any arguments, does nothing, and returns a suitable default depending on the return type.
   * @param type the type of the desired method handle
   * @return a constant method handle of the given type, which returns a default value of the given return type
   * @throws NullPointerException if the argument is null
   */
  public static MethodHandle empty(MethodType type);

  /**
   * Provides a target method handle with one or more bound arguments in advance of the method handle's invocation.
   * @param target the method handle to invoke after the argument is inserted
   * @param pos where to insert the argument (zero for the first)
   * @param values the series of arguments to insert
   * @return a method handle which inserts an additional argument, before calling the original method handle
   * @throws NullPointerException if the target or the `values` array is null
   * @throws IllegalArgumentException if `pos` is less than `0` or greater than `N - L` where `N` is the arity of the target method handle and `L` is the length of the values array.
   * @throws ClassCastException if an argument does not match the corresponding bound parameter type.
   */
  public static MethodHandle insertArguments(MethodHandle target, int pos, Object... values);

  /**
   * Produces a method handle which will discard some dummy arguments before calling some other specified target method handle.
   * @param target the method handle to invoke after the arguments are dropped
   * @param pos position of first argument to drop (zero for the leftmost)
   * @param valueTypes the type(s) of the argument(s) to drop
   * @return a method handle which drops arguments of the given types, before calling the original method handle
   * @throws NullPointerException if the target is null, or if the `valueTypes` list or any of its elements is null
   * @throws IllegalArgumentException if any element of `valueTypes` is `void.class`, or if `pos` is negative or greater than the arity of the target, or if the new method handle's type would have too many parameters
   */
  public static MethodHandle dropArguments(MethodHandle target, int pos, List<Class<?>> valueTypes);

  /**
   * Produces a method handle which will discard some dummy arguments before calling some other specified target method handle.
   * @param target the method handle to invoke after the arguments are dropped
   * @param pos position of first argument to drop (zero for the leftmost)
   * @param valueTypes the type(s) of the argument(s) to drop
   * @return a method handle which drops arguments of the given types, before calling the original method handle
   * @throws NullPointerException if the target is null, or if the `valueTypes` array or any of its elements is null
   * @throws IllegalArgumentException if any element of `valueTypes` is `void.class`, or if `pos` is negative or greater than the arity of the target, or if the new method handle's type would have too many parameters
   */
  public static MethodHandle dropArguments(MethodHandle target, int pos, Class<?>... valueTypes);

  /**
   * Adapts a target method handle to match the given parameter type list.
   * @param target the method handle to adapt
   * @param skip number of targets parameters to disregard (they will be unchanged)
   * @param newTypes the list of types to match `target`'s parameter type list to
   * @param pos place in `newTypes` where the non-skipped target parameters must occur
   * @return a possibly adapted method handle
   * @throws NullPointerException if either argument is null
   */
  public static MethodHandle dropArgumentsToMatch(MethodHandle target, int skip, List<Class<?>> newTypes, int pos);

  /**
   * Drop the return value of the target handle (if any).
   * @param target the method handle to adapt
   * @return a possibly adapted method handle
   * @throws NullPointerException if `target` is null
   */
  public static MethodHandle dropReturn(MethodHandle target);

  /**
   * Adapts a target method handle by pre-processing one or more of its arguments, each with its own unary filter function, and then calling the target with each pre-processed argument replaced by the result of its corresponding filter function.
   * @param target the method handle to invoke after arguments are filtered
   * @param pos the position of the first argument to filter
   * @param filters method handles to call initially on filtered arguments
   * @return method handle which incorporates the specified argument filtering logic
   * @throws NullPointerException if the target is null or if the `filters` array is null
   */
  public static MethodHandle filterArguments(MethodHandle target, int pos, MethodHandle... filters);

  /**
   * Adapts a target method handle by pre-processing a sub-sequence of its arguments with a filter (another method handle).
   * @param target the method handle to invoke after filtering the subsequence of arguments
   * @param pos the position of the first adapter argument to pass to the filter, and/or the target argument which receives the result of the filter
   * @param filter method handle to call on the subsequence of arguments
   * @return method handle which incorporates the specified argument subsequence filtering logic
   * @throws NullPointerException if either argument is null
   */
  public static MethodHandle collectArguments(MethodHandle target, int pos, MethodHandle filter);

  /**
   * Adapts a target method handle by post-processing its return value (if any) with a filter (another method handle).
   * @param target the method handle to invoke before filtering the return value
   * @param filter method handle to call on the return value
   * @return method handle which incorporates the specified return value filtering logic
   * @throws NullPointerException if either argument is null
   * @throws IllegalArgumentException if the argument list of `filter` does not match the return type of target as described above
   */
  public static MethodHandle filterReturnValue(MethodHandle target, MethodHandle filter);

  /**
   * Adapts a target method handle by pre-processing some of its arguments, and then calling the target with the result of the pre-processing, inserted into the original sequence of arguments.
   * @param target the method handle to invoke after arguments are combined
   * @param combiner method handle to call initially on the incoming arguments
   * @return method handle which incorporates the specified argument folding logic
   * @throws NullPointerException if either argument is null
   */
  public static MethodHandle foldArguments(MethodHandle target, MethodHandle combiner);

  /**
   * Adapts a target method handle by pre-processing some of its arguments, starting at a given position, and then calling the target with the result of the pre-processing, inserted into the original sequence of arguments just before the folded arguments.
   * @param target the method handle to invoke after arguments are combined
   * @param pos the position at which to start folding and at which to insert the folding result; if this is `0`, the effect is the same as for `#foldArguments(MethodHandle, MethodHandle)`.
   * @param combiner method handle to call initially on the incoming arguments
   * @return method handle which incorporates the specified argument folding logic
   * @throws NullPointerException if either argument is null
   */
  public static MethodHandle foldArguments(MethodHandle target, int pos, MethodHandle combiner);

  /**
   * Makes a method handle which adapts a target method handle, by guarding it with a test, a boolean-valued method handle.
   * @param test method handle used for test, must return boolean
   * @param target method handle to call if test passes
   * @param fallback method handle to call if test fails
   * @return method handle which incorporates the specified if/then/else logic
   * @throws NullPointerException if any argument is null
   * @throws IllegalArgumentException if `test` does not return boolean, or if all three method types do not match (with the return type of `test` changed to match that of the target).
   */
  public static MethodHandle guardWithTest(MethodHandle test, MethodHandle target, MethodHandle fallback);

  /**
   * Makes a method handle which adapts a target method handle, by running it inside an exception handler.
   * @param target method handle to call
   * @param exType the type of exception which the handler will catch
   * @param handler method handle to call if a matching exception is thrown
   * @return method handle which incorporates the specified try/catch logic
   * @throws NullPointerException if any argument is null
   * @throws IllegalArgumentException if `handler` does not accept the given exception type, or if the method handle types do not match in their return types and their corresponding parameters
   */
  public static MethodHandle catchException(MethodHandle target, Class<? extends Throwable> exType, MethodHandle handler);

  /**
   * Produces a method handle which will throw exceptions of the given `exType`.
   * @param returnType the return type of the desired method handle
   * @param exType the parameter type of the desired method handle
   * @return method handle which can throw the given exceptions
   * @throws NullPointerException if either argument is null
   */
  public static MethodHandle throwException(Class<?> returnType, Class<? extends Throwable> exType);

  /**
   * Constructs a method handle representing a loop with several loop variables that are updated and checked upon each iteration.
   * @param clauses an array of arrays (4-tuples) of `MethodHandle`s adhering to the rules described above.
   * @return a method handle embodying the looping behavior as defined by the arguments.
   * @throws IllegalArgumentException in case any of the constraints described above is violated.
   */
  public static MethodHandle loop(MethodHandle[]... clauses);

  /**
   * Constructs a `while` loop from an initializer, a body, and a predicate.
   * @param init optional initializer, providing the initial value of the loop variable. May be `null`, implying a default initial value. See above for other constraints.
   * @param pred condition for the loop, which may not be `null`. Its result type must be `boolean`. See above for other constraints.
   * @param body body of the loop, which may not be `null`. It controls the loop parameters and result type. See above for other constraints.
   * @return a method handle implementing the `while` loop as described by the arguments.
   * @throws IllegalArgumentException if the rules for the arguments are violated.
   * @throws NullPointerException if `pred` or `body` are `null`.
   */
  public static MethodHandle whileLoop(MethodHandle init, MethodHandle pred, MethodHandle body);

  /**
   * Constructs a `do-while` loop from an initializer, a body, and a predicate.
   * @param init optional initializer, providing the initial value of the loop variable. May be `null`, implying a default initial value. See above for other constraints.
   * @param body body of the loop, which may not be `null`. It controls the loop parameters and result type. See above for other constraints.
   * @param pred condition for the loop, which may not be `null`. Its result type must be `boolean`. See above for other constraints.
   * @return a method handle implementing the `while` loop as described by the arguments.
   * @throws IllegalArgumentException if the rules for the arguments are violated.
   * @throws NullPointerException if `pred` or `body` are `null`.
   */
  public static MethodHandle doWhileLoop(MethodHandle init, MethodHandle body, MethodHandle pred);

  /**
   * Constructs a loop that runs a given number of iterations.
   * @param iterations a non-`null` handle to return the number of iterations this loop should run. The handle's result type must be `int`. See above for other constraints.
   * @param init optional initializer, providing the initial value of the loop variable. May be `null`, implying a default initial value. See above for other constraints.
   * @return a method handle representing the loop.
   * @throws NullPointerException if either of the `iterations` or `body` handles is `null`.
   * @throws IllegalArgumentException if any argument violates the rules formulated above.
   */
  public static MethodHandle countedLoop(MethodHandle iterations, MethodHandle init, MethodHandle body);

  /**
   * Constructs a loop that counts over a range of numbers.
   * @param start a non-`null` handle to return the start value of the loop counter, which must be `int`. See above for other constraints.
   * @param end a non-`null` handle to return the end value of the loop counter (the loop will run to `end-1`). The result type must be `int`. See above for other constraints.
   * @param init optional initializer, providing the initial value of the loop variable. May be `null`, implying a default initial value. See above for other constraints.
   * @return a method handle representing the loop.
   * @throws NullPointerException if any of the `start`, `end`, or `body` handles is `null`.
   * @throws IllegalArgumentException if any argument violates the rules formulated above.
   */
  public static MethodHandle countedLoop(MethodHandle start, MethodHandle end, MethodHandle init, MethodHandle body);

  /**
   * Constructs a loop that ranges over the values produced by an `Iterator<T>`.
   * @param iterator an optional handle to return the iterator to start the loop. If non-`null`, the handle must return `java.util.Iterator` or a subtype. See above for other constraints.
   * @param init optional initializer, providing the initial value of the loop variable. May be `null`, implying a default initial value. See above for other constraints.
   * @return a method handle embodying the iteration loop functionality.
   * @throws NullPointerException if the `body` handle is `null`.
   * @throws IllegalArgumentException if any argument violates the above requirements.
   */
  public static MethodHandle iteratedLoop(MethodHandle iterator, MethodHandle init, MethodHandle body);

  /**
   * Makes a method handle that adapts a `target` method handle by wrapping it in a `try-finally` block.
   * @param target the handle whose execution is to be wrapped in a `try` block.
   * @param cleanup the handle that is invoked in the finally block.
   * @return a method handle embodying the `try-finally` block composed of the two arguments.
   * @throws NullPointerException if any argument is null
   * @throws IllegalArgumentException if `cleanup` does not accept the required leading arguments, or if the method handle types do not match in their return types and their corresponding trailing parameters
   */
  public static MethodHandle tryFinally(MethodHandle target, MethodHandle cleanup);

  /**
   * Creates a table switch method handle, which can be used to switch over a set of target method handles, based on a given target index, called selector.
   * @param fallback the fallback method handle that is called when the selector is not within the range `[0, N)`.
   * @param targets array of target method handles.
   * @return the table switch method handle.
   * @throws NullPointerException if `fallback`, the `targets` array, or any any of the elements of the `targets` array are `null`.
   * @throws IllegalArgumentException if the `targets` array is empty, if the leading parameter of the fallback handle or any of the target handles is not `int`, or if the types of the fallback handle and all of target handles are not the same.
   */
  public static MethodHandle tableSwitch(MethodHandle fallback, MethodHandle... targets);

  /**
   * Adapts a target var handle by pre-processing incoming and outgoing values using a pair of filter functions.
   * @param target the target var handle
   * @param filterToTarget a filter to convert some type `S` into the type of `target`
   * @param filterFromTarget a filter to convert the type of `target` to some type `S`
   * @return an adapter var handle which accepts a new type, performing the provided boxing/unboxing conversions.
   * @throws NullPointerException if any of the arguments is `null`.
   */
  public static VarHandle filterValue(VarHandle target, MethodHandle filterToTarget, MethodHandle filterFromTarget);

  /**
   * Adapts a target var handle by pre-processing incoming coordinate values using unary filter functions.
   * @param target the target var handle
   * @param pos the position of the first coordinate to be transformed
   * @param filters the unary functions which are used to transform coordinates starting at position `pos`
   * @return an adapter var handle which accepts new coordinate types, applying the provided transformation to the new coordinate values.
   * @throws NullPointerException if any of the arguments is `null` or `filters` contains `null`.
   */
  public static VarHandle filterCoordinates(VarHandle target, int pos, MethodHandle... filters);

  /**
   * Provides a target var handle with one or more bound coordinates in advance of the var handle's invocation.
   * @param target the var handle to invoke after the bound coordinates are inserted
   * @param pos the position of the first coordinate to be inserted
   * @param values the series of bound coordinates to insert
   * @return an adapter var handle which inserts additional coordinates, before calling the target var handle
   * @throws IllegalArgumentException if `pos` is not between 0 and the target var handle coordinate arity, inclusive, or if more values are provided than the actual number of coordinate types available starting at `pos`.
   * @throws ClassCastException if the bound coordinates in `values` are not well-formed, that is, they have types other than `T1, T2 ... Tn `, where `T1, T2 ... Tn` are the coordinate types starting at position `pos` of the target var handle.
   * @throws NullPointerException if any of the arguments is `null` or `values` contains `null`.
   */
  public static VarHandle insertCoordinates(VarHandle target, int pos, Object... values);

  /**
   * Provides a var handle which adapts the coordinate values of the target var handle, by re-arranging them so that the new coordinates match the provided ones.
   * @param target the var handle to invoke after the coordinates have been reordered
   * @param newCoordinates the new coordinate types
   * @param reorder an index array which controls the reordering
   * @return an adapter var handle which re-arranges the incoming coordinate values, before calling the target var handle
   * @throws NullPointerException if any of the arguments is `null` or `newCoordinates` contains `null`.
   */
  public static VarHandle permuteCoordinates(VarHandle target, List<Class<?>> newCoordinates, int... reorder);

  /**
   * Adapts a target var handle by pre-processing a sub-sequence of its coordinate values with a filter (a method handle).
   * @param target the var handle to invoke after the coordinates have been filtered
   * @param pos the position in the coordinate list of the target var handle where the filter is to be inserted
   * @param filter the filter method handle
   * @return an adapter var handle which filters the incoming coordinate values, before calling the target var handle
   * @throws NullPointerException if any of the arguments is `null`.
   */
  public static VarHandle collectCoordinates(VarHandle target, int pos, MethodHandle filter);

  /**
   * Returns a var handle which will discard some dummy coordinates before delegating to the target var handle.
   * @param target the var handle to invoke after the dummy coordinates are dropped
   * @param pos position of the first coordinate to drop (zero for the leftmost)
   * @param valueTypes the type(s) of the coordinate(s) to drop
   * @return an adapter var handle which drops some dummy coordinates, before calling the target var handle
   * @throws IllegalArgumentException if `pos` is not between 0 and the target var handle coordinate arity, inclusive.
   * @throws NullPointerException if any of the arguments is `null` or `valueTypes` contains `null`.
   */
  public static VarHandle dropCoordinates(VarHandle target, int pos, Class<?>... valueTypes);
}
