using System.Reflection.Emit;

/// <summary>Provides methods for building signatures.</summary>
public class SignatureHelper {

  /// <summary>Adds an argument to the signature.</summary>
  /// <param name="clsArgument">The type of the argument.</param>
  /// <exception cref="T:System.ArgumentException">The signature has already been finished.</exception>
  /// <exception cref="T:System.ArgumentNullException">`clsArgument` is `null`.</exception>
  public void AddArgument(Type clsArgument);

  /// <summary>Adds an argument of the specified type to the signature, specifying whether the argument is pinned.</summary>
  /// <param name="argument">The argument type.</param>
  /// <param name="pinned">`true` if the argument is pinned; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`argument` is `null`.</exception>
  public void AddArgument(Type argument, bool pinned);

  /// <summary>Adds an argument to the signature, with the specified custom modifiers.</summary>
  /// <param name="argument">The argument type.</param>
  /// <param name="requiredCustomModifiers">An array of types representing the required custom modifiers for the argument, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If the argument has no required custom modifiers, specify `null`.</param>
  /// <param name="optionalCustomModifiers">An array of types representing the optional custom modifiers for the argument, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If the argument has no optional custom modifiers, specify `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`argument` is `null`. -or- An element of `requiredCustomModifiers` or `optionalCustomModifiers` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The signature has already been finished. -or- One of the specified custom modifiers is an array type. -or- One of the specified custom modifiers is an open generic type. That is, the `System.Type.ContainsGenericParameters` property is `true` for the custom modifier.</exception>
  public void AddArgument(Type argument, Type[] requiredCustomModifiers, Type[] optionalCustomModifiers);

  /// <summary>Adds a set of arguments to the signature, with the specified custom modifiers.</summary>
  /// <param name="arguments">The types of the arguments to be added.</param>
  /// <param name="requiredCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding argument, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If a particular argument has no required custom modifiers, specify `null` instead of an array of types. If none of the arguments have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="optionalCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding argument, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If a particular argument has no optional custom modifiers, specify `null` instead of an array of types. If none of the arguments have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <exception cref="T:System.ArgumentNullException">An element of `arguments` is `null`. -or- One of the specified custom modifiers is `null`. (However, `null` can be specified for the array of custom modifiers for any argument.)</exception>
  /// <exception cref="T:System.ArgumentException">The signature has already been finished. -or- One of the specified custom modifiers is an array type. -or- One of the specified custom modifiers is an open generic type. That is, the `System.Type.ContainsGenericParameters` property is `true` for the custom modifier. -or- The size of `requiredCustomModifiers` or `optionalCustomModifiers` does not equal the size of `arguments`.</exception>
  public void AddArguments(Type[] arguments, Type[][] requiredCustomModifiers, Type[][] optionalCustomModifiers);

  /// <summary>Marks the end of a vararg fixed part. This is only used if the caller is creating a vararg signature call site.</summary>
  public void AddSentinel();

  /// <summary>Checks if this instance is equal to the given object.</summary>
  /// <param name="obj">The object with which this instance should be compared.</param>
  /// <returns>`true` if the given object is a `SignatureHelper` and represents the same signature; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a signature helper for a field.</summary>
  /// <param name="mod">The dynamic module that contains the field for which the `SignatureHelper` is requested.</param>
  /// <returns>The `SignatureHelper` object for a field.</returns>
  public static SignatureHelper GetFieldSigHelper(Module mod);

  /// <summary>Creates and returns a hash code for this instance.</summary>
  /// <returns>The hash code based on the name.</returns>
  public int GetHashCode();

  /// <summary>Returns a signature helper for a local variable.</summary>
  /// <returns>A `System.Reflection.Emit.SignatureHelper` for a local variable.</returns>
  public static SignatureHelper GetLocalVarSigHelper();

  /// <summary>Returns a signature helper for a local variable.</summary>
  /// <param name="mod">The dynamic module that contains the local variable for which the `SignatureHelper` is requested.</param>
  /// <returns>The `SignatureHelper` object for a local variable.</returns>
  public static SignatureHelper GetLocalVarSigHelper(Module mod);

  /// <summary>Returns a signature helper for a method given the method's calling convention and return type.</summary>
  /// <param name="callingConvention">The calling convention of the method.</param>
  /// <param name="returnType">The return type of the method, or `null` for a void return type (`Sub` procedure in Visual Basic).</param>
  /// <returns>The `SignatureHelper` object for a method.</returns>
  public static SignatureHelper GetMethodSigHelper(CallingConventions callingConvention, Type returnType);

  /// <summary>Returns a signature helper for a method given the method's module, calling convention, and return type.</summary>
  /// <param name="mod">The `System.Reflection.Emit.ModuleBuilder` that contains the method for which the `SignatureHelper` is requested.</param>
  /// <param name="callingConvention">The calling convention of the method.</param>
  /// <param name="returnType">The return type of the method, or `null` for a void return type (`Sub` procedure in Visual Basic).</param>
  /// <exception cref="T:System.ArgumentNullException">`mod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mod` is not a `System.Reflection.Emit.ModuleBuilder`.</exception>
  /// <returns>The `SignatureHelper` object for a method.</returns>
  public static SignatureHelper GetMethodSigHelper(Module mod, CallingConventions callingConvention, Type returnType);

  /// <summary>Returns a signature helper for a method with a standard calling convention, given the method's module, return type, and argument types.</summary>
  /// <param name="mod">The `System.Reflection.Emit.ModuleBuilder` that contains the method for which the `SignatureHelper` is requested.</param>
  /// <param name="returnType">The return type of the method, or `null` for a void return type (`Sub` procedure in Visual Basic).</param>
  /// <param name="parameterTypes">The types of the arguments of the method, or `null` if the method has no arguments.</param>
  /// <exception cref="T:System.ArgumentNullException">`mod` is `null`. -or- An element of `parameterTypes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mod` is not a `System.Reflection.Emit.ModuleBuilder`.</exception>
  /// <returns>The `SignatureHelper` object for a method.</returns>
  public static SignatureHelper GetMethodSigHelper(Module mod, Type returnType, Type[] parameterTypes);

  /// <summary>Returns a signature helper for a property, given the dynamic module that contains the property, the calling convention, the property type, the property arguments, and custom modifiers for the return type and arguments.</summary>
  /// <param name="mod">The `System.Reflection.Emit.ModuleBuilder` that contains the property for which the `System.Reflection.Emit.SignatureHelper` is requested.</param>
  /// <param name="callingConvention">The calling convention of the property accessors.</param>
  /// <param name="returnType">The property type.</param>
  /// <param name="requiredReturnTypeCustomModifiers">An array of types representing the required custom modifiers for the return type, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If the return type has no required custom modifiers, specify `null`.</param>
  /// <param name="optionalReturnTypeCustomModifiers">An array of types representing the optional custom modifiers for the return type, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If the return type has no optional custom modifiers, specify `null`.</param>
  /// <param name="parameterTypes">The types of the property's arguments, or `null` if the property has no arguments.</param>
  /// <param name="requiredParameterTypeCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding argument of the property. If a particular argument has no required custom modifiers, specify `null` instead of an array of types. If the property has no arguments, or if none of the arguments have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="optionalParameterTypeCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding argument of the property. If a particular argument has no optional custom modifiers, specify `null` instead of an array of types. If the property has no arguments, or if none of the arguments have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <exception cref="T:System.ArgumentNullException">`mod` is `null`. -or- An element of `parameterTypes` is `null`. -or- One of the specified custom modifiers is `null`. (However, `null` can be specified for the array of custom modifiers for any argument.)</exception>
  /// <exception cref="T:System.ArgumentException">The signature has already been finished. -or- `mod` is not a `System.Reflection.Emit.ModuleBuilder`. -or- One of the specified custom modifiers is an array type. -or- One of the specified custom modifiers is an open generic type. That is, the `System.Type.ContainsGenericParameters` property is `true` for the custom modifier. -or- The size of `requiredParameterTypeCustomModifiers` or `optionalParameterTypeCustomModifiers` does not equal the size of `parameterTypes`.</exception>
  /// <returns>A `System.Reflection.Emit.SignatureHelper` object for a property.</returns>
  public static SignatureHelper GetPropertySigHelper(Module mod, CallingConventions callingConvention, Type returnType, Type[] requiredReturnTypeCustomModifiers, Type[] optionalReturnTypeCustomModifiers, Type[] parameterTypes, Type[][] requiredParameterTypeCustomModifiers, Type[][] optionalParameterTypeCustomModifiers);

  /// <summary>Returns a signature helper for a property, given the dynamic module that contains the property, the property type, and the property arguments.</summary>
  /// <param name="mod">The `System.Reflection.Emit.ModuleBuilder` that contains the property for which the `System.Reflection.Emit.SignatureHelper` is requested.</param>
  /// <param name="returnType">The property type.</param>
  /// <param name="parameterTypes">The argument types, or `null` if the property has no arguments.</param>
  /// <exception cref="T:System.ArgumentNullException">`mod` is `null`. -or- An element of `parameterTypes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mod` is not a `System.Reflection.Emit.ModuleBuilder`.</exception>
  /// <returns>A `System.Reflection.Emit.SignatureHelper` object for a property.</returns>
  public static SignatureHelper GetPropertySigHelper(Module mod, Type returnType, Type[] parameterTypes);

  /// <summary>Returns a signature helper for a property, given the dynamic module that contains the property, the property type, the property arguments, and custom modifiers for the return type and arguments.</summary>
  /// <param name="mod">The `System.Reflection.Emit.ModuleBuilder` that contains the property for which the `System.Reflection.Emit.SignatureHelper` is requested.</param>
  /// <param name="returnType">The property type.</param>
  /// <param name="requiredReturnTypeCustomModifiers">An array of types representing the required custom modifiers for the return type, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If the return type has no required custom modifiers, specify `null`.</param>
  /// <param name="optionalReturnTypeCustomModifiers">An array of types representing the optional custom modifiers for the return type, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If the return type has no optional custom modifiers, specify `null`.</param>
  /// <param name="parameterTypes">The types of the property's arguments, or `null` if the property has no arguments.</param>
  /// <param name="requiredParameterTypeCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding argument of the property. If a particular argument has no required custom modifiers, specify `null` instead of an array of types. If the property has no arguments, or if none of the arguments have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="optionalParameterTypeCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding argument of the property. If a particular argument has no optional custom modifiers, specify `null` instead of an array of types. If the property has no arguments, or if none of the arguments have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <exception cref="T:System.ArgumentNullException">`mod` is `null`. -or- An element of `parameterTypes` is `null`. -or- One of the specified custom modifiers is `null`. (However, `null` can be specified for the array of custom modifiers for any argument.)</exception>
  /// <exception cref="T:System.ArgumentException">The signature has already been finished. -or- `mod` is not a `System.Reflection.Emit.ModuleBuilder`. -or- One of the specified custom modifiers is an array type. -or- One of the specified custom modifiers is an open generic type. That is, the `System.Type.ContainsGenericParameters` property is `true` for the custom modifier. -or- The size of `requiredParameterTypeCustomModifiers` or `optionalParameterTypeCustomModifiers` does not equal the size of `parameterTypes`.</exception>
  /// <returns>A `System.Reflection.Emit.SignatureHelper` object for a property.</returns>
  public static SignatureHelper GetPropertySigHelper(Module mod, Type returnType, Type[] requiredReturnTypeCustomModifiers, Type[] optionalReturnTypeCustomModifiers, Type[] parameterTypes, Type[][] requiredParameterTypeCustomModifiers, Type[][] optionalParameterTypeCustomModifiers);

  /// <summary>Adds the end token to the signature and marks the signature as finished, so no further tokens can be added.</summary>
  /// <returns>A byte array made up of the full signature.</returns>
  public byte[] GetSignature();

  /// <summary>Returns a string representing the signature arguments.</summary>
  /// <returns>A string representing the arguments of this signature.</returns>
  public string ToString();
}
