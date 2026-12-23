using System.Reflection;

/// <summary>Provides information about methods and constructors.</summary>
public class MethodBase : MemberInfo {

  /// <summary>Gets the attributes associated with this method.</summary>
  /// <returns>One of the `System.Reflection.MethodAttributes` values.</returns>
  public MethodAttributes Attributes { get; }

  /// <summary>Gets a value indicating the calling conventions for this method.</summary>
  /// <returns>The `System.Reflection.CallingConventions` for this method.</returns>
  public CallingConventions CallingConvention { get; }

  /// <summary>Gets a value indicating whether the generic method contains unassigned generic type parameters.</summary>
  /// <returns>`true` if the current `System.Reflection.MethodBase` object represents a generic method that contains unassigned generic type parameters; otherwise, `false`.</returns>
  public bool ContainsGenericParameters { get; }

  /// <summary>Gets a value indicating whether the method is abstract.</summary>
  /// <returns>`true` if the method is abstract; otherwise, `false`.</returns>
  public bool IsAbstract { get; }

  /// <summary>Gets a value indicating whether the potential visibility of this method or constructor is described by `System.Reflection.MethodAttributes.Assembly`; that is, the method or constructor is visible at most to other types in the same assembly, and is not visible to derived types outside the assembly.</summary>
  /// <returns>`true` if the visibility of this method or constructor is exactly described by `System.Reflection.MethodAttributes.Assembly`; otherwise, `false`.</returns>
  public bool IsAssembly { get; }

  /// <summary>Access the `bool` property `MethodBase.IsConstructedGenericMethod`.</summary>
  public bool IsConstructedGenericMethod { get; }

  /// <summary>Gets a value indicating whether the method is a constructor.</summary>
  /// <returns>`true` if this method is a constructor represented by a `System.Reflection.ConstructorInfo` object (see note in Remarks about `System.Reflection.Emit.ConstructorBuilder` objects); otherwise, `false`.</returns>
  public bool IsConstructor { get; }

  /// <summary>Gets a value indicating whether the visibility of this method or constructor is described by `System.Reflection.MethodAttributes.Family`; that is, the method or constructor is visible only within its class and derived classes.</summary>
  /// <returns>`true` if access to this method or constructor is exactly described by `System.Reflection.MethodAttributes.Family`; otherwise, `false`.</returns>
  public bool IsFamily { get; }

  /// <summary>Gets a value indicating whether the visibility of this method or constructor is described by `System.Reflection.MethodAttributes.FamANDAssem`; that is, the method or constructor can be called by derived classes, but only if they are in the same assembly.</summary>
  /// <returns>`true` if access to this method or constructor is exactly described by `System.Reflection.MethodAttributes.FamANDAssem`; otherwise, `false`.</returns>
  public bool IsFamilyAndAssembly { get; }

  /// <summary>Gets a value indicating whether the potential visibility of this method or constructor is described by `System.Reflection.MethodAttributes.FamORAssem`; that is, the method or constructor can be called by derived classes wherever they are, and by classes in the same assembly.</summary>
  /// <returns>`true` if access to this method or constructor is exactly described by `System.Reflection.MethodAttributes.FamORAssem`; otherwise, `false`.</returns>
  public bool IsFamilyOrAssembly { get; }

  /// <summary>Gets a value indicating whether this method is `final`.</summary>
  /// <returns>`true` if this method is `final`; otherwise, `false`.</returns>
  public bool IsFinal { get; }

  /// <summary>Gets a value indicating whether the method is generic.</summary>
  /// <returns>`true` if the current `System.Reflection.MethodBase` represents a generic method; otherwise, `false`.</returns>
  public bool IsGenericMethod { get; }

  /// <summary>Gets a value indicating whether the method is a generic method definition.</summary>
  /// <returns>`true` if the current `System.Reflection.MethodBase` object represents the definition of a generic method; otherwise, `false`.</returns>
  public bool IsGenericMethodDefinition { get; }

  /// <summary>Gets a value indicating whether only a member of the same kind with exactly the same signature is hidden in the derived class.</summary>
  /// <returns>`true` if the member is hidden by signature; otherwise, `false`.</returns>
  public bool IsHideBySig { get; }

  /// <summary>Gets a value indicating whether this member is private.</summary>
  /// <returns>`true` if access to this method is restricted to other members of the class itself; otherwise, `false`.</returns>
  public bool IsPrivate { get; }

  /// <summary>Gets a value indicating whether this is a public method.</summary>
  /// <returns>`true` if this method is public; otherwise, `false`.</returns>
  public bool IsPublic { get; }

  /// <summary>Gets a value that indicates whether the current method or constructor is security-critical or security-safe-critical at the current trust level, and therefore can perform critical operations.</summary>
  /// <returns>`true` if the current method or constructor is security-critical or security-safe-critical at the current trust level; `false` if it is transparent.</returns>
  public bool IsSecurityCritical { get; }

  /// <summary>Gets a value that indicates whether the current method or constructor is security-safe-critical at the current trust level; that is, whether it can perform critical operations and can be accessed by transparent code.</summary>
  /// <returns>`true` if the method or constructor is security-safe-critical at the current trust level; `false` if it is security-critical or transparent.</returns>
  public bool IsSecuritySafeCritical { get; }

  /// <summary>Gets a value that indicates whether the current method or constructor is transparent at the current trust level, and therefore cannot perform critical operations.</summary>
  /// <returns>`true` if the method or constructor is security-transparent at the current trust level; otherwise, `false`.</returns>
  public bool IsSecurityTransparent { get; }

  /// <summary>Gets a value indicating whether this method has a special name.</summary>
  /// <returns>`true` if this method has a special name; otherwise, `false`.</returns>
  public bool IsSpecialName { get; }

  /// <summary>Gets a value indicating whether the method is `static`.</summary>
  /// <returns>`true` if this method is `static`; otherwise, `false`.</returns>
  public bool IsStatic { get; }

  /// <summary>Gets a value indicating whether the method is `virtual`.</summary>
  /// <returns>`true` if this method is `virtual`; otherwise, `false`.</returns>
  public bool IsVirtual { get; }

  /// <summary>Gets a handle to the internal metadata representation of a method.</summary>
  /// <returns>A `System.RuntimeMethodHandle` object.</returns>
  public RuntimeMethodHandle MethodHandle { get; }

  /// <summary>Gets the `System.Reflection.MethodImplAttributes` flags that specify the attributes of a method implementation.</summary>
  /// <returns>The method implementation flags.</returns>
  public MethodImplAttributes MethodImplementationFlags { get; }

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a `MethodBase` object representing the currently executing method.</summary>
  /// <exception cref="T:System.Reflection.TargetException">This member was invoked with a late-binding mechanism.</exception>
  /// <returns>`System.Reflection.MethodBase.GetCurrentMethod` is a static method that is called from within an executing method and that returns information about that method. A `MethodBase` object representing the currently executing method.</returns>
  public static MethodBase GetCurrentMethod();

  /// <summary>Returns an array of `System.Type` objects that represent the type arguments of a generic method or the type parameters of a generic method definition.</summary>
  /// <exception cref="T:System.NotSupportedException">The current object is a `System.Reflection.ConstructorInfo`. Generic constructors are not supported in the .NET Framework version 2.0. This exception is the default behavior if this method is not overridden in a derived class.</exception>
  /// <returns>An array of `System.Type` objects that represent the type arguments of a generic method or the type parameters of a generic method definition. Returns an empty array if the current method is not a generic method.</returns>
  public Type[] GetGenericArguments();

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>When overridden in a derived class, gets a `System.Reflection.MethodBody` object that provides access to the MSIL stream, local variables, and exceptions for the current method.</summary>
  /// <exception cref="T:System.InvalidOperationException">This method is invalid unless overridden in a derived class.</exception>
  /// <returns>A `System.Reflection.MethodBody` object that provides access to the MSIL stream, local variables, and exceptions for the current method.</returns>
  public MethodBody GetMethodBody();

  /// <summary>Gets method information by using the method's internal metadata representation (handle).</summary>
  /// <param name="handle">The method's handle.</param>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <returns>A `MethodBase` containing information about the method.</returns>
  public static MethodBase GetMethodFromHandle(RuntimeMethodHandle handle);

  /// <summary>Gets a `System.Reflection.MethodBase` object for the constructor or method represented by the specified handle, for the specified generic type.</summary>
  /// <param name="handle">A handle to the internal metadata representation of a constructor or method.</param>
  /// <param name="declaringType">A handle to the generic type that defines the constructor or method.</param>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <returns>A `System.Reflection.MethodBase` object representing the method or constructor specified by `handle`, in the generic type specified by `declaringType`.</returns>
  public static MethodBase GetMethodFromHandle(RuntimeMethodHandle handle, RuntimeTypeHandle declaringType);

  /// <summary>When overridden in a derived class, returns the `System.Reflection.MethodImplAttributes` flags.</summary>
  /// <returns>The `MethodImplAttributes` flags.</returns>
  public MethodImplAttributes GetMethodImplementationFlags();

  /// <summary>When overridden in a derived class, gets the parameters of the specified method or constructor.</summary>
  /// <returns>An array of type `ParameterInfo` containing information that matches the signature of the method (or constructor) reflected by this `MethodBase` instance.</returns>
  public ParameterInfo[] GetParameters();

  /// <summary>Invokes the method or constructor represented by the current instance, using the specified parameters.</summary>
  /// <param name="obj">The object on which to invoke the method or constructor. If a method is static, this argument is ignored. If a constructor is static, this argument must be `null` or an instance of the class that defines the constructor.</param>
  /// <param name="parameters">An argument list for the invoked method or constructor. This is an array of objects with the same number, order, and type as the parameters of the method or constructor to be invoked. If there are no parameters, `parameters` should be `null`. If the method or constructor represented by this instance takes a `ref` parameter (`ByRef` in Visual Basic), no special attribute is required for that parameter in order to invoke the method or constructor using this function. Any object in this array that is not explicitly initialized with a value will contain the default value for that object type. For reference-type elements, this value is `null`. For value-type elements, the default value is 0, 0.0, or `false`, depending on the specific element type.</param>
  /// <exception cref="T:System.Reflection.TargetException">The `obj` parameter is `null` and the method is not static. -or- The method is not declared or inherited by the class of `obj`. -or- A static constructor is invoked, and `obj` is neither `null` nor an instance of the class that declared the constructor. Note: In .NET for Windows Store apps or the Portable Class Library, catch `System.Exception` instead.</exception>
  /// <exception cref="T:System.ArgumentException">The elements of the `parameters` array do not match the signature of the method or constructor reflected by this instance.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The invoked method or constructor throws an exception. -or- The current instance is a `System.Reflection.Emit.DynamicMethod` that contains unverifiable code. See the "Verification" section in Remarks for `System.Reflection.Emit.DynamicMethod`.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">The `parameters` array does not have the correct number of arguments.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to execute the method or constructor that is represented by the current instance. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type that declares the method is an open generic type. That is, the `System.Type.ContainsGenericParameters` property returns `true` for the declaring type.</exception>
  /// <exception cref="T:System.NotSupportedException">The current instance is a `System.Reflection.Emit.MethodBuilder`.</exception>
  /// <returns>An object containing the return value of the invoked method, or `null` in the case of a constructor.</returns>
  public object Invoke(object obj, object[] parameters);

  /// <summary>When overridden in a derived class, invokes the reflected method or constructor with the given parameters.</summary>
  /// <param name="obj">The object on which to invoke the method or constructor. If a method is static, this argument is ignored. If a constructor is static, this argument must be `null` or an instance of the class that defines the constructor.</param>
  /// <param name="invokeAttr">A bitmask that is a combination of 0 or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `MemberInfo` objects via reflection. If `binder` is `null`, the default binder is used.</param>
  /// <param name="parameters">An argument list for the invoked method or constructor. This is an array of objects with the same number, order, and type as the parameters of the method or constructor to be invoked. If there are no parameters, this should be `null`. If the method or constructor represented by this instance takes a ByRef parameter, there is no special attribute required for that parameter in order to invoke the method or constructor using this function. Any object in this array that is not explicitly initialized with a value will contain the default value for that object type. For reference-type elements, this value is `null`. For value-type elements, this value is 0, 0.0, or `false`, depending on the specific element type.</param>
  /// <param name="culture">An instance of `CultureInfo` used to govern the coercion of types. If this is `null`, the `System.Globalization.CultureInfo` for the current thread is used. (This is necessary to convert a string that represents 1000 to a `System.Double` value, for example, since 1000 is represented differently by different cultures.)</param>
  /// <exception cref="T:System.Reflection.TargetException">The `obj` parameter is `null` and the method is not static. -or- The method is not declared or inherited by the class of `obj`. -or- A static constructor is invoked, and `obj` is neither `null` nor an instance of the class that declared the constructor.</exception>
  /// <exception cref="T:System.ArgumentException">The type of the `parameters` parameter does not match the signature of the method or constructor reflected by this instance.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">The `parameters` array does not have the correct number of arguments.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The invoked method or constructor throws an exception.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to execute the method or constructor that is represented by the current instance.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type that declares the method is an open generic type. That is, the `System.Type.ContainsGenericParameters` property returns `true` for the declaring type.</exception>
  /// <returns>An `Object` containing the return value of the invoked method, or `null` in the case of a constructor, or `null` if the method's return type is `void`. Before calling the method or constructor, `Invoke` checks to see if the user has access permission and verifies that the parameters are valid.</returns>
  public object Invoke(object obj, BindingFlags invokeAttr, Binder binder, object[] parameters, CultureInfo culture);
}
