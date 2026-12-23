import java.lang.constant.DynamicCallSiteDesc;

/**
 * A nominal descriptor for an `invokedynamic` call site.
 */
public class DynamicCallSiteDesc {

  /**
   * Creates a nominal descriptor for an `invokedynamic` call site.
   * @param bootstrapMethod a `DirectMethodHandleDesc` describing the bootstrap method for the `invokedynamic`
   * @param invocationName The unqualified name that would appear in the `NameAndType` operand of the `invokedynamic`
   * @param invocationType a `MethodTypeDesc` describing the invocation type that would appear in the `NameAndType` operand of the `invokedynamic`
   * @param bootstrapArgs `ConstantDesc`s describing the static arguments to the bootstrap, that would appear in the `BootstrapMethods` attribute
   * @return the nominal descriptor
   * @throws NullPointerException if any parameter or its contents are `null`
   * @throws IllegalArgumentException if the invocation name has the incorrect format
   */
  public static DynamicCallSiteDesc of(DirectMethodHandleDesc bootstrapMethod, String invocationName, MethodTypeDesc invocationType, ConstantDesc... bootstrapArgs);

  /**
   * Creates a nominal descriptor for an `invokedynamic` call site whose bootstrap method has no static arguments.
   * @param bootstrapMethod The bootstrap method for the `invokedynamic`
   * @param invocationName The invocationName that would appear in the `NameAndType` operand of the `invokedynamic`
   * @param invocationType The invocation invocationType that would appear in the `NameAndType` operand of the `invokedynamic`
   * @return the nominal descriptor
   * @throws NullPointerException if any parameter is null
   * @throws IllegalArgumentException if the invocation name has the incorrect format
   */
  public static DynamicCallSiteDesc of(DirectMethodHandleDesc bootstrapMethod, String invocationName, MethodTypeDesc invocationType);

  /**
   * Creates a nominal descriptor for an `invokedynamic` call site whose bootstrap method has no static arguments and for which the name parameter is `ConstantDescs#DEFAULT_NAME`.
   * @param bootstrapMethod a `DirectMethodHandleDesc` describing the bootstrap method for the `invokedynamic`
   * @param invocationType a `MethodTypeDesc` describing the invocation type that would appear in the `NameAndType` operand of the `invokedynamic`
   * @return the nominal descriptor
   * @throws NullPointerException if any parameter is null
   */
  public static DynamicCallSiteDesc of(DirectMethodHandleDesc bootstrapMethod, MethodTypeDesc invocationType);

  /**
   * Returns a nominal descriptor for an `invokedynamic` call site whose bootstrap method, name, and invocation type are the same as this one, but with the specified bootstrap arguments.
   * @param bootstrapArgs `ConstantDesc`s describing the static arguments to the bootstrap, that would appear in the `BootstrapMethods` attribute
   * @return the nominal descriptor
   * @throws NullPointerException if the argument or its contents are `null`
   */
  public DynamicCallSiteDesc withArgs(ConstantDesc... bootstrapArgs);

  /**
   * Returns a nominal descriptor for an `invokedynamic` call site whose bootstrap and bootstrap arguments are the same as this one, but with the specified invocationName and invocation invocationType
   * @param invocationName The unqualified name that would appear in the `NameAndType` operand of the `invokedynamic`
   * @param invocationType a `MethodTypeDesc` describing the invocation type that would appear in the `NameAndType` operand of the `invokedynamic`
   * @return the nominal descriptor
   * @throws NullPointerException if any parameter is null
   * @throws IllegalArgumentException if the invocation name has the incorrect format
   */
  public DynamicCallSiteDesc withNameAndType(String invocationName, MethodTypeDesc invocationType);

  /**
   * Returns the invocation name that would appear in the `NameAndType` operand of the `invokedynamic`.
   * @return the invocation name
   */
  public String invocationName();

  /**
   * Returns a `MethodTypeDesc` describing the invocation type that would appear in the `NameAndType` operand of the `invokedynamic`.
   * @return the invocation type
   */
  public MethodTypeDesc invocationType();

  /**
   * Returns a `MethodHandleDesc` describing the bootstrap method for the `invokedynamic`.
   * @return the bootstrap method for the `invokedynamic`
   */
  public MethodHandleDesc bootstrapMethod();

  /**
   * Returns `ConstantDesc`s describing the bootstrap arguments for the `invokedynamic`.
   * @return the bootstrap arguments for the `invokedynamic`
   */
  public ConstantDesc[] bootstrapArgs();

  /**
   * Reflectively invokes the bootstrap method with the specified arguments, and return the resulting `CallSite`
   * @param lookup The `MethodHandles.Lookup` used to resolve class names
   * @return the `CallSite`
   * @throws Throwable if any exception is thrown by the bootstrap method
   */
  public CallSite resolveCallSiteDesc(MethodHandles.Lookup lookup);

  /**
   * Compares the specified object with this descriptor for equality.
   * @param o the `DynamicCallSiteDesc` to compare to this `DynamicCallSiteDesc`
   * @return `true` if the specified `DynamicCallSiteDesc` is equal to this `DynamicCallSiteDesc`.
   */
  public boolean equals(Object o);

  /**
   * Return a hash for this `DynamicCallSiteDesc`. Equal instances must have the same hash, but a matching hash alone does not establish equality.
   */
  public int hashCode();

  /**
   * Returns a compact textual description of this call site description, including the bootstrap method, the invocation name and type, and the static bootstrap arguments.
   * @return A compact textual description of this call site descriptor
   */
  public String toString();
}
