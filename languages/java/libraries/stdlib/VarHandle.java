import java.lang.invoke.VarHandle;

/**
 * A VarHandle is a dynamically strongly typed reference to a variable, or to a parametrically-defined family of variables, including static fields, non-static fields, array elements, or components of an off-heap data structure.
 */
public class VarHandle extends Constable {

  /**
   * Returns `true` if this VarHandle has invoke-exact behavior.
   * @return `true` if this VarHandle has invoke-exact behavior.
   */
  public boolean hasInvokeExactBehavior();

  /**
   * Returns the value of a variable, with memory semantics of reading as if the variable was declared non-`volatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the value of the variable , statically represented using `Object`.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object get(Object... args);

  /**
   * Sets the value of a variable to the `newValue`, with memory semantics of setting as if the variable was declared non-`volatile` and non-`final`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T newValue)` , statically represented using varargs.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public void set(Object... args);

  /**
   * Returns the value of a variable, with memory semantics of reading as if the variable was declared `volatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getVolatile(Object... args);

  /**
   * Sets the value of a variable to the `newValue`, with memory semantics of setting as if the variable was declared `volatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T newValue)` , statically represented using varargs.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public void setVolatile(Object... args);

  /**
   * Returns the value of a variable, accessed in program order, but with no assurance of memory ordering effects with respect to other threads.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getOpaque(Object... args);

  /**
   * Sets the value of a variable to the `newValue`, in program order, but with no assurance of memory ordering effects with respect to other threads.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T newValue)` , statically represented using varargs.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public void setOpaque(Object... args);

  /**
   * Returns the value of a variable, and ensures that subsequent loads and stores are not reordered before this access.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAcquire(Object... args);

  /**
   * Sets the value of a variable to the `newValue`, and ensures that prior loads and stores are not reordered after this access.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T newValue)` , statically represented using varargs.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public void setRelease(Object... args);

  /**
   * Atomically sets the value of a variable to the `newValue` with the memory semantics of `#setVolatile` if the variable's current value, referred to as the witness value, `==` the `expectedValue`, as accessed with the memory semantics of `#getVolatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T expectedValue, T newValue)` , statically represented using varargs.
   * @return `true` if successful, otherwise `false` if the witness value was not the same as the `expectedValue`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public boolean compareAndSet(Object... args);

  /**
   * Atomically sets the value of a variable to the `newValue` with the memory semantics of `#setVolatile` if the variable's current value, referred to as the witness value, `==` the `expectedValue`, as accessed with the memory semantics of `#getVolatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T expectedValue, T newValue)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the witness value, which will be the same as the `expectedValue` if successful , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type is not compatible with the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type is compatible with the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object compareAndExchange(Object... args);

  /**
   * Atomically sets the value of a variable to the `newValue` with the memory semantics of `#set` if the variable's current value, referred to as the witness value, `==` the `expectedValue`, as accessed with the memory semantics of `#getAcquire`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T expectedValue, T newValue)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the witness value, which will be the same as the `expectedValue` if successful , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object compareAndExchangeAcquire(Object... args);

  /**
   * Atomically sets the value of a variable to the `newValue` with the memory semantics of `#setRelease` if the variable's current value, referred to as the witness value, `==` the `expectedValue`, as accessed with the memory semantics of `#get`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T expectedValue, T newValue)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the witness value, which will be the same as the `expectedValue` if successful , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object compareAndExchangeRelease(Object... args);

  /**
   * Possibly atomically sets the value of a variable to the `newValue` with the semantics of `#set` if the variable's current value, referred to as the witness value, `==` the `expectedValue`, as accessed with the memory semantics of `#get`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T expectedValue, T newValue)` , statically represented using varargs.
   * @return `true` if successful, otherwise `false` if the witness value was not the same as the `expectedValue` or if this operation spuriously failed.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public boolean weakCompareAndSetPlain(Object... args);

  /**
   * Possibly atomically sets the value of a variable to the `newValue` with the memory semantics of `#setVolatile` if the variable's current value, referred to as the witness value, `==` the `expectedValue`, as accessed with the memory semantics of `#getVolatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T expectedValue, T newValue)` , statically represented using varargs.
   * @return `true` if successful, otherwise `false` if the witness value was not the same as the `expectedValue` or if this operation spuriously failed.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public boolean weakCompareAndSet(Object... args);

  /**
   * Possibly atomically sets the value of a variable to the `newValue` with the semantics of `#set` if the variable's current value, referred to as the witness value, `==` the `expectedValue`, as accessed with the memory semantics of `#getAcquire`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T expectedValue, T newValue)` , statically represented using varargs.
   * @return `true` if successful, otherwise `false` if the witness value was not the same as the `expectedValue` or if this operation spuriously failed.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public boolean weakCompareAndSetAcquire(Object... args);

  /**
   * Possibly atomically sets the value of a variable to the `newValue` with the semantics of `#setRelease` if the variable's current value, referred to as the witness value, `==` the `expectedValue`, as accessed with the memory semantics of `#get`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T expectedValue, T newValue)` , statically represented using varargs.
   * @return `true` if successful, otherwise `false` if the witness value was not the same as the `expectedValue` or if this operation spuriously failed.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public boolean weakCompareAndSetRelease(Object... args);

  /**
   * Atomically sets the value of a variable to the `newValue` with the memory semantics of `#setVolatile` and returns the variable's previous value, as accessed with the memory semantics of `#getVolatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T newValue)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndSet(Object... args);

  /**
   * Atomically sets the value of a variable to the `newValue` with the memory semantics of `#set` and returns the variable's previous value, as accessed with the memory semantics of `#getAcquire`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T newValue)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndSetAcquire(Object... args);

  /**
   * Atomically sets the value of a variable to the `newValue` with the memory semantics of `#setRelease` and returns the variable's previous value, as accessed with the memory semantics of `#get`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T newValue)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndSetRelease(Object... args);

  /**
   * Atomically adds the `value` to the current value of a variable with the memory semantics of `#setVolatile`, and returns the variable's previous value, as accessed with the memory semantics of `#getVolatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T value)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndAdd(Object... args);

  /**
   * Atomically adds the `value` to the current value of a variable with the memory semantics of `#set`, and returns the variable's previous value, as accessed with the memory semantics of `#getAcquire`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T value)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndAddAcquire(Object... args);

  /**
   * Atomically adds the `value` to the current value of a variable with the memory semantics of `#setRelease`, and returns the variable's previous value, as accessed with the memory semantics of `#get`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T value)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndAddRelease(Object... args);

  /**
   * Atomically sets the value of a variable to the result of bitwise OR between the variable's current value and the `mask` with the memory semantics of `#setVolatile` and returns the variable's previous value, as accessed with the memory semantics of `#getVolatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T mask)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndBitwiseOr(Object... args);

  /**
   * Atomically sets the value of a variable to the result of bitwise OR between the variable's current value and the `mask` with the memory semantics of `#set` and returns the variable's previous value, as accessed with the memory semantics of `#getAcquire`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T mask)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndBitwiseOrAcquire(Object... args);

  /**
   * Atomically sets the value of a variable to the result of bitwise OR between the variable's current value and the `mask` with the memory semantics of `#setRelease` and returns the variable's previous value, as accessed with the memory semantics of `#get`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T mask)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndBitwiseOrRelease(Object... args);

  /**
   * Atomically sets the value of a variable to the result of bitwise AND between the variable's current value and the `mask` with the memory semantics of `#setVolatile` and returns the variable's previous value, as accessed with the memory semantics of `#getVolatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T mask)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndBitwiseAnd(Object... args);

  /**
   * Atomically sets the value of a variable to the result of bitwise AND between the variable's current value and the `mask` with the memory semantics of `#set` and returns the variable's previous value, as accessed with the memory semantics of `#getAcquire`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T mask)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndBitwiseAndAcquire(Object... args);

  /**
   * Atomically sets the value of a variable to the result of bitwise AND between the variable's current value and the `mask` with the memory semantics of `#setRelease` and returns the variable's previous value, as accessed with the memory semantics of `#get`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T mask)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndBitwiseAndRelease(Object... args);

  /**
   * Atomically sets the value of a variable to the result of bitwise XOR between the variable's current value and the `mask` with the memory semantics of `#setVolatile` and returns the variable's previous value, as accessed with the memory semantics of `#getVolatile`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T mask)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndBitwiseXor(Object... args);

  /**
   * Atomically sets the value of a variable to the result of bitwise XOR between the variable's current value and the `mask` with the memory semantics of `#set` and returns the variable's previous value, as accessed with the memory semantics of `#getAcquire`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T mask)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndBitwiseXorAcquire(Object... args);

  /**
   * Atomically sets the value of a variable to the result of bitwise XOR between the variable's current value and the `mask` with the memory semantics of `#setRelease` and returns the variable's previous value, as accessed with the memory semantics of `#get`.
   * @param args the signature-polymorphic parameter list of the form `(CT1 ct1, ..., CTn ctn, T mask)` , statically represented using varargs.
   * @return the signature-polymorphic result that is the previous value of the variable , statically represented using `Object`.
   * @throws UnsupportedOperationException if the access mode is unsupported for this VarHandle.
   * @throws WrongMethodTypeException if the access mode type does not match the caller's symbolic type descriptor.
   * @throws ClassCastException if the access mode type matches the caller's symbolic type descriptor, but a reference cast fails.
   */
  public Object getAndBitwiseXorRelease(Object... args);

  /**
   * Returns a VarHandle, with access to the same variable(s) as this VarHandle, but whose invocation behavior of access mode methods is adjusted to invoke-exact behavior.
   * @return a VarHandle with invoke-exact behavior
   */
  public VarHandle withInvokeExactBehavior();

  /**
   * Returns a VarHandle, with access to the same variable(s) as this VarHandle, but whose invocation behavior of access mode methods is adjusted to invoke behavior.
   * @return a VarHandle with invoke behavior
   */
  public VarHandle withInvokeBehavior();

  /**
   * Returns a compact textual description of this `VarHandle`, including the type of variable described, and a description of its coordinates.
   * @return A compact textual description of this `VarHandle`
   */
  public String toString();

  /**
   * Returns the variable type of variables referenced by this VarHandle.
   * @return the variable type of variables referenced by this VarHandle
   */
  public Class<?> varType();

  /**
   * Returns the coordinate types for this VarHandle.
   * @return the coordinate types for this VarHandle. The returned list is unmodifiable
   */
  public List<Class<?>> coordinateTypes();

  /**
   * Obtains the access mode type for this VarHandle and a given access mode.
   * @param accessMode the access mode, corresponding to the signature-polymorphic method of the same name
   * @return the access mode type for the given access mode
   */
  public MethodType accessModeType(AccessMode accessMode);

  /**
   * Returns `true` if the given access mode is supported, otherwise `false`.
   * @param accessMode the access mode, corresponding to the signature-polymorphic method of the same name
   * @return `true` if the given access mode is supported, otherwise `false`.
   */
  public boolean isAccessModeSupported(AccessMode accessMode);

  /**
   * Obtains a method handle bound to this VarHandle and the given access mode.
   * @param accessMode the access mode, corresponding to the signature-polymorphic method of the same name
   * @return a method handle bound to this VarHandle and the given access mode
   */
  public MethodHandle toMethodHandle(AccessMode accessMode);

  /**
   * Return a nominal descriptor for this instance, if one can be constructed, or an empty `Optional` if one cannot be.
   * @return An `Optional` containing the resulting nominal descriptor, or an empty `Optional` if one cannot be constructed.
   */
  public Optional<VarHandleDesc> describeConstable();

  /**
   * Ensures that loads and stores before the fence will not be reordered with loads and stores after the fence.
   */
  public static void fullFence();

  /**
   * Ensures that loads before the fence will not be reordered with loads and stores after the fence.
   */
  public static void acquireFence();

  /**
   * Ensures that loads and stores before the fence will not be reordered with stores after the fence.
   */
  public static void releaseFence();

  /**
   * Ensures that loads before the fence will not be reordered with loads after the fence.
   */
  public static void loadLoadFence();

  /**
   * Ensures that stores before the fence will not be reordered with stores after the fence.
   */
  public static void storeStoreFence();
}
