using System.Reflection.Emit;

/// <summary>Defines and represents a method (or constructor) on a dynamic class.</summary>
public class MethodBuilder : MethodInfo {

  /// <summary>Retrieves the attributes for this method.</summary>
  /// <returns>Read-only. Retrieves the `MethodAttributes` for this method.</returns>
  public MethodAttributes Attributes { get; }

  /// <summary>Returns the calling convention of the method.</summary>
  /// <returns>Read-only. The calling convention of the method.</returns>
  public CallingConventions CallingConvention { get; }

  /// <summary>Not supported for this type.</summary>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class.</exception>
  /// <returns>Not supported.</returns>
  public bool ContainsGenericParameters { get; }

  /// <summary>Returns the type that declares this method.</summary>
  /// <returns>Read-only. The type that declares this method.</returns>
  public Type DeclaringType { get; }

  /// <summary>Gets or sets a Boolean value that specifies whether the local variables in this method are zero initialized. The default value of this property is `true`.</summary>
  /// <exception cref="T:System.InvalidOperationException">For the current method, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`. (Get or set.)</exception>
  /// <returns>`true` if the local variables in this method should be zero initialized; otherwise `false`.</returns>
  public bool InitLocals { get; set; }

  /// <summary>Gets a value indicating whether the method is a generic method.</summary>
  /// <returns>`true` if the method is generic; otherwise, `false`.</returns>
  public bool IsGenericMethod { get; }

  /// <summary>Gets a value indicating whether the current `System.Reflection.Emit.MethodBuilder` object represents the definition of a generic method.</summary>
  /// <returns>`true` if the current `System.Reflection.Emit.MethodBuilder` object represents the definition of a generic method; otherwise, `false`.</returns>
  public bool IsGenericMethodDefinition { get; }

  /// <summary>Throws a `System.NotSupportedException` in all cases.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases. This property is not supported in dynamic assemblies.</exception>
  /// <returns>Throws a `System.NotSupportedException` in all cases.</returns>
  public bool IsSecurityCritical { get; }

  /// <summary>Throws a `System.NotSupportedException` in all cases.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases. This property is not supported in dynamic assemblies.</exception>
  /// <returns>Throws a `System.NotSupportedException` in all cases.</returns>
  public bool IsSecuritySafeCritical { get; }

  /// <summary>Throws a `System.NotSupportedException` in all cases.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases. This property is not supported in dynamic assemblies.</exception>
  /// <returns>Throws a `System.NotSupportedException` in all cases.</returns>
  public bool IsSecurityTransparent { get; }

  /// <summary>Gets a token that identifies the current dynamic module in metadata.</summary>
  /// <returns>An integer token that identifies the current module in metadata.</returns>
  public int MetadataToken { get; }

  /// <summary>Retrieves the internal handle for the method. Use this handle to access the underlying metadata handle.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. Retrieve the method using `System.Type.GetMethod(System.String,System.Reflection.BindingFlags,System.Reflection.Binder,System.Reflection.CallingConventions,System.Type[],System.Reflection.ParameterModifier[])` and call `System.Reflection.MethodBase.MethodHandle` on the returned `System.Reflection.MethodInfo`.</exception>
  /// <returns>Read-only. The internal handle for the method. Use this handle to access the underlying metadata handle.</returns>
  public RuntimeMethodHandle MethodHandle { get; }

  /// <summary>Gets the module in which the current method is being defined.</summary>
  /// <returns>The `System.Reflection.Module` in which the member represented by the current `System.Reflection.MemberInfo` is being defined.</returns>
  public Module Module { get; }

  /// <summary>Retrieves the name of this method.</summary>
  /// <returns>Read-only. Retrieves a string containing the simple name of this method.</returns>
  public string Name { get; }

  /// <summary>Retrieves the class that was used in reflection to obtain this object.</summary>
  /// <returns>Read-only. The type used to obtain this method.</returns>
  public Type ReflectedType { get; }

  /// <summary>Gets a `System.Reflection.ParameterInfo` object that contains information about the return type of the method, such as whether the return type has custom modifiers.</summary>
  /// <exception cref="T:System.InvalidOperationException">The declaring type has not been created.</exception>
  /// <returns>A `System.Reflection.ParameterInfo` object that contains information about the return type.</returns>
  public ParameterInfo ReturnParameter { get; }

  /// <summary>Gets the return type of the method represented by this `System.Reflection.Emit.MethodBuilder`.</summary>
  /// <returns>The return type of the method.</returns>
  public Type ReturnType { get; }

  /// <summary>Returns the custom attributes of the method's return type.</summary>
  /// <returns>Read-only. The custom attributes of the method's return type.</returns>
  public ICustomAttributeProvider ReturnTypeCustomAttributes { get; }

  /// <summary>Sets the number of generic type parameters for the current method, specifies their names, and returns an array of `System.Reflection.Emit.GenericTypeParameterBuilder` objects that can be used to define their constraints.</summary>
  /// <param name="names">An array of strings that represent the names of the generic type parameters.</param>
  /// <exception cref="T:System.InvalidOperationException">Generic type parameters have already been defined for this method. -or- The method has been completed already. -or- The `System.Reflection.Emit.MethodBuilder.SetImplementationFlags(System.Reflection.MethodImplAttributes)` method has been called for the current method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`names` is `null`. -or- An element of `names` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`names` is an empty array.</exception>
  /// <returns>An array of `System.Reflection.Emit.GenericTypeParameterBuilder` objects representing the type parameters of the generic method.</returns>
  public GenericTypeParameterBuilder[] DefineGenericParameters(params string[] names);

  /// <summary>Sets the parameter attributes and the name of a parameter of this method, or of the return value of this method. Returns a ParameterBuilder that can be used to apply custom attributes.</summary>
  /// <param name="position">The position of the parameter in the parameter list. Parameters are indexed beginning with the number 1 for the first parameter; the number 0 represents the return value of the method.</param>
  /// <param name="attributes">The parameter attributes of the parameter.</param>
  /// <param name="strParamName">The name of the parameter. The name can be the null string.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The method has no parameters. -or- `position` is less than zero. -or- `position` is greater than the number of the method's parameters.</exception>
  /// <exception cref="T:System.InvalidOperationException">The containing type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current method, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`.</exception>
  /// <returns>Returns a `ParameterBuilder` object that represents a parameter of this method or the return value of this method.</returns>
  public ParameterBuilder DefineParameter(int position, ParameterAttributes attributes, string strParamName);

  /// <summary>Determines whether the given object is equal to this instance.</summary>
  /// <param name="obj">The object to compare with this `MethodBuilder` instance.</param>
  /// <returns>`true` if `obj` is an instance of `MethodBuilder` and is equal to this object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Return the base implementation for a method.</summary>
  /// <returns>The base implementation of this method.</returns>
  public MethodInfo GetBaseDefinition();

  /// <summary>Returns all the custom attributes defined for this method.</summary>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the custom attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. Retrieve the method using `System.Type.GetMethod(System.String,System.Reflection.BindingFlags,System.Reflection.Binder,System.Reflection.CallingConventions,System.Type[],System.Reflection.ParameterModifier[])` and call `System.Reflection.MemberInfo.GetCustomAttributes(System.Boolean)` on the returned `System.Reflection.MethodInfo`.</exception>
  /// <returns>Returns an array of objects representing all the custom attributes of this method.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns the custom attributes identified by the given type.</summary>
  /// <param name="attributeType">The custom attribute type.</param>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the custom attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. Retrieve the method using `System.Type.GetMethod(System.String,System.Reflection.BindingFlags,System.Reflection.Binder,System.Reflection.CallingConventions,System.Type[],System.Reflection.ParameterModifier[])` and call `System.Reflection.MemberInfo.GetCustomAttributes(System.Boolean)` on the returned `System.Reflection.MethodInfo`.</exception>
  /// <returns>Returns an array of objects representing the attributes of this method that are of type `attributeType`.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns an array of `System.Reflection.Emit.GenericTypeParameterBuilder` objects that represent the type parameters of the method, if it is generic.</summary>
  /// <returns>An array of `System.Reflection.Emit.GenericTypeParameterBuilder` objects representing the type parameters, if the method is generic, or `null` if the method is not generic.</returns>
  public Type[] GetGenericArguments();

  /// <summary>Returns this method.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current method is not generic. That is, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property returns `false`.</exception>
  /// <returns>The current instance of `System.Reflection.Emit.MethodBuilder`.</returns>
  public MethodInfo GetGenericMethodDefinition();

  /// <summary>Gets the hash code for this method.</summary>
  /// <returns>The hash code for this method.</returns>
  public int GetHashCode();

  /// <summary>Returns an `ILGenerator` for this method with a default Microsoft intermediate language (MSIL) stream size of 64 bytes.</summary>
  /// <exception cref="T:System.InvalidOperationException">The method should not have a body because of its `System.Reflection.MethodAttributes` or `System.Reflection.MethodImplAttributes` flags, for example because it has the `System.Reflection.MethodAttributes.PinvokeImpl` flag. -or- The method is a generic method, but not a generic method definition. That is, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`.</exception>
  /// <returns>Returns an `ILGenerator` object for this method.</returns>
  public ILGenerator GetILGenerator();

  /// <summary>Returns an `ILGenerator` for this method with the specified Microsoft intermediate language (MSIL) stream size.</summary>
  /// <param name="size">The size of the MSIL stream, in bytes.</param>
  /// <exception cref="T:System.InvalidOperationException">The method should not have a body because of its `System.Reflection.MethodAttributes` or `System.Reflection.MethodImplAttributes` flags, for example because it has the `System.Reflection.MethodAttributes.PinvokeImpl` flag. -or- The method is a generic method, but not a generic method definition. That is, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`.</exception>
  /// <returns>Returns an `ILGenerator` object for this method.</returns>
  public ILGenerator GetILGenerator(int size);

  /// <summary>Returns the implementation flags for the method.</summary>
  /// <returns>Returns the implementation flags for the method.</returns>
  public MethodImplAttributes GetMethodImplementationFlags();

  /// <summary>Returns the parameters of this method.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. Retrieve the method using `System.Type.GetMethod(System.String,System.Reflection.BindingFlags,System.Reflection.Binder,System.Reflection.CallingConventions,System.Type[],System.Reflection.ParameterModifier[])` and call `GetParameters` on the returned `System.Reflection.MethodInfo`.</exception>
  /// <returns>An array of `ParameterInfo` objects that represent the parameters of the method.</returns>
  public ParameterInfo[] GetParameters();

  /// <summary>Dynamically invokes the method reflected by this instance on the given object, passing along the specified parameters, and under the constraints of the given binder.</summary>
  /// <param name="obj">The object on which to invoke the specified method. If the method is static, this parameter is ignored.</param>
  /// <param name="invokeAttr">This must be a bit flag from `System.Reflection.BindingFlags` : `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of MemberInfo objects via reflection. If binder is `null`, the default binder is used. For more details, see `System.Reflection.Binder`.</param>
  /// <param name="parameters">An argument list. This is an array of arguments with the same number, order, and type as the parameters of the method to be invoked. If there are no parameters this should be `null`.</param>
  /// <param name="culture">An instance of `System.Globalization.CultureInfo` used to govern the coercion of types. If this is null, the `System.Globalization.CultureInfo` for the current thread is used. (Note that this is necessary to, for example, convert a `System.String` that represents 1000 to a `System.Double` value, since 1000 is represented differently by different cultures.)</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. Retrieve the method using `System.Type.GetMethod(System.String,System.Reflection.BindingFlags,System.Reflection.Binder,System.Reflection.CallingConventions,System.Type[],System.Reflection.ParameterModifier[])` and call `System.Type.InvokeMember(System.String,System.Reflection.BindingFlags,System.Reflection.Binder,System.Object,System.Object[],System.Reflection.ParameterModifier[],System.Globalization.CultureInfo,System.String[])` on the returned `System.Reflection.MethodInfo`.</exception>
  /// <returns>Returns an object containing the return value of the invoked method.</returns>
  public object Invoke(object obj, BindingFlags invokeAttr, Binder binder, object[] parameters, CultureInfo culture);

  /// <summary>Checks if the specified custom attribute type is defined.</summary>
  /// <param name="attributeType">The custom attribute type.</param>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the custom attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. Retrieve the method using `System.Type.GetMethod(System.String,System.Reflection.BindingFlags,System.Reflection.Binder,System.Reflection.CallingConventions,System.Type[],System.Reflection.ParameterModifier[])` and call `System.Reflection.MemberInfo.IsDefined(System.Type,System.Boolean)` on the returned `System.Reflection.MethodInfo`.</exception>
  /// <returns>`true` if the specified custom attribute type is defined; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Returns a generic method constructed from the current generic method definition using the specified generic type arguments.</summary>
  /// <param name="typeArguments">An array of `System.Type` objects that represent the type arguments for the generic method.</param>
  /// <returns>A `System.Reflection.MethodInfo` representing the generic method constructed from the current generic method definition using the specified generic type arguments.</returns>
  public MethodInfo MakeGenericMethod(params Type[] typeArguments);

  /// <summary>Sets a custom attribute using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">For the current method, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Sets a custom attribute using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class to describe the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">For the current method, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);

  /// <summary>Sets the implementation flags for this method.</summary>
  /// <param name="attributes">The implementation flags to set.</param>
  /// <exception cref="T:System.InvalidOperationException">The containing type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current method, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`.</exception>
  public void SetImplementationFlags(MethodImplAttributes attributes);

  /// <summary>Sets the number and types of parameters for a method.</summary>
  /// <param name="parameterTypes">An array of `System.Type` objects representing the parameter types.</param>
  /// <exception cref="T:System.InvalidOperationException">The current method is generic, but is not a generic method definition. That is, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`.</exception>
  public void SetParameters(params Type[] parameterTypes);

  /// <summary>Sets the return type of the method.</summary>
  /// <param name="returnType">A `System.Type` object that represents the return type of the method.</param>
  /// <exception cref="T:System.InvalidOperationException">The current method is generic, but is not a generic method definition. That is, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`.</exception>
  public void SetReturnType(Type returnType);

  /// <summary>Sets the method signature, including the return type, the parameter types, and the required and optional custom modifiers of the return type and parameter types.</summary>
  /// <param name="returnType">The return type of the method.</param>
  /// <param name="returnTypeRequiredCustomModifiers">An array of types representing the required custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the method. If the return type has no required custom modifiers, specify `null`.</param>
  /// <param name="returnTypeOptionalCustomModifiers">An array of types representing the optional custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the method. If the return type has no optional custom modifiers, specify `null`.</param>
  /// <param name="parameterTypes">The types of the parameters of the method.</param>
  /// <param name="parameterTypeRequiredCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no required custom modifiers, specify `null` instead of an array of types. If none of the parameters have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="parameterTypeOptionalCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no optional custom modifiers, specify `null` instead of an array of types. If none of the parameters have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <exception cref="T:System.InvalidOperationException">The current method is generic, but is not a generic method definition. That is, the `System.Reflection.Emit.MethodBuilder.IsGenericMethod` property is `true`, but the `System.Reflection.Emit.MethodBuilder.IsGenericMethodDefinition` property is `false`.</exception>
  public void SetSignature(Type returnType, Type[] returnTypeRequiredCustomModifiers, Type[] returnTypeOptionalCustomModifiers, Type[] parameterTypes, Type[][] parameterTypeRequiredCustomModifiers, Type[][] parameterTypeOptionalCustomModifiers);

  /// <summary>Returns this `MethodBuilder` instance as a string.</summary>
  /// <returns>Returns a string containing the name, attributes, method signature, exceptions, and local signature of this method followed by the current Microsoft intermediate language (MSIL) stream.</returns>
  public string ToString();
}
