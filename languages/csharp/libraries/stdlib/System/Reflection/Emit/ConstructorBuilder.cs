using System.Reflection.Emit;

/// <summary>Defines and represents a constructor of a dynamic class.</summary>
public class ConstructorBuilder : ConstructorInfo {

  /// <summary>Gets the attributes for this constructor.</summary>
  /// <returns>The attributes for this constructor.</returns>
  public MethodAttributes Attributes { get; }

  /// <summary>Gets a `System.Reflection.CallingConventions` value that depends on whether the declaring type is generic.</summary>
  /// <returns>`System.Reflection.CallingConventions.HasThis` if the declaring type is generic; otherwise, `System.Reflection.CallingConventions.Standard`.</returns>
  public CallingConventions CallingConvention { get; }

  /// <summary>Gets a reference to the `System.Type` object for the type that declares this member.</summary>
  /// <returns>The type that declares this member.</returns>
  public Type DeclaringType { get; }

  /// <summary>Gets or sets whether the local variables in this constructor should be zero-initialized.</summary>
  /// <returns>Read/write. Gets or sets whether the local variables in this constructor should be zero-initialized.</returns>
  public bool InitLocals { get; set; }

  /// <summary>Gets a token that identifies the current dynamic module in metadata.</summary>
  /// <returns>An integer token that identifies the current module in metadata.</returns>
  public int MetadataToken { get; }

  /// <summary>Gets the internal handle for the method. Use this handle to access the underlying metadata handle.</summary>
  /// <exception cref="T:System.NotSupportedException">This property is not supported on this class.</exception>
  /// <returns>The internal handle for the method. Use this handle to access the underlying metadata handle.</returns>
  public RuntimeMethodHandle MethodHandle { get; }

  /// <summary>Gets the dynamic module in which this constructor is defined.</summary>
  /// <returns>A `System.Reflection.Module` object that represents the dynamic module in which this constructor is defined.</returns>
  public Module Module { get; }

  /// <summary>Retrieves the name of this constructor.</summary>
  /// <returns>The name of this constructor.</returns>
  public string Name { get; }

  /// <summary>Holds a reference to the `System.Type` object from which this object was obtained.</summary>
  /// <returns>The `Type` object from which this object was obtained.</returns>
  public Type ReflectedType { get; }

  /// <summary>Defines a parameter of this constructor.</summary>
  /// <param name="iSequence">The position of the parameter in the parameter list. Parameters are indexed beginning with the number 1 for the first parameter.</param>
  /// <param name="attributes">The attributes of the parameter.</param>
  /// <param name="strParamName">The name of the parameter. The name can be the null string.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`iSequence` is less than 0 (zero), or it is greater than the number of parameters of the constructor.</exception>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>An object that represents the new parameter of this constructor.</returns>
  public ParameterBuilder DefineParameter(int iSequence, ParameterAttributes attributes, string strParamName);

  /// <summary>Returns all the custom attributes defined for this constructor.</summary>
  /// <param name="inherit">Controls inheritance of custom attributes from base classes. This parameter is ignored.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <returns>An array of objects representing all the custom attributes of the constructor represented by this `System.Reflection.Emit.ConstructorBuilder` instance.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns the custom attributes identified by the given type.</summary>
  /// <param name="attributeType">The custom attribute type.</param>
  /// <param name="inherit">Controls inheritance of custom attributes from base classes. This parameter is ignored.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <returns>An object array that represents the attributes of this constructor.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Gets an `System.Reflection.Emit.ILGenerator` for this constructor.</summary>
  /// <exception cref="T:System.InvalidOperationException">The constructor is a parameterless constructor. -or- The constructor has `System.Reflection.MethodAttributes` or `System.Reflection.MethodImplAttributes` flags indicating that it should not have a method body.</exception>
  /// <returns>An `System.Reflection.Emit.ILGenerator` object for this constructor.</returns>
  public ILGenerator GetILGenerator();

  /// <summary>Gets an `System.Reflection.Emit.ILGenerator` object, with the specified MSIL stream size, that can be used to build a method body for this constructor.</summary>
  /// <param name="streamSize">The size of the MSIL stream, in bytes.</param>
  /// <exception cref="T:System.InvalidOperationException">The constructor is a parameterless constructor. -or- The constructor has `System.Reflection.MethodAttributes` or `System.Reflection.MethodImplAttributes` flags indicating that it should not have a method body.</exception>
  /// <returns>An `System.Reflection.Emit.ILGenerator` for this constructor.</returns>
  public ILGenerator GetILGenerator(int streamSize);

  /// <summary>Returns the method implementation flags for this constructor.</summary>
  /// <returns>The method implementation flags for this constructor.</returns>
  public MethodImplAttributes GetMethodImplementationFlags();

  /// <summary>Returns the parameters of this constructor.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has not been called on this constructor's type, in the .NET Framework versions 1.0 and 1.1.</exception>
  /// <exception cref="T:System.NotSupportedException">`System.Reflection.Emit.TypeBuilder.CreateType` has not been called on this constructor's type, in the .NET Framework version 2.0.</exception>
  /// <returns>An array that represents the parameters of this constructor.</returns>
  public ParameterInfo[] GetParameters();

  /// <summary>Dynamically invokes the constructor reflected by this instance with the specified arguments, under the constraints of the specified `Binder`.</summary>
  /// <param name="obj">The object that needs to be reinitialized.</param>
  /// <param name="invokeAttr">One of the `BindingFlags` values that specifies the type of binding that is desired.</param>
  /// <param name="binder">A `Binder` that defines a set of properties and enables the binding, coercion of argument types, and invocation of members using reflection. If `binder` is `null`, then Binder.DefaultBinding is used.</param>
  /// <param name="parameters">An argument list. This is an array of arguments with the same number, order, and type as the parameters of the constructor to be invoked. If there are no parameters, this should be a null reference (`Nothing` in Visual Basic).</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` used to govern the coercion of types. If this is null, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. You can retrieve the constructor using `System.Type.GetConstructor(System.Reflection.BindingFlags,System.Reflection.Binder,System.Reflection.CallingConventions,System.Type[],System.Reflection.ParameterModifier[])` and call `System.Reflection.ConstructorInfo.Invoke(System.Reflection.BindingFlags,System.Reflection.Binder,System.Object[],System.Globalization.CultureInfo)` on the returned `System.Reflection.ConstructorInfo`.</exception>
  /// <returns>An instance of the class associated with the constructor.</returns>
  public object Invoke(object obj, BindingFlags invokeAttr, Binder binder, object[] parameters, CultureInfo culture);

  /// <summary>Dynamically invokes the constructor represented by this instance on the given object, passing along the specified parameters, and under the constraints of the given binder.</summary>
  /// <param name="invokeAttr">This must be a bit flag from `System.Reflection.BindingFlags`, such as InvokeMethod, NonPublic, and so on.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `MemberInfo` objects using reflection. If binder is `null`, the default binder is used. See `System.Reflection.Binder`.</param>
  /// <param name="parameters">An argument list. This is an array of arguments with the same number, order, and type as the parameters of the constructor to be invoked. If there are no parameters this should be `null`.</param>
  /// <param name="culture">An instance of `System.Globalization.CultureInfo` used to govern the coercion of types. If this is null, the `System.Globalization.CultureInfo` for the current thread is used. (For example, this is necessary to convert a `System.String` that represents 1000 to a `System.Double` value, since 1000 is represented differently by different cultures.)</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. You can retrieve the constructor using `System.Type.GetConstructor(System.Reflection.BindingFlags,System.Reflection.Binder,System.Reflection.CallingConventions,System.Type[],System.Reflection.ParameterModifier[])` and call `System.Reflection.ConstructorInfo.Invoke(System.Reflection.BindingFlags,System.Reflection.Binder,System.Object[],System.Globalization.CultureInfo)` on the returned `System.Reflection.ConstructorInfo`.</exception>
  /// <returns>The value returned by the invoked constructor.</returns>
  public object Invoke(BindingFlags invokeAttr, Binder binder, object[] parameters, CultureInfo culture);

  /// <summary>Checks if the specified custom attribute type is defined.</summary>
  /// <param name="attributeType">A custom attribute type.</param>
  /// <param name="inherit">Controls inheritance of custom attributes from base classes. This parameter is ignored.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. You can retrieve the constructor using `System.Type.GetConstructor(System.Reflection.BindingFlags,System.Reflection.Binder,System.Reflection.CallingConventions,System.Type[],System.Reflection.ParameterModifier[])` and call `System.Reflection.MemberInfo.IsDefined(System.Type,System.Boolean)` on the returned `System.Reflection.ConstructorInfo`.</exception>
  /// <returns>`true` if the specified custom attribute type is defined; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Set a custom attribute using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Set a custom attribute using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class to define the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);

  /// <summary>Sets the method implementation flags for this constructor.</summary>
  /// <param name="attributes">The method implementation flags.</param>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  public void SetImplementationFlags(MethodImplAttributes attributes);

  /// <summary>Returns this `System.Reflection.Emit.ConstructorBuilder` instance as a `System.String`.</summary>
  /// <returns>A string containing the name, attributes, and exceptions of this constructor, followed by the current Microsoft intermediate language (MSIL) stream.</returns>
  public string ToString();
}
