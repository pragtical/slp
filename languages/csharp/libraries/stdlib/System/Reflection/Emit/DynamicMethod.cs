using System.Reflection.Emit;

/// <summary>Defines and represents a dynamic method that can be compiled, executed, and discarded. Discarded methods are available for garbage collection.</summary>
public class DynamicMethod : MethodInfo {

  /// <summary>Gets the attributes specified when the dynamic method was created.</summary>
  /// <returns>A bitwise combination of the `System.Reflection.MethodAttributes` values representing the attributes for the method.</returns>
  public MethodAttributes Attributes { get; }

  /// <summary>Gets the calling convention specified when the dynamic method was created.</summary>
  /// <returns>One of the `System.Reflection.CallingConventions` values that indicates the calling convention of the method.</returns>
  public CallingConventions CallingConvention { get; }

  /// <summary>Gets the type that declares the method, which is always `null` for dynamic methods.</summary>
  /// <returns>Always `null`.</returns>
  public Type DeclaringType { get; }

  /// <summary>Gets or sets a value indicating whether the local variables in the method are zero-initialized.</summary>
  /// <returns>`true` if the local variables in the method are zero-initialized; otherwise, `false`. The default is `true`.</returns>
  public bool InitLocals { get; set; }

  /// <summary>Gets a value that indicates whether the current dynamic method is security-critical or security-safe-critical, and therefore can perform critical operations.</summary>
  /// <exception cref="T:System.InvalidOperationException">The dynamic method doesn't have a method body.</exception>
  /// <returns>`true` if the current dynamic method is security-critical or security-safe-critical; `false` if it is transparent.</returns>
  public bool IsSecurityCritical { get; }

  /// <summary>Gets a value that indicates whether the current dynamic method is security-safe-critical at the current trust level; that is, whether it can perform critical operations and can be accessed by transparent code.</summary>
  /// <exception cref="T:System.InvalidOperationException">The dynamic method doesn't have a method body.</exception>
  /// <returns>`true` if the dynamic method is security-safe-critical at the current trust level; `false` if it is security-critical or transparent.</returns>
  public bool IsSecuritySafeCritical { get; }

  /// <summary>Gets a value that indicates whether the current dynamic method is transparent at the current trust level, and therefore cannot perform critical operations.</summary>
  /// <exception cref="T:System.InvalidOperationException">The dynamic method doesn't have a method body.</exception>
  /// <returns>`true` if the dynamic method is security-transparent at the current trust level; otherwise, `false`.</returns>
  public bool IsSecurityTransparent { get; }

  /// <summary>Not supported for dynamic methods.</summary>
  /// <exception cref="T:System.InvalidOperationException">Not allowed for dynamic methods.</exception>
  /// <returns>Not supported for dynamic methods.</returns>
  public RuntimeMethodHandle MethodHandle { get; }

  /// <summary>Gets the module with which the dynamic method is logically associated.</summary>
  /// <returns>The `System.Reflection.Module` with which the current dynamic method is associated.</returns>
  public Module Module { get; }

  /// <summary>Gets the name of the dynamic method.</summary>
  /// <returns>The simple name of the method.</returns>
  public string Name { get; }

  /// <summary>Gets the class that was used in reflection to obtain the method.</summary>
  /// <returns>Always `null`.</returns>
  public Type ReflectedType { get; }

  /// <summary>Gets the return parameter of the dynamic method.</summary>
  /// <returns>Always `null`.</returns>
  public ParameterInfo ReturnParameter { get; }

  /// <summary>Gets the type of return value for the dynamic method.</summary>
  /// <returns>A `System.Type` representing the type of the return value of the current method; `System.Void` if the method has no return type.</returns>
  public Type ReturnType { get; }

  /// <summary>Gets the custom attributes of the return type for the dynamic method.</summary>
  /// <returns>An `System.Reflection.ICustomAttributeProvider` representing the custom attributes of the return type for the dynamic method.</returns>
  public ICustomAttributeProvider ReturnTypeCustomAttributes { get; }

  /// <summary>Creates a dynamic method that is global to a module, specifying the method name, attributes, calling convention, return type, parameter types, module, and whether just-in-time (JIT) visibility checks should be skipped for types and members accessed by the Microsoft intermediate language (MSIL) of the dynamic method.</summary>
  /// <param name="name">The name of the dynamic method. This can be a zero-length string, but it cannot be `null`.</param>
  /// <param name="attributes">A bitwise combination of `System.Reflection.MethodAttributes` values that specifies the attributes of the dynamic method. The only combination allowed is `System.Reflection.MethodAttributes.Public` and `System.Reflection.MethodAttributes.Static`.</param>
  /// <param name="callingConvention">The calling convention for the dynamic method. Must be `System.Reflection.CallingConventions.Standard`.</param>
  /// <param name="returnType">A `System.Type` object that specifies the return type of the dynamic method, or `null` if the method has no return type.</param>
  /// <param name="parameterTypes">An array of `System.Type` objects specifying the types of the parameters of the dynamic method, or `null` if the method has no parameters.</param>
  /// <param name="m">A `System.Reflection.Module` representing the module with which the dynamic method is to be logically associated.</param>
  /// <param name="skipVisibility">`true` to skip JIT visibility checks on types and members accessed by the MSIL of the dynamic method; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">An element of `parameterTypes` is `null` or `System.Void`. -or- `m` is a module that provides anonymous hosting for dynamic methods.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `m` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`attributes` is a combination of flags other than `System.Reflection.MethodAttributes.Public` and `System.Reflection.MethodAttributes.Static`. -or- `callingConvention` is not `System.Reflection.CallingConventions.Standard`. -or- `returnType` is a type for which `System.Type.IsByRef` returns `true`.</exception>
  public DynamicMethod(string name, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] parameterTypes, Module m, bool skipVisibility);

  /// <summary>Creates a dynamic method, specifying the method name, attributes, calling convention, return type, parameter types, the type with which the dynamic method is logically associated, and whether just-in-time (JIT) visibility checks should be skipped for types and members accessed by the Microsoft intermediate language (MSIL) of the dynamic method.</summary>
  /// <param name="name">The name of the dynamic method. This can be a zero-length string, but it cannot be `null`.</param>
  /// <param name="attributes">A bitwise combination of `System.Reflection.MethodAttributes` values that specifies the attributes of the dynamic method. The only combination allowed is `System.Reflection.MethodAttributes.Public` and `System.Reflection.MethodAttributes.Static`.</param>
  /// <param name="callingConvention">The calling convention for the dynamic method. Must be `System.Reflection.CallingConventions.Standard`.</param>
  /// <param name="returnType">A `System.Type` object that specifies the return type of the dynamic method, or `null` if the method has no return type.</param>
  /// <param name="parameterTypes">An array of `System.Type` objects specifying the types of the parameters of the dynamic method, or `null` if the method has no parameters.</param>
  /// <param name="owner">A `System.Type` with which the dynamic method is logically associated. The dynamic method has access to all members of the type.</param>
  /// <param name="skipVisibility">`true` to skip JIT visibility checks on types and members accessed by the MSIL of the dynamic method; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">An element of `parameterTypes` is `null` or `System.Void`. -or- `owner` is an interface, an array, an open generic type, or a type parameter of a generic type or method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `owner` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`attributes` is a combination of flags other than `System.Reflection.MethodAttributes.Public` and `System.Reflection.MethodAttributes.Static`. -or- `callingConvention` is not `System.Reflection.CallingConventions.Standard`. -or- `returnType` is a type for which `System.Type.IsByRef` returns `true`.</exception>
  public DynamicMethod(string name, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] parameterTypes, Type owner, bool skipVisibility);

  /// <summary>Initializes an anonymously hosted dynamic method, specifying the method name, return type, and parameter types.</summary>
  /// <param name="name">The name of the dynamic method. This can be a zero-length string, but it cannot be `null`.</param>
  /// <param name="returnType">A `System.Type` object that specifies the return type of the dynamic method, or `null` if the method has no return type.</param>
  /// <param name="parameterTypes">An array of `System.Type` objects specifying the types of the parameters of the dynamic method, or `null` if the method has no parameters.</param>
  /// <exception cref="T:System.ArgumentException">An element of `parameterTypes` is `null` or `System.Void`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET Framework and .NET Core versions older than 2.1: `returnType` is a type for which `System.Type.IsByRef` returns `true`.</exception>
  public DynamicMethod(string name, Type returnType, Type[] parameterTypes);

  /// <summary>Initializes an anonymously hosted dynamic method, specifying the method name, return type, parameter types, and whether just-in-time (JIT) visibility checks should be skipped for types and members accessed by the Microsoft intermediate language (MSIL) of the dynamic method.</summary>
  /// <param name="name">The name of the dynamic method. This can be a zero-length string, but it cannot be `null`.</param>
  /// <param name="returnType">A `System.Type` object that specifies the return type of the dynamic method, or `null` if the method has no return type.</param>
  /// <param name="parameterTypes">An array of `System.Type` objects specifying the types of the parameters of the dynamic method, or `null` if the method has no parameters.</param>
  /// <param name="restrictedSkipVisibility">`true` to skip JIT visibility checks on types and members accessed by the MSIL of the dynamic method, with this restriction: the trust level of the assemblies that contain those types and members must be equal to or less than the trust level of the call stack that emits the dynamic method; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">An element of `parameterTypes` is `null` or `System.Void`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET Framework and .NET Core versions older than 2.1: `returnType` is a type for which `System.Type.IsByRef` returns `true`.</exception>
  public DynamicMethod(string name, Type returnType, Type[] parameterTypes, bool restrictedSkipVisibility);

  /// <summary>Creates a dynamic method that is global to a module, specifying the method name, return type, parameter types, and module.</summary>
  /// <param name="name">The name of the dynamic method. This can be a zero-length string, but it cannot be `null`.</param>
  /// <param name="returnType">A `System.Type` object that specifies the return type of the dynamic method, or `null` if the method has no return type.</param>
  /// <param name="parameterTypes">An array of `System.Type` objects specifying the types of the parameters of the dynamic method, or `null` if the method has no parameters.</param>
  /// <param name="m">A `System.Reflection.Module` representing the module with which the dynamic method is to be logically associated.</param>
  /// <exception cref="T:System.ArgumentException">An element of `parameterTypes` is `null` or `System.Void`. -or- `m` is a module that provides anonymous hosting for dynamic methods.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `m` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET Framework and .NET Core versions older than 2.1: `returnType` is a type for which `System.Type.IsByRef` returns `true`.</exception>
  public DynamicMethod(string name, Type returnType, Type[] parameterTypes, Module m);

  /// <summary>Creates a dynamic method that is global to a module, specifying the method name, return type, parameter types, module, and whether just-in-time (JIT) visibility checks should be skipped for types and members accessed by the Microsoft intermediate language (MSIL) of the dynamic method.</summary>
  /// <param name="name">The name of the dynamic method. This can be a zero-length string, but it cannot be `null`.</param>
  /// <param name="returnType">A `System.Type` object that specifies the return type of the dynamic method, or `null` if the method has no return type.</param>
  /// <param name="parameterTypes">An array of `System.Type` objects specifying the types of the parameters of the dynamic method, or `null` if the method has no parameters.</param>
  /// <param name="m">A `System.Reflection.Module` representing the module with which the dynamic method is to be logically associated.</param>
  /// <param name="skipVisibility">`true` to skip JIT visibility checks on types and members accessed by the MSIL of the dynamic method.</param>
  /// <exception cref="T:System.ArgumentException">An element of `parameterTypes` is `null` or `System.Void`. -or- `m` is a module that provides anonymous hosting for dynamic methods.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `m` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET Framework and .NET Core versions older than 2.1: `returnType` is a type for which `System.Type.IsByRef` returns `true`.</exception>
  public DynamicMethod(string name, Type returnType, Type[] parameterTypes, Module m, bool skipVisibility);

  /// <summary>Creates a dynamic method, specifying the method name, return type, parameter types, and the type with which the dynamic method is logically associated.</summary>
  /// <param name="name">The name of the dynamic method. This can be a zero-length string, but it cannot be `null`.</param>
  /// <param name="returnType">A `System.Type` object that specifies the return type of the dynamic method, or `null` if the method has no return type.</param>
  /// <param name="parameterTypes">An array of `System.Type` objects specifying the types of the parameters of the dynamic method, or `null` if the method has no parameters.</param>
  /// <param name="owner">A `System.Type` with which the dynamic method is logically associated. The dynamic method has access to all members of the type.</param>
  /// <exception cref="T:System.ArgumentException">An element of `parameterTypes` is `null` or `System.Void`. -or- `owner` is an interface, an array, an open generic type, or a type parameter of a generic type or method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `owner` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET Framework and .NET Core versions older than 2.1: `returnType` is a type for which `System.Type.IsByRef` returns `true`.</exception>
  public DynamicMethod(string name, Type returnType, Type[] parameterTypes, Type owner);

  /// <summary>Creates a dynamic method, specifying the method name, return type, parameter types, the type with which the dynamic method is logically associated, and whether just-in-time (JIT) visibility checks should be skipped for types and members accessed by the Microsoft intermediate language (MSIL) of the dynamic method.</summary>
  /// <param name="name">The name of the dynamic method. This can be a zero-length string, but it cannot be `null`.</param>
  /// <param name="returnType">A `System.Type` object that specifies the return type of the dynamic method, or `null` if the method has no return type.</param>
  /// <param name="parameterTypes">An array of `System.Type` objects specifying the types of the parameters of the dynamic method, or `null` if the method has no parameters.</param>
  /// <param name="owner">A `System.Type` with which the dynamic method is logically associated. The dynamic method has access to all members of the type.</param>
  /// <param name="skipVisibility">`true` to skip JIT visibility checks on types and members accessed by the MSIL of the dynamic method; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">An element of `parameterTypes` is `null` or `System.Void`. -or- `owner` is an interface, an array, an open generic type, or a type parameter of a generic type or method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `owner` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">.NET Framework and .NET Core versions older than 2.1: `returnType` is a type for which `System.Type.IsByRef` returns `true`.</exception>
  public DynamicMethod(string name, Type returnType, Type[] parameterTypes, Type owner, bool skipVisibility);

  /// <summary>Completes the dynamic method and creates a delegate that can be used to execute it.</summary>
  /// <param name="delegateType">A delegate type whose signature matches that of the dynamic method.</param>
  /// <exception cref="T:System.InvalidOperationException">The dynamic method has no method body.</exception>
  /// <exception cref="T:System.ArgumentException">`delegateType` has the wrong number of parameters or the wrong parameter types.</exception>
  /// <returns>A delegate of the specified type, which can be used to execute the dynamic method.</returns>
  public Delegate CreateDelegate(Type delegateType);

  /// <summary>Completes the dynamic method and creates a delegate that can be used to execute it, specifying the delegate type and an object the delegate is bound to.</summary>
  /// <param name="delegateType">A delegate type whose signature matches that of the dynamic method, minus the first parameter.</param>
  /// <param name="target">An object the delegate is bound to. Must be of the same type as the first parameter of the dynamic method.</param>
  /// <exception cref="T:System.InvalidOperationException">The dynamic method has no method body.</exception>
  /// <exception cref="T:System.ArgumentException">`target` is not the same type as the first parameter of the dynamic method, and is not assignable to that type. -or- `delegateType` has the wrong number of parameters or the wrong parameter types.</exception>
  /// <returns>A delegate of the specified type, which can be used to execute the dynamic method with the specified target object.</returns>
  public Delegate CreateDelegate(Type delegateType, object target);

  /// <summary>Defines a parameter of the dynamic method.</summary>
  /// <param name="position">The position of the parameter in the parameter list. Parameters are indexed beginning with the number 1 for the first parameter.</param>
  /// <param name="attributes">A bitwise combination of `System.Reflection.ParameterAttributes` values that specifies the attributes of the parameter.</param>
  /// <param name="parameterName">The name of the parameter. The name can be a zero-length string.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The method has no parameters. -or- `position` is less than 0. -or- `position` is greater than the number of the method's parameters.</exception>
  /// <returns>Always returns `null`.</returns>
  public ParameterBuilder DefineParameter(int position, ParameterAttributes attributes, string parameterName);

  /// <summary>Returns the base implementation for the method.</summary>
  /// <returns>The base implementation of the method.</returns>
  public MethodInfo GetBaseDefinition();

  /// <summary>Returns all the custom attributes defined for the method.</summary>
  /// <param name="inherit">`true` to search the method's inheritance chain to find the custom attributes; `false` to check only the current method.</param>
  /// <returns>An array of objects representing all the custom attributes of the method.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns the custom attributes of the specified type that have been applied to the method.</summary>
  /// <param name="attributeType">A `System.Type` representing the type of custom attribute to return.</param>
  /// <param name="inherit">`true` to search the method's inheritance chain to find the custom attributes; `false` to check only the current method.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <returns>An array of objects representing the attributes of the method that are of type `attributeType` or derive from type `attributeType`.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns a `System.Reflection.Emit.DynamicILInfo` object that can be used to generate a method body from metadata tokens, scopes, and Microsoft intermediate language (MSIL) streams.</summary>
  /// <returns>A `System.Reflection.Emit.DynamicILInfo` object that can be used to generate a method body from metadata tokens, scopes, and MSIL streams.</returns>
  public DynamicILInfo GetDynamicILInfo();

  /// <summary>Returns a Microsoft intermediate language (MSIL) generator for the method with a default MSIL stream size of 64 bytes.</summary>
  /// <returns>An `System.Reflection.Emit.ILGenerator` object for the method.</returns>
  public ILGenerator GetILGenerator();

  /// <summary>Returns a Microsoft intermediate language (MSIL) generator for the method with the specified MSIL stream size.</summary>
  /// <param name="streamSize">The size of the MSIL stream, in bytes.</param>
  /// <returns>An `System.Reflection.Emit.ILGenerator` object for the method, with the specified MSIL stream size.</returns>
  public ILGenerator GetILGenerator(int streamSize);

  /// <summary>Returns the implementation flags for the method.</summary>
  /// <returns>A bitwise combination of `System.Reflection.MethodImplAttributes` values representing the implementation flags for the method.</returns>
  public MethodImplAttributes GetMethodImplementationFlags();

  /// <summary>Returns the parameters of the dynamic method.</summary>
  /// <returns>An array of `System.Reflection.ParameterInfo` objects that represent the parameters of the dynamic method.</returns>
  public ParameterInfo[] GetParameters();

  /// <summary>Invokes the dynamic method using the specified parameters, under the constraints of the specified binder, with the specified culture information.</summary>
  /// <param name="obj">This parameter is ignored for dynamic methods, because they are static. Specify `null`.</param>
  /// <param name="invokeAttr">A bitwise combination of `System.Reflection.BindingFlags` values.</param>
  /// <param name="binder">A `System.Reflection.Binder` object that enables the binding, coercion of argument types, invocation of members, and retrieval of `System.Reflection.MemberInfo` objects through reflection. If `binder` is `null`, the default binder is used. For more details, see `System.Reflection.Binder`.</param>
  /// <param name="parameters">An argument list. This is an array of arguments with the same number, order, and type as the parameters of the method to be invoked. If there are no parameters this parameter should be `null`.</param>
  /// <param name="culture">An instance of `System.Globalization.CultureInfo` used to govern the coercion of types. If this is `null`, the `System.Globalization.CultureInfo` for the current thread is used. For example, this information is needed to correctly convert a `System.String` that represents 1000 to a `System.Double` value, because 1000 is represented differently by different cultures.</param>
  /// <exception cref="T:System.NotSupportedException">The `System.Reflection.CallingConventions.VarArgs` calling convention is not supported.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">The number of elements in `parameters` does not match the number of parameters in the dynamic method.</exception>
  /// <exception cref="T:System.ArgumentException">The type of one or more elements of `parameters` does not match the type of the corresponding parameter of the dynamic method.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The dynamic method is associated with a module, is not anonymously hosted, and was constructed with `skipVisibility` set to `false`, but the dynamic method accesses members that are not `public` or `internal` (`Friend` in Visual Basic). -or- The dynamic method is anonymously hosted and was constructed with `skipVisibility` set to `false`, but it accesses members that are not `public`. -or- The dynamic method contains unverifiable code. See the "Verification" section in Remarks for `System.Reflection.Emit.DynamicMethod`.</exception>
  /// <returns>A `System.Object` containing the return value of the invoked method.</returns>
  public object Invoke(object obj, BindingFlags invokeAttr, Binder binder, object[] parameters, CultureInfo culture);

  /// <summary>Indicates whether the specified custom attribute type is defined.</summary>
  /// <param name="attributeType">A `System.Type` representing the type of custom attribute to search for.</param>
  /// <param name="inherit">`true` to search the method's inheritance chain to find the custom attributes; `false` to check only the current method.</param>
  /// <returns>`true` if the specified custom attribute type is defined; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Returns the signature of the method, represented as a string.</summary>
  /// <returns>A string representing the method signature.</returns>
  public string ToString();
}
