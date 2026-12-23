import java.lang.invoke.LambdaMetafactory;

/**
 * Methods to facilitate the creation of simple "function objects" that implement one or more interfaces by delegation to a provided `MethodHandle`, possibly after type adaptation and partial evaluation of arguments.
 */
public class LambdaMetafactory {

  /**
   * Flag for `#altMetafactory` indicating the lambda object must be serializable
   */
  public static final int FLAG_SERIALIZABLE;

  /**
   * Flag for `#altMetafactory` indicating the lambda object implements other interfaces besides `Serializable`
   */
  public static final int FLAG_MARKERS;

  /**
   * Flag for alternate metafactories indicating the lambda object requires additional methods that invoke the `implementation`
   */
  public static final int FLAG_BRIDGES;

  /**
   * Facilitates the creation of simple "function objects" that implement one or more interfaces by delegation to a provided `MethodHandle`, after appropriate type adaptation and partial evaluation of arguments.
   * @param caller Represents a lookup context with the accessibility privileges of the caller. Specifically, the lookup context must have `full privilege access`. When used with `invokedynamic`, this is stacked automatically by the VM.
   * @param interfaceMethodName The name of the method to implement. When used with `invokedynamic`, this is provided by the `NameAndType` of the `InvokeDynamic` structure and is stacked automatically by the VM.
   * @param interfaceMethodType Signature and return type of method to be implemented by the function object.
   * @param implementation A direct method handle describing the implementation method which should be called (with suitable adaptation of argument types and return types, and with captured arguments prepended to the invocation arguments) at invocation time.
   * @param dynamicMethodType The signature and return type that should be enforced dynamically at invocation time. In simple use cases this is the same as `interfaceMethodType`.
   * @return a CallSite whose target can be used to perform capture, generating instances of the interface named by `factoryType`
   * @throws NullPointerException If any argument is `null`.
   */
  public static CallSite metafactory(MethodHandles.Lookup caller, String interfaceMethodName, MethodType factoryType, MethodType interfaceMethodType, MethodHandle implementation, MethodType dynamicMethodType);

  /**
   * Facilitates the creation of simple "function objects" that implement one or more interfaces by delegation to a provided `MethodHandle`, after appropriate type adaptation and partial evaluation of arguments.
   * @param caller Represents a lookup context with the accessibility privileges of the caller. Specifically, the lookup context must have `full privilege access`. When used with `invokedynamic`, this is stacked automatically by the VM.
   * @param interfaceMethodName The name of the method to implement. When used with `invokedynamic`, this is provided by the `NameAndType` of the `InvokeDynamic` structure and is stacked automatically by the VM.
   * @param args An array of `Object` containing the required arguments `interfaceMethodType`, `implementation`, `dynamicMethodType`, `flags`, and any optional arguments, as described above
   * @return a CallSite whose target can be used to perform capture, generating instances of the interface named by `factoryType`
   * @throws NullPointerException If any argument, or any component of `args`, is `null`.
   * @throws IllegalArgumentException If the number or types of the components of `args` do not follow the above rules, or if `altInterfaceCount` or `altMethodCount` are negative integers.
   */
  public static CallSite altMetafactory(MethodHandles.Lookup caller, String interfaceMethodName, MethodType factoryType, Object... args);
}
