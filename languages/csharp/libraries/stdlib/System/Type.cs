using System;

/// <summary>Represents type declarations: class types, interface types, array types, value types, enumeration types, type parameters, generic type definitions, and open or closed constructed generic types.</summary>
public class Type : MemberInfo {

  /// <summary>Separates names in the namespace of the `System.Type`. This field is read-only.</summary>
  public static char Delimiter;

  /// <summary>Represents an empty array of type `System.Type`. This field is read-only.</summary>
  public static Type[] EmptyTypes;

  /// <summary>Represents the member filter used on attributes. This field is read-only.</summary>
  public static MemberFilter FilterAttribute;

  /// <summary>Represents the case-sensitive member filter used on names. This field is read-only.</summary>
  public static MemberFilter FilterName;

  /// <summary>Represents the case-insensitive member filter used on names. This field is read-only.</summary>
  public static MemberFilter FilterNameIgnoreCase;

  /// <summary>Represents a missing value in the `System.Type` information. This field is read-only.</summary>
  public static object Missing;

  /// <summary>Gets the `System.Reflection.Assembly` in which the type is declared. For generic types, gets the `System.Reflection.Assembly` in which the generic type is defined.</summary>
  /// <returns>An `System.Reflection.Assembly` instance that describes the assembly containing the current type. For generic types, the instance describes the assembly that contains the generic type definition, not the assembly that creates and uses a particular constructed type.</returns>
  public Assembly Assembly { get; }

  /// <summary>Gets the assembly-qualified name of the type, which includes the name of the assembly from which this `System.Type` object was loaded.</summary>
  /// <returns>The assembly-qualified name of the `System.Type`, which includes the name of the assembly from which the `System.Type` was loaded, or `null` if the current instance represents a generic type parameter.</returns>
  public string AssemblyQualifiedName { get; }

  /// <summary>Gets the attributes associated with the `System.Type`.</summary>
  /// <returns>A `System.Reflection.TypeAttributes` object representing the attribute set of the `System.Type`, unless the `System.Type` represents a generic type parameter, in which case the value is unspecified.</returns>
  public TypeAttributes Attributes { get; }

  /// <summary>Gets the type from which the current `System.Type` directly inherits.</summary>
  /// <returns>The `System.Type` from which the current `System.Type` directly inherits, or `null` if the current `Type` represents the `System.Object` class or an interface.</returns>
  public Type BaseType { get; }

  /// <summary>Gets a value indicating whether the current `System.Type` object has type parameters that have not been replaced by specific types.</summary>
  /// <returns>`true` if the `System.Type` object is itself a generic type parameter or has type parameters for which specific types have not been supplied; otherwise, `false`.</returns>
  public bool ContainsGenericParameters { get; }

  /// <summary>Gets a `System.Reflection.MethodBase` that represents the declaring method, if the current `System.Type` represents a type parameter of a generic method.</summary>
  /// <returns>If the current `System.Type` represents a type parameter of a generic method, a `System.Reflection.MethodBase` that represents declaring method; otherwise, `null`.</returns>
  public MethodBase DeclaringMethod { get; }

  /// <summary>Gets the type that declares the current nested type or generic type parameter.</summary>
  /// <returns>A `System.Type` object representing the enclosing type, if the current type is a nested type; or the generic type definition, if the current type is a type parameter of a generic type; or the type that declares the generic method, if the current type is a type parameter of a generic method; otherwise, `null`.</returns>
  public Type DeclaringType { get; }

  /// <summary>Gets a reference to the default binder, which implements internal rules for selecting the appropriate members to be called by `System.Type.InvokeMember(System.String,System.Reflection.BindingFlags,System.Reflection.Binder,System.Object,System.Object[],System.Reflection.ParameterModifier[],System.Globalization.CultureInfo,System.String[])`.</summary>
  /// <returns>A reference to the default binder used by the system.</returns>
  public static Binder DefaultBinder { get; }

  /// <summary>Gets the fully qualified name of the type, including its namespace but not its assembly.</summary>
  /// <returns>The fully qualified name of the type, including its namespace but not its assembly; or `null` if the current instance represents a generic type parameter, an array type, pointer type, or `byref` type based on a type parameter, or a generic type that is not a generic type definition but contains unresolved type parameters.</returns>
  public string FullName { get; }

  /// <summary>Gets a combination of `System.Reflection.GenericParameterAttributes` flags that describe the covariance and special constraints of the current generic type parameter.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Type` object is not a generic type parameter. That is, the `System.Type.IsGenericParameter` property returns `false`.</exception>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class.</exception>
  /// <returns>A bitwise combination of `System.Reflection.GenericParameterAttributes` values that describes the covariance and special constraints of the current generic type parameter.</returns>
  public GenericParameterAttributes GenericParameterAttributes { get; }

  /// <summary>Gets the position of the type parameter in the type parameter list of the generic type or method that declared the parameter, when the `System.Type` object represents a type parameter of a generic type or a generic method.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type does not represent a type parameter. That is, `System.Type.IsGenericParameter` returns `false`.</exception>
  /// <returns>The position of a type parameter in the type parameter list of the generic type or method that defines the parameter. Position numbers begin at 0.</returns>
  public int GenericParameterPosition { get; }

  /// <summary>Gets an array of the generic type arguments for this type.</summary>
  /// <returns>An array of the generic type arguments for this type.</returns>
  public Type[] GenericTypeArguments { get; }

  /// <summary>Gets the GUID associated with the `System.Type`.</summary>
  /// <returns>The GUID associated with the `System.Type`.</returns>
  public Guid GUID { get; }

  /// <summary>Gets a value indicating whether the current `System.Type` encompasses or refers to another type; that is, whether the current `System.Type` is an array, a pointer, or is passed by reference.</summary>
  /// <returns>`true` if the `System.Type` is an array, a pointer, or is passed by reference; otherwise, `false`.</returns>
  public bool HasElementType { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is abstract and must be overridden.</summary>
  /// <returns>`true` if the `System.Type` is abstract; otherwise, `false`.</returns>
  public bool IsAbstract { get; }

  /// <summary>Gets a value indicating whether the string format attribute `AnsiClass` is selected for the `System.Type`.</summary>
  /// <returns>`true` if the string format attribute `AnsiClass` is selected for the `System.Type`; otherwise, `false`.</returns>
  public bool IsAnsiClass { get; }

  /// <summary>Gets a value that indicates whether the type is an array.</summary>
  /// <returns>`true` if the current type is an array; otherwise, `false`.</returns>
  public bool IsArray { get; }

  /// <summary>Gets a value indicating whether the string format attribute `AutoClass` is selected for the `System.Type`.</summary>
  /// <returns>`true` if the string format attribute `AutoClass` is selected for the `System.Type`; otherwise, `false`.</returns>
  public bool IsAutoClass { get; }

  /// <summary>Gets a value indicating whether the fields of the current type are laid out automatically by the common language runtime.</summary>
  /// <returns>`true` if the `System.Type.Attributes` property of the current type includes `System.Reflection.TypeAttributes.AutoLayout`; otherwise, `false`.</returns>
  public bool IsAutoLayout { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is passed by reference.</summary>
  /// <returns>`true` if the `System.Type` is passed by reference; otherwise, `false`.</returns>
  public bool IsByRef { get; }

  /// <summary>Gets a value that indicates whether the type is a byref-like structure.</summary>
  /// <returns>`true` if the `System.Type` is a byref-like structure; otherwise, `false`.</returns>
  public bool IsByRefLike { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is a class or a delegate; that is, not a value type or interface.</summary>
  /// <returns>`true` if the `System.Type` is a class; otherwise, `false`.</returns>
  public bool IsClass { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is a COM object.</summary>
  /// <returns>`true` if the `System.Type` is a COM object; otherwise, `false`.</returns>
  public bool IsCOMObject { get; }

  /// <summary>Gets a value that indicates whether this object represents a constructed generic type. You can create instances of a constructed generic type.</summary>
  /// <returns>`true` if this object represents a constructed generic type; otherwise, `false`.</returns>
  public bool IsConstructedGenericType { get; }

  /// <summary>Gets a value indicating whether the `System.Type` can be hosted in a context.</summary>
  /// <returns>`true` if the `System.Type` can be hosted in a context; otherwise, `false`.</returns>
  public bool IsContextful { get; }

  /// <summary>Gets a value indicating whether the current `System.Type` represents an enumeration.</summary>
  /// <returns>`true` if the current `System.Type` represents an enumeration; otherwise, `false`.</returns>
  public bool IsEnum { get; }

  /// <summary>Gets a value indicating whether the fields of the current type are laid out at explicitly specified offsets.</summary>
  /// <returns>`true` if the `System.Type.Attributes` property of the current type includes `System.Reflection.TypeAttributes.ExplicitLayout`; otherwise, `false`.</returns>
  public bool IsExplicitLayout { get; }

  /// <summary>Gets a value that indicates whether the current `System.Type` is a function pointer.</summary>
  /// <returns>`true` if the current `System.Type` is a function pointer; otherwise, `false`.</returns>
  public bool IsFunctionPointer { get; }

  /// <summary>Gets a value that indicates whether the current `System.Type` represents a type parameter in the definition of a generic method.</summary>
  /// <returns>`true` if the `System.Type` object represents a type parameter of a generic method definition; otherwise, `false`.</returns>
  public bool IsGenericMethodParameter { get; }

  /// <summary>Gets a value indicating whether the current `System.Type` represents a type parameter in the definition of a generic type or method.</summary>
  /// <returns>`true` if the `System.Type` object represents a type parameter of a generic type definition or generic method definition; otherwise, `false`.</returns>
  public bool IsGenericParameter { get; }

  /// <summary>Gets a value indicating whether the current type is a generic type.</summary>
  /// <returns>`true` if the current type is a generic type; otherwise, `false`.</returns>
  public bool IsGenericType { get; }

  /// <summary>Gets a value indicating whether the current `System.Type` represents a generic type definition, from which other generic types can be constructed.</summary>
  /// <returns>`true` if the `System.Type` object represents a generic type definition; otherwise, `false`.</returns>
  public bool IsGenericTypeDefinition { get; }

  /// <summary>Gets a value that indicates whether the current `System.Type` represents a type parameter in the definition of a generic type.</summary>
  /// <returns>`true` if the `System.Type` object represents a type parameter of a generic type definition; otherwise, `false`.</returns>
  public bool IsGenericTypeParameter { get; }

  /// <summary>Gets a value indicating whether the `System.Type` has a `System.Runtime.InteropServices.ComImportAttribute` attribute applied, indicating that it was imported from a COM type library.</summary>
  /// <returns>`true` if the `System.Type` has a `System.Runtime.InteropServices.ComImportAttribute`; otherwise, `false`.</returns>
  public bool IsImport { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is an interface; that is, not a class or a value type.</summary>
  /// <returns>`true` if the `System.Type` is an interface; otherwise, `false`.</returns>
  public bool IsInterface { get; }

  /// <summary>Gets a value indicating whether the fields of the current type are laid out sequentially, in the order that they were defined or emitted to the metadata.</summary>
  /// <returns>`true` if the `System.Type.Attributes` property of the current type includes `System.Reflection.TypeAttributes.SequentialLayout`; otherwise, `false`.</returns>
  public bool IsLayoutSequential { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is marshaled by reference.</summary>
  /// <returns>`true` if the `System.Type` is marshaled by reference; otherwise, `false`.</returns>
  public bool IsMarshalByRef { get; }

  /// <summary>Gets a value indicating whether the current `System.Type` object represents a type whose definition is nested inside the definition of another type.</summary>
  /// <returns>`true` if the `System.Type` is nested inside another type; otherwise, `false`.</returns>
  public bool IsNested { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is nested and visible only within its own assembly.</summary>
  /// <returns>`true` if the `System.Type` is nested and visible only within its own assembly; otherwise, `false`.</returns>
  public bool IsNestedAssembly { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is nested and visible only to classes that belong to both its own family and its own assembly.</summary>
  /// <returns>`true` if the `System.Type` is nested and visible only to classes that belong to both its own family and its own assembly; otherwise, `false`.</returns>
  public bool IsNestedFamANDAssem { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is nested and visible only within its own family.</summary>
  /// <returns>`true` if the `System.Type` is nested and visible only within its own family; otherwise, `false`.</returns>
  public bool IsNestedFamily { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is nested and visible only to classes that belong to either its own family or to its own assembly.</summary>
  /// <returns>`true` if the `System.Type` is nested and visible only to classes that belong to its own family or to its own assembly; otherwise, `false`.</returns>
  public bool IsNestedFamORAssem { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is nested and declared private.</summary>
  /// <returns>`true` if the `System.Type` is nested and declared private; otherwise, `false`.</returns>
  public bool IsNestedPrivate { get; }

  /// <summary>Gets a value indicating whether a class is nested and declared public.</summary>
  /// <returns>`true` if the class is nested and declared public; otherwise, `false`.</returns>
  public bool IsNestedPublic { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is not declared public.</summary>
  /// <returns>`true` if the `System.Type` is not declared public and is not a nested type; otherwise, `false`.</returns>
  public bool IsNotPublic { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is a pointer.</summary>
  /// <returns>`true` if the `System.Type` is a pointer; otherwise, `false`.</returns>
  public bool IsPointer { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is one of the primitive types.</summary>
  /// <returns>`true` if the `System.Type` is one of the primitive types; otherwise, `false`.</returns>
  public bool IsPrimitive { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is declared public.</summary>
  /// <returns>`true` if the `System.Type` is declared public and is not a nested type; otherwise, `false`.</returns>
  public bool IsPublic { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is declared sealed.</summary>
  /// <returns>`true` if the `System.Type` is declared sealed; otherwise, `false`.</returns>
  public bool IsSealed { get; }

  /// <summary>Gets a value that indicates whether the current type is security-critical or security-safe-critical at the current trust level, and therefore can perform critical operations.</summary>
  /// <returns>`true` if the current type is security-critical or security-safe-critical at the current trust level; `false` if it's transparent.</returns>
  public bool IsSecurityCritical { get; }

  /// <summary>Gets a value that indicates whether the current type is security-safe-critical at the current trust level; that is, whether it can perform critical operations and can be accessed by transparent code.</summary>
  /// <returns>`true` if the current type is security-safe-critical at the current trust level; `false` if it's security-critical or transparent.</returns>
  public bool IsSecuritySafeCritical { get; }

  /// <summary>Gets a value that indicates whether the current type is transparent at the current trust level, and therefore cannot perform critical operations.</summary>
  /// <returns>`true` if the type is security-transparent at the current trust level; otherwise, `false`.</returns>
  public bool IsSecurityTransparent { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is binary serializable.</summary>
  /// <returns>`true` if the `System.Type` is binary serializable; otherwise, `false`.</returns>
  public bool IsSerializable { get; }

  /// <summary>Gets a value that indicates whether the type is a signature type.</summary>
  /// <returns>`true` if the `System.Type` is a signature type; otherwise, `false`.</returns>
  public bool IsSignatureType { get; }

  /// <summary>Gets a value indicating whether the type has a name that requires special handling.</summary>
  /// <returns>`true` if the type has a name that requires special handling; otherwise, `false`.</returns>
  public bool IsSpecialName { get; }

  /// <summary>Gets a value that indicates whether the type is an array type that can represent only a single-dimensional array with a zero lower bound.</summary>
  /// <returns>`true` if the current `System.Type` is an array type that can represent only a single-dimensional array with a zero lower bound; otherwise, `false`.</returns>
  public bool IsSZArray { get; }

  /// <summary>Gets a value that indicates whether the type is a type definition.</summary>
  /// <returns>`true` if the current `System.Type` is a type definition; otherwise, `false`.</returns>
  public bool IsTypeDefinition { get; }

  /// <summary>Gets a value indicating whether the string format attribute `UnicodeClass` is selected for the `System.Type`.</summary>
  /// <returns>`true` if the string format attribute `UnicodeClass` is selected for the `System.Type`; otherwise, `false`.</returns>
  public bool IsUnicodeClass { get; }

  /// <summary>Gets a value that indicates whether the current `System.Type` is an unmanaged function pointer.</summary>
  /// <returns>`true` if the current `System.Type` is an unmanaged function pointer; otherwise, `false`.</returns>
  public bool IsUnmanagedFunctionPointer { get; }

  /// <summary>Gets a value indicating whether the `System.Type` is a value type.</summary>
  /// <returns>`true` if the `System.Type` is a value type; otherwise, `false`.</returns>
  public bool IsValueType { get; }

  /// <summary>Gets a value that indicates whether the type is an array type that can represent a multi-dimensional array or an array with an arbitrary lower bound.</summary>
  /// <returns>`true` if the current `System.Type` is an array type that can represent a multi-dimensional array or an array with an arbitrary lower bound; otherwise, `false`.</returns>
  public bool IsVariableBoundArray { get; }

  /// <summary>Gets a value indicating whether the `System.Type` can be accessed by code outside the assembly.</summary>
  /// <returns>`true` if the current `System.Type` is a public type or a public nested type such that all the enclosing types are public; otherwise, `false`.</returns>
  public bool IsVisible { get; }

  /// <summary>Gets a `System.Reflection.MemberTypes` value indicating that this member is a type or a nested type.</summary>
  /// <returns>A `System.Reflection.MemberTypes` value indicating that this member is a type or a nested type.</returns>
  public MemberTypes MemberType { get; }

  /// <summary>Gets the module (the DLL) in which the current `System.Type` is defined.</summary>
  /// <returns>The module in which the current `System.Type` is defined.</returns>
  public Module Module { get; }

  /// <summary>Gets the namespace of the `System.Type`.</summary>
  /// <returns>The namespace of the `System.Type`; `null` if the current instance has no namespace or represents a generic parameter.</returns>
  public string Namespace { get; }

  /// <summary>Gets the class object that was used to obtain this member.</summary>
  /// <returns>The `Type` object through which this `System.Type` object was obtained.</returns>
  public Type ReflectedType { get; }

  /// <summary>Gets a `System.Runtime.InteropServices.StructLayoutAttribute` that describes the layout of the current type.</summary>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class.</exception>
  /// <returns>Gets a `System.Runtime.InteropServices.StructLayoutAttribute` that describes the gross layout features of the current type.</returns>
  public StructLayoutAttribute StructLayoutAttribute { get; }

  /// <summary>Gets the handle for the current `System.Type`.</summary>
  /// <exception cref="T:System.NotSupportedException">The .NET Compact Framework does not currently support this property.</exception>
  /// <returns>The handle for the current `System.Type`.</returns>
  public RuntimeTypeHandle TypeHandle { get; }

  /// <summary>Gets the initializer for the type.</summary>
  /// <returns>An object that contains the name of the class constructor for the `System.Type`.</returns>
  public ConstructorInfo TypeInitializer { get; }

  /// <summary>Indicates the type provided by the common language runtime that represents this type.</summary>
  /// <returns>The underlying system type for the `System.Type`.</returns>
  public Type UnderlyingSystemType { get; }

  /// <summary>Determines if the underlying system type of the current `System.Type` object is the same as the underlying system type of the specified `System.Object`.</summary>
  /// <param name="o">The object whose underlying system type is to be compared with the underlying system type of the current `System.Type`. For the comparison to succeed, `o` must be able to be cast or converted to an object of type `System.Type`.</param>
  /// <returns>`true` if the underlying system type of `o` is the same as the underlying system type of the current `System.Type`; otherwise, `false`. This method also returns `false` if: - `o` is `null`. - `o` cannot be cast or converted to a `System.Type` object.</returns>
  public bool Equals(object o);

  /// <summary>Determines if the underlying system type of the current `System.Type` is the same as the underlying system type of the specified `System.Type`.</summary>
  /// <param name="o">The object whose underlying system type is to be compared with the underlying system type of the current `System.Type`.</param>
  /// <returns>`true` if the underlying system type of `o` is the same as the underlying system type of the current `System.Type`; otherwise, `false`.</returns>
  public bool Equals(Type o);

  /// <summary>Returns an array of `System.Type` objects representing a filtered list of interfaces implemented or inherited by the current `System.Type`.</summary>
  /// <param name="filter">The delegate that compares the interfaces against `filterCriteria`.</param>
  /// <param name="filterCriteria">The search criteria that determines whether an interface should be included in the returned array.</param>
  /// <exception cref="T:System.ArgumentNullException">`filter` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A static initializer is invoked and throws an exception.</exception>
  /// <returns>An array of `System.Type` objects representing a filtered list of the interfaces implemented or inherited by the current `System.Type`, or an empty array if no interfaces matching the filter are implemented or inherited by the current `System.Type`.</returns>
  public Type[] FindInterfaces(TypeFilter filter, object filterCriteria);

  /// <summary>Returns a filtered array of `System.Reflection.MemberInfo` objects of the specified member type.</summary>
  /// <param name="memberType">A bitwise combination of the enumeration values that indicates the type of member to search for.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <param name="filter">The delegate that does the comparisons, returning `true` if the member currently being inspected matches the `filterCriteria` and `false` otherwise.</param>
  /// <param name="filterCriteria">The search criteria that determines whether a member is returned in the array of `MemberInfo` objects. The fields of `FieldAttributes`, `MethodAttributes`, and `MethodImplAttributes` can be used in conjunction with the `FilterAttribute` delegate supplied by this class.</param>
  /// <exception cref="T:System.ArgumentNullException">`filter` is `null`.</exception>
  /// <returns>A filtered array of `System.Reflection.MemberInfo` objects of the specified member type. -or- An empty array if the current `System.Type` does not have members of type `memberType` that match the filter criteria.</returns>
  public MemberInfo[] FindMembers(MemberTypes memberType, BindingFlags bindingAttr, MemberFilter filter, object filterCriteria);

  /// <summary>Gets the number of dimensions in an array.</summary>
  /// <exception cref="T:System.NotSupportedException">The functionality of this method is unsupported in the base class and must be implemented in a derived class instead.</exception>
  /// <exception cref="T:System.ArgumentException">The current type is not an array.</exception>
  /// <returns>An integer that contains the number of dimensions in the current type.</returns>
  public int GetArrayRank();

  /// <summary>Searches for a constructor whose parameters match the specified argument types and modifiers, using the specified binding constraints and the specified calling convention.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (`Nothing` in Visual Basic), to use the `System.Type.DefaultBinder`.</param>
  /// <param name="callConvention">The object that specifies the set of rules to use regarding the order and layout of arguments, how the return value is passed, what registers are used for arguments, and the stack is cleaned up.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the constructor to get. -or- An empty array of the type `System.Type` (that is, Type[] types = new Type[0]) to get a constructor that takes no parameters.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `types` array. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.ArgumentNullException">`types` is `null`. -or- One of the elements in `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional. -or- `modifiers` is multidimensional. -or- `types` and `modifiers` do not have the same length.</exception>
  /// <returns>An object representing the constructor that matches the specified requirements, if found; otherwise, `null`.</returns>
  public ConstructorInfo GetConstructor(BindingFlags bindingAttr, Binder binder, CallingConventions callConvention, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Searches for a constructor whose parameters match the specified argument types and modifiers, using the specified binding constraints.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (`Nothing` in Visual Basic), to use the `System.Type.DefaultBinder`.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the constructor to get. -or- An empty array of the type `System.Type` (that is, Type[] types = new Type[0]) to get a constructor that takes no parameters. -or- `System.Type.EmptyTypes`.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the parameter type array. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.ArgumentNullException">`types` is `null`. -or- One of the elements in `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional. -or- `modifiers` is multidimensional. -or- `types` and `modifiers` do not have the same length.</exception>
  /// <returns>A `System.Reflection.ConstructorInfo` object representing the constructor that matches the specified requirements, if found; otherwise, `null`.</returns>
  public ConstructorInfo GetConstructor(BindingFlags bindingAttr, Binder binder, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Searches for a constructor whose parameters match the specified argument types, using the specified binding constraints.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- Default to return `null`.</param>
  /// <param name="types">An array of Type objects representing the number, order, and type of the parameters for the constructor to get. -or- An empty array of the type `System.Type` (that is, Type[] types = Array.Empty{Type}()) to get a constructor that takes no parameters. -or- `System.Type.EmptyTypes`.</param>
  /// <returns>A `System.Reflection.ConstructorInfo` object representing the constructor that matches the specified requirements, if found; otherwise, `null`.</returns>
  public ConstructorInfo GetConstructor(BindingFlags bindingAttr, Type[] types);

  /// <summary>Searches for a public instance constructor whose parameters match the types in the specified array.</summary>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the desired constructor. -or- An empty array of `System.Type` objects, to get a constructor that takes no parameters. Such an empty array is provided by the `static` field `System.Type.EmptyTypes`.</param>
  /// <exception cref="T:System.ArgumentNullException">`types` is `null`. -or- One of the elements in `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional.</exception>
  /// <returns>An object representing the public instance constructor whose parameters match the types in the parameter type array, if found; otherwise, `null`.</returns>
  public ConstructorInfo GetConstructor(Type[] types);

  /// <summary>Returns all the public constructors defined for the current `System.Type`.</summary>
  /// <returns>An array of `System.Reflection.ConstructorInfo` objects representing all the public instance constructors defined for the current `System.Type`, but not including the type initializer (static constructor). If no public instance constructors are defined for the current `System.Type`, or if the current `System.Type` represents a type parameter in the definition of a generic type or generic method, an empty array of type `System.Reflection.ConstructorInfo` is returned.</returns>
  public ConstructorInfo[] GetConstructors();

  /// <summary>When overridden in a derived class, searches for the constructors defined for the current `System.Type`, using the specified `BindingFlags`.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return an empty array.</param>
  /// <returns>An array of `System.Reflection.ConstructorInfo` objects representing all constructors defined for the current `System.Type` that match the specified binding constraints, including the type initializer if it's defined. Returns an empty array of type `System.Reflection.ConstructorInfo` if no constructors are defined for the current `System.Type`, if none of the defined constructors match the binding constraints, or if the current `System.Type` represents a type parameter in the definition of a generic type or generic method.</returns>
  public ConstructorInfo[] GetConstructors(BindingFlags bindingAttr);

  /// <summary>Searches for the members defined for the current `System.Type` whose `System.Reflection.DefaultMemberAttribute` is set.</summary>
  /// <returns>An array of `System.Reflection.MemberInfo` objects representing all default members of the current `System.Type`. -or- An empty array of type `System.Reflection.MemberInfo`, if the current `System.Type` does not have default members.</returns>
  public MemberInfo[] GetDefaultMembers();

  /// <summary>When overridden in a derived class, returns the `System.Type` of the object encompassed or referred to by the current array, pointer or reference type.</summary>
  /// <returns>The `System.Type` of the object encompassed or referred to by the current array, pointer, or reference type, or `null` if the current `System.Type` is not an array or a pointer, or is not passed by reference, or represents a generic type or a type parameter in the definition of a generic type or generic method.</returns>
  public Type GetElementType();

  /// <summary>Returns the name of the constant that has the specified value, for the current enumeration type.</summary>
  /// <param name="value">The value whose name is to be retrieved.</param>
  /// <exception cref="T:System.ArgumentException">The current type is not an enumeration. -or- `value` is neither of the current type nor does it have the same underlying type as the current type.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <returns>The name of the member of the current enumeration type that has the specified value, or `null` if no such constant is found.</returns>
  public string GetEnumName(object value);

  /// <summary>Returns the names of the members of the current enumeration type.</summary>
  /// <exception cref="T:System.ArgumentException">The current type is not an enumeration.</exception>
  /// <returns>An array that contains the names of the members of the enumeration.</returns>
  public string[] GetEnumNames();

  /// <summary>Returns the underlying type of the current enumeration type.</summary>
  /// <exception cref="T:System.ArgumentException">The current type is not an enumeration. -or- The enumeration type is not valid, because it contains more than one instance field.</exception>
  /// <returns>The underlying type of the current enumeration.</returns>
  public Type GetEnumUnderlyingType();

  /// <summary>Call `GetNullableUnderlyingType()` to obtain a `Type` value.</summary>
  public Type GetNullableUnderlyingType();

  /// <summary>Returns an array of the values of the constants in the current enumeration type.</summary>
  /// <exception cref="T:System.ArgumentException">The current type is not an enumeration.</exception>
  /// <returns>An array that contains the values. The elements of the array are sorted by the binary values (that is, the unsigned values) of the enumeration constants.</returns>
  public Array GetEnumValues();

  /// <summary>Retrieves an array of the values of the underlying type constants of this enumeration type.</summary>
  /// <exception cref="T:System.ArgumentException">This type is not an enumeration type.</exception>
  /// <returns>An array that contains the values of the underlying type constants in this enumeration type.</returns>
  public Array GetEnumValuesAsUnderlyingType();

  /// <summary>Returns the `System.Reflection.EventInfo` object representing the specified public event.</summary>
  /// <param name="name">The string containing the name of an event that is declared or inherited by the current `System.Type`.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The object representing the specified public event that is declared or inherited by the current `System.Type`, if found; otherwise, `null`.</returns>
  public EventInfo GetEvent(string name);

  /// <summary>When overridden in a derived class, returns the `System.Reflection.EventInfo` object representing the specified event, using the specified binding constraints.</summary>
  /// <param name="name">The name of an event that is declared or inherited by the current `System.Type`.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The object representing the specified event that is declared or inherited by the current `System.Type`, if found; otherwise, `null`.</returns>
  public EventInfo GetEvent(string name, BindingFlags bindingAttr);

  /// <summary>Returns all the public events that are declared or inherited by the current `System.Type`.</summary>
  /// <returns>An array of `System.Reflection.EventInfo` objects representing all the public events which are declared or inherited by the current `System.Type`. -or- An empty array of type `System.Reflection.EventInfo`, if the current `System.Type` does not have public events.</returns>
  public EventInfo[] GetEvents();

  /// <summary>When overridden in a derived class, searches for events that are declared or inherited by the current `System.Type`, using the specified binding constraints.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return an empty array.</param>
  /// <returns>An array of `System.Reflection.EventInfo` objects representing all events that are declared or inherited by the current `System.Type` that match the specified binding constraints. -or- An empty array of type `System.Reflection.EventInfo`, if the current `System.Type` does not have events, or if none of the events match the binding constraints.</returns>
  public EventInfo[] GetEvents(BindingFlags bindingAttr);

  /// <summary>Searches for the public field with the specified name.</summary>
  /// <param name="name">The string containing the name of the data field to get.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">This `System.Type` object is a `System.Reflection.Emit.TypeBuilder` whose `System.Reflection.Emit.TypeBuilder.CreateType` method has not yet been called.</exception>
  /// <returns>An object representing the public field with the specified name, if found; otherwise, `null`.</returns>
  public FieldInfo GetField(string name);

  /// <summary>Searches for the specified field, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the data field to get.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object representing the field that matches the specified requirements, if found; otherwise, `null`.</returns>
  public FieldInfo GetField(string name, BindingFlags bindingAttr);

  /// <summary>Returns all the public fields of the current `System.Type`.</summary>
  /// <returns>An array of `System.Reflection.FieldInfo` objects representing all the public fields defined for the current `System.Type`. -or- An empty array of type `System.Reflection.FieldInfo`, if no public fields are defined for the current `System.Type`.</returns>
  public FieldInfo[] GetFields();

  /// <summary>When overridden in a derived class, searches for the fields defined for the current `System.Type`, using the specified binding constraints.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return an empty array.</param>
  /// <returns>An array of `System.Reflection.FieldInfo` objects representing all fields defined for the current `System.Type` that match the specified binding constraints. -or- An empty array of type `System.Reflection.FieldInfo`, if no fields are defined for the current `System.Type`, or if none of the defined fields match the binding constraints.</returns>
  public FieldInfo[] GetFields(BindingFlags bindingAttr);

  /// <summary>When overridden in a derived class, returns the calling conventions of the current function pointer `System.Type`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type is not a function pointer. That is, the `System.Type.IsFunctionPointer` property returns `false`.</exception>
  /// <returns>An array of `System.Type` objects representing all the calling conventions for the current function pointer `System.Type`. -or- An empty array of type `System.Type`, if no calling conventions are defined for the current function pointer `System.Type`. -or- An empty array of type `System.Type`, if the current function pointer `System.Type` is not a modified `System.Type`. A modified `System.Type` is obtained from `System.Reflection.FieldInfo.GetModifiedFieldType`, `System.Reflection.PropertyInfo.GetModifiedPropertyType`, or `System.Reflection.ParameterInfo.GetModifiedParameterType`.</returns>
  public Type[] GetFunctionPointerCallingConventions();

  /// <summary>When overridden in a derived class, returns the parameter types of the current function pointer `System.Type`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type is not a function pointer. That is, the `System.Type.IsFunctionPointer` property returns `false`.</exception>
  /// <returns>An array of `System.Type` objects representing all the parameter types for the current function pointer `System.Type`. -or- An empty array of type `System.Type`, if no parameters are defined for the current function pointer `System.Type`.</returns>
  public Type[] GetFunctionPointerParameterTypes();

  /// <summary>When overridden in a derived class, returns the return type of the current function pointer `System.Type`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type is not a function pointer. That is, the `System.Type.IsFunctionPointer` property returns `false`.</exception>
  /// <returns>A `System.Type` object representing the return type for the current function pointer `System.Type`.</returns>
  public Type GetFunctionPointerReturnType();

  /// <summary>Returns an array of `System.Type` objects that represent the type arguments of a closed generic type or the type parameters of a generic type definition.</summary>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class. Derived classes must provide an implementation.</exception>
  /// <returns>An array of `System.Type` objects that represent the type arguments of a generic type. Returns an empty array if the current type is not a generic type.</returns>
  public Type[] GetGenericArguments();

  /// <summary>Returns an array of `System.Type` objects that represent the constraints on the current generic type parameter.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Type` object is not a generic type parameter. That is, the `System.Type.IsGenericParameter` property returns `false`.</exception>
  /// <returns>An array of `System.Type` objects that represent the constraints on the current generic type parameter.</returns>
  public Type[] GetGenericParameterConstraints();

  /// <summary>Returns a `System.Type` object that represents a generic type definition from which the current generic type can be constructed.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type is not a generic type. That is, `System.Type.IsGenericType` returns `false`.</exception>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class. Derived classes must provide an implementation.</exception>
  /// <returns>A `System.Type` object representing a generic type from which the current type can be constructed.</returns>
  public Type GetGenericTypeDefinition();

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Searches for the interface with the specified name.</summary>
  /// <param name="name">The string containing the name of the interface to get. For generic interfaces, this is the mangled name.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">The current `System.Type` represents a type that implements the same generic interface with different type arguments.</exception>
  /// <returns>An object representing the interface with the specified name, implemented or inherited by the current `System.Type`, if found; otherwise, `null`.</returns>
  public Type GetInterface(string name);

  /// <summary>When overridden in a derived class, searches for the specified interface, specifying whether to do a case-insensitive search for the interface name.</summary>
  /// <param name="name">The string containing the name of the interface to get. For generic interfaces, this is the mangled name.</param>
  /// <param name="ignoreCase">`true` to ignore the case of that part of `name` that specifies the simple interface name (the part that specifies the namespace must be correctly cased). -or- `false` to perform a case-sensitive search for all parts of `name`.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">The current `System.Type` represents a type that implements the same generic interface with different type arguments.</exception>
  /// <returns>An object representing the interface with the specified name, implemented or inherited by the current `System.Type`, if found; otherwise, `null`.</returns>
  public Type GetInterface(string name, bool ignoreCase);

  /// <summary>Returns an interface mapping for the specified interface type.</summary>
  /// <param name="interfaceType">The interface type to retrieve a mapping for.</param>
  /// <exception cref="T:System.ArgumentException">`interfaceType` is not implemented by the current type. -or- The `interfaceType` argument does not refer to an interface. -or- The current instance or `interfaceType` argument is an open generic type; that is, the `System.Type.ContainsGenericParameters` property returns `true`. -or- `interfaceType` is a generic interface, and the current type is an array type.</exception>
  /// <exception cref="T:System.ArgumentNullException">`interfaceType` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Type` represents a generic type parameter; that is, `System.Type.IsGenericParameter` is `true`.</exception>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class. Derived classes must provide an implementation.</exception>
  /// <returns>An object that represents the interface mapping for `interfaceType`.</returns>
  public InterfaceMapping GetInterfaceMap(Type interfaceType);

  /// <summary>When overridden in a derived class, gets all the interfaces implemented or inherited by the current `System.Type`.</summary>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A static initializer is invoked and throws an exception.</exception>
  /// <returns>An array of `System.Type` objects representing all the interfaces implemented or inherited by the current `System.Type`. -or- An empty array of type `System.Type`, if no interfaces are implemented or inherited by the current `System.Type`.</returns>
  public Type[] GetInterfaces();

  /// <summary>Searches for the public members with the specified name.</summary>
  /// <param name="name">The string containing the name of the public members to get.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An array of `System.Reflection.MemberInfo` objects representing the public members with the specified name, if found; otherwise, an empty array.</returns>
  public MemberInfo[] GetMember(string name);

  /// <summary>Searches for the specified members, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the members to get.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return an empty array.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An array of `System.Reflection.MemberInfo` objects representing the public members with the specified name, if found; otherwise, an empty array.</returns>
  public MemberInfo[] GetMember(string name, BindingFlags bindingAttr);

  /// <summary>Searches for the specified members of the specified member type, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the members to get.</param>
  /// <param name="type">The value to search for.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return an empty array.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">A derived class must provide an implementation.</exception>
  /// <returns>An array of `System.Reflection.MemberInfo` objects representing the public members with the specified name, if found; otherwise, an empty array.</returns>
  public MemberInfo[] GetMember(string name, MemberTypes type, BindingFlags bindingAttr);

  /// <summary>Returns all the public members of the current `System.Type`.</summary>
  /// <returns>An array of `System.Reflection.MemberInfo` objects representing all the public members of the current `System.Type`. -or- An empty array of type `System.Reflection.MemberInfo`, if the current `System.Type` does not have public members.</returns>
  public MemberInfo[] GetMembers();

  /// <summary>When overridden in a derived class, searches for the members defined for the current `System.Type`, using the specified binding constraints.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return an empty array.</param>
  /// <returns>An array of `System.Reflection.MemberInfo` objects representing all members defined for the current `System.Type` that match the specified binding constraints. -or- An empty array if no members are defined for the current `System.Type`, or if none of the defined members match the binding constraints.</returns>
  public MemberInfo[] GetMembers(BindingFlags bindingAttr);

  /// <summary>Searches for the `System.Reflection.MemberInfo` on the current `System.Type` that matches the specified `System.Reflection.MemberInfo`.</summary>
  /// <param name="member">The `System.Reflection.MemberInfo` to find on the current `System.Type`.</param>
  /// <exception cref="T:System.ArgumentNullException">`member` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`member` does not match a member on the current `System.Type`.</exception>
  /// <returns>An object representing the member on the current `System.Type` that matches the specified member.</returns>
  public MemberInfo GetMemberWithSameMetadataDefinitionAs(MemberInfo member);

  /// <summary>Searches for the public method with the specified name.</summary>
  /// <param name="name">The string containing the name of the public method to get.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method is found with the specified name.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object that represents the public method with the specified name, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name);

  /// <summary>Searches for the specified method whose parameters match the specified generic parameter count, argument types and modifiers, using the specified binding constraints and the specified calling convention.</summary>
  /// <param name="name">The string containing the name of the public method to get.</param>
  /// <param name="genericParameterCount">The number of generic type parameters of the method.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (`Nothing` in Visual Basic), to use the `System.Type.DefaultBinder`.</param>
  /// <param name="callConvention">The object that specifies the set of rules to use regarding the order and layout of arguments, how the return value is passed, what registers are used for arguments, and how the stack is cleaned up.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `types` array. To be only used when calling through COM interop, and only parameters that are passed by reference are handled. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`. -or- One of the elements in the `types` array is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`genericParameterCount` is negative.</exception>
  /// <returns>An object representing the method that matches the specified generic parameter count, argument types, modifiers, binding constraints and calling convention, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, int genericParameterCount, BindingFlags bindingAttr, Binder binder, CallingConventions callConvention, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Searches for the specified method whose parameters match the specified generic parameter count, argument types and modifiers, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the public method to get.</param>
  /// <param name="genericParameterCount">The number of generic type parameters of the method.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (`Nothing` in Visual Basic), to use the `System.Type.DefaultBinder`.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `types` array. To be only used when calling through COM interop, and only parameters that are passed by reference are handled. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`. -or- One of the elements in the `types` array is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`genericParameterCount` is negative.</exception>
  /// <returns>An object representing the method that matches the specified generic parameter count, argument types, modifiers and binding constraints, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, int genericParameterCount, BindingFlags bindingAttr, Binder binder, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Searches for the specified method whose parameters match the specified generic parameter count and argument types, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the method to get.</param>
  /// <param name="genericParameterCount">The number of generic type parameters of the method.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <returns>An object representing the method that matches the specified generic parameter count, argument types, and binding constraints, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, int genericParameterCount, BindingFlags bindingAttr, Type[] types);

  /// <summary>Searches for the specified public method whose parameters match the specified generic parameter count and argument types.</summary>
  /// <param name="name">The string containing the name of the public method to get.</param>
  /// <param name="genericParameterCount">The number of generic type parameters of the method.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`. -or- One of the elements in the `types` array is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`genericParameterCount` is negative.</exception>
  /// <returns>An object representing the public method whose parameters match the specified generic parameter count and argument types, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, int genericParameterCount, Type[] types);

  /// <summary>Searches for the specified public method whose parameters match the specified generic parameter count, argument types and modifiers.</summary>
  /// <param name="name">The string containing the name of the public method to get.</param>
  /// <param name="genericParameterCount">The number of generic type parameters of the method.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `types` array. To be only used when calling through COM interop, and only parameters that are passed by reference are handled. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`. -or- One of the elements in the `types` array is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`genericParameterCount` is negative.</exception>
  /// <returns>An object representing the public method that matches the specified generic parameter count, argument types and modifiers, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, int genericParameterCount, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Searches for the specified method, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the method to get.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method is found with the specified name and matching the specified binding constraints.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object representing the method that matches the specified requirements, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, BindingFlags bindingAttr);

  /// <summary>Searches for the specified method whose parameters match the specified argument types and modifiers, using the specified binding constraints and the specified calling convention.</summary>
  /// <param name="name">The string containing the name of the method to get.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (`Nothing` in Visual Basic), to use the `System.Type.DefaultBinder`.</param>
  /// <param name="callConvention">The object that specifies the set of rules to use regarding the order and layout of arguments, how the return value is passed, what registers are used for arguments, and how the stack is cleaned up.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `types` array. To be only used when calling through COM interop, and only parameters that are passed by reference are handled. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method is found with the specified name and matching the specified binding constraints.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`. -or- One of the elements in `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional. -or- `modifiers` is multidimensional.</exception>
  /// <returns>An object representing the method that matches the specified requirements, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, BindingFlags bindingAttr, Binder binder, CallingConventions callConvention, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Searches for the specified method whose parameters match the specified argument types and modifiers, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the method to get.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (`Nothing` in Visual Basic), to use the `System.Type.DefaultBinder`.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `types` array. To be only used when calling through COM interop, and only parameters that are passed by reference are handled. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method is found with the specified name and matching the specified binding constraints.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`. -or- One of the elements in `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional. -or- `modifiers` is multidimensional.</exception>
  /// <returns>An object representing the method that matches the specified requirements, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, BindingFlags bindingAttr, Binder binder, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Searches for the specified method whose parameters match the specified argument types, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the method to get.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- Default to return `null`.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <returns>An object representing the method that matches the specified requirements, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, BindingFlags bindingAttr, Type[] types);

  /// <summary>Searches for the specified public method whose parameters match the specified argument types.</summary>
  /// <param name="name">The string containing the name of the public method to get.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method is found with the specified name and specified parameters.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`. -or- One of the elements in `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional.</exception>
  /// <returns>An object representing the public method whose parameters match the specified argument types, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, Type[] types);

  /// <summary>Searches for the specified public method whose parameters match the specified argument types and modifiers.</summary>
  /// <param name="name">The string containing the name of the public method to get.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the method to get. -or- An empty array of `System.Type` objects (as provided by the `System.Type.EmptyTypes` field) to get a method that takes no parameters.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `types` array. To be only used when calling through COM interop, and only parameters that are passed by reference are handled. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method is found with the specified name and specified parameters.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`. -or- One of the elements in `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional. -or- `modifiers` is multidimensional.</exception>
  /// <returns>An object representing the public method that matches the specified requirements, if found; otherwise, `null`.</returns>
  public MethodInfo GetMethod(string name, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Returns all the public methods of the current `System.Type`.</summary>
  /// <returns>An array of `System.Reflection.MethodInfo` objects representing all the public methods defined for the current `System.Type`. -or- An empty array of type `System.Reflection.MethodInfo`, if no public methods are defined for the current `System.Type`.</returns>
  public MethodInfo[] GetMethods();

  /// <summary>When overridden in a derived class, searches for the methods defined for the current `System.Type`, using the specified binding constraints.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return an empty array.</param>
  /// <returns>An array of `System.Reflection.MethodInfo` objects representing all methods defined for the current `System.Type` that match the specified binding constraints. -or- An empty array of type `System.Reflection.MethodInfo`, if no methods are defined for the current `System.Type`, or if none of the defined methods match the binding constraints.</returns>
  public MethodInfo[] GetMethods(BindingFlags bindingAttr);

  /// <summary>Searches for the public nested type with the specified name.</summary>
  /// <param name="name">The string containing the name of the nested type to get.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object representing the public nested type with the specified name, if found; otherwise, `null`.</returns>
  public Type GetNestedType(string name);

  /// <summary>When overridden in a derived class, searches for the specified nested type, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the nested type to get.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object representing the nested type that matches the specified requirements, if found; otherwise, `null`.</returns>
  public Type GetNestedType(string name, BindingFlags bindingAttr);

  /// <summary>Returns the public types nested in the current `System.Type`.</summary>
  /// <returns>An array of `System.Type` objects representing the public types nested in the current `System.Type` (the search is not recursive), or an empty array of type `System.Type` if no public types are nested in the current `System.Type`.</returns>
  public Type[] GetNestedTypes();

  /// <summary>When overridden in a derived class, searches for the types nested in the current `System.Type`, using the specified binding constraints.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <returns>An array of `System.Type` objects representing all the types nested in the current `System.Type` that match the specified binding constraints (the search is not recursive), or an empty array of type `System.Type`, if no nested types are found that match the binding constraints.</returns>
  public Type[] GetNestedTypes(BindingFlags bindingAttr);

  /// <summary>When overridden in a derived class, returns the optional custom modifiers of the current `System.Type`.</summary>
  /// <returns>An array of `System.Type` objects that identify the optional custom modifiers of the current `System.Type`. -or- An empty array of type `System.Type`, if the current `System.Type` has no custom modifiers. -or- An empty array of type `System.Type`, if the current `System.Type` is not a modified `System.Type`. A modified `System.Type` is obtained from `System.Reflection.FieldInfo.GetModifiedFieldType`, `System.Reflection.PropertyInfo.GetModifiedPropertyType`, or `System.Reflection.ParameterInfo.GetModifiedParameterType`.</returns>
  public Type[] GetOptionalCustomModifiers();

  /// <summary>Returns all the public properties of the current `System.Type`.</summary>
  /// <returns>An array of `System.Reflection.PropertyInfo` objects representing all public properties of the current `System.Type`. -or- An empty array of type `System.Reflection.PropertyInfo`, if the current `System.Type` does not have public properties.</returns>
  public PropertyInfo[] GetProperties();

  /// <summary>When overridden in a derived class, searches for the properties of the current `System.Type`, using the specified binding constraints.</summary>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return an empty array.</param>
  /// <returns>An array of objects representing all properties of the current `System.Type` that match the specified binding constraints. -or- An empty array of type `System.Reflection.PropertyInfo`, if the current `System.Type` does not have properties, or if none of the properties match the binding constraints.</returns>
  public PropertyInfo[] GetProperties(BindingFlags bindingAttr);

  /// <summary>Searches for the public property with the specified name.</summary>
  /// <param name="name">The string containing the name of the public property to get.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one property is found with the specified name.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object representing the public property with the specified name, if found; otherwise, `null`.</returns>
  public PropertyInfo GetProperty(string name);

  /// <summary>Searches for the specified property, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the property to get.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one property is found with the specified name and matching the specified binding constraints.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object representing the property that matches the specified requirements, if found; otherwise, `null`.</returns>
  public PropertyInfo GetProperty(string name, BindingFlags bindingAttr);

  /// <summary>Searches for the specified property whose parameters match the specified argument types and modifiers, using the specified binding constraints.</summary>
  /// <param name="name">The string containing the name of the property to get.</param>
  /// <param name="bindingAttr">A bitwise combination of the enumeration values that specify how the search is conducted. -or- `System.Reflection.BindingFlags.Default` to return `null`.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (`Nothing` in Visual Basic), to use the `System.Type.DefaultBinder`.</param>
  /// <param name="returnType">The return type of the property.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the indexed property to get. -or- An empty array of the type `System.Type` (that is, Type[] types = new Type[0]) to get a property that is not indexed.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `types` array. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one property is found with the specified name and matching the specified binding constraints.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional. -or- `modifiers` is multidimensional. -or- `types` and `modifiers` do not have the same length.</exception>
  /// <exception cref="T:System.NullReferenceException">An element of `types` is `null`.</exception>
  /// <returns>An object representing the property that matches the specified requirements, if found; otherwise, `null`.</returns>
  public PropertyInfo GetProperty(string name, BindingFlags bindingAttr, Binder binder, Type returnType, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Searches for the public property with the specified name and return type.</summary>
  /// <param name="name">The string containing the name of the public property to get.</param>
  /// <param name="returnType">The return type of the property.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one property is found with the specified name.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`, or `returnType` is `null`.</exception>
  /// <returns>An object representing the public property with the specified name, if found; otherwise, `null`.</returns>
  public PropertyInfo GetProperty(string name, Type returnType);

  /// <summary>Searches for the specified public property whose parameters match the specified argument types.</summary>
  /// <param name="name">The string containing the name of the public property to get.</param>
  /// <param name="returnType">The return type of the property.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the indexed property to get. -or- An empty array of the type `System.Type` (that is, Type[] types = new Type[0]) to get a property that is not indexed.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one property is found with the specified name and matching the specified argument types.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional.</exception>
  /// <exception cref="T:System.NullReferenceException">An element of `types` is `null`.</exception>
  /// <returns>An object representing the public property whose parameters match the specified argument types, if found; otherwise, `null`.</returns>
  public PropertyInfo GetProperty(string name, Type returnType, Type[] types);

  /// <summary>Searches for the specified public property whose parameters match the specified argument types and modifiers.</summary>
  /// <param name="name">The string containing the name of the public property to get.</param>
  /// <param name="returnType">The return type of the property.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the indexed property to get. -or- An empty array of the type `System.Type` (that is, Type[] types = new Type[0]) to get a property that is not indexed.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `types` array. The default binder does not process this parameter.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one property is found with the specified name and matching the specified argument types and modifiers.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional. -or- `modifiers` is multidimensional. -or- `types` and `modifiers` do not have the same length.</exception>
  /// <exception cref="T:System.NullReferenceException">An element of `types` is `null`.</exception>
  /// <returns>An object representing the public property that matches the specified requirements, if found; otherwise, `null`.</returns>
  public PropertyInfo GetProperty(string name, Type returnType, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Searches for the specified public property whose parameters match the specified argument types.</summary>
  /// <param name="name">The string containing the name of the public property to get.</param>
  /// <param name="types">An array of `System.Type` objects representing the number, order, and type of the parameters for the indexed property to get. -or- An empty array of the type `System.Type` (that is, Type[] types = new Type[0]) to get a property that is not indexed.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one property is found with the specified name and matching the specified argument types.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `types` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`types` is multidimensional.</exception>
  /// <exception cref="T:System.NullReferenceException">An element of `types` is `null`.</exception>
  /// <returns>An object representing the public property whose parameters match the specified argument types, if found; otherwise, `null`.</returns>
  public PropertyInfo GetProperty(string name, Type[] types);

  /// <summary>When overridden in a derived class, returns the required custom modifiers of the current `System.Type`.</summary>
  /// <returns>An array of `System.Type` objects that identify the required custom modifiers of the current `System.Type`. -or- An empty array of type `System.Type`, if the current `System.Type` has no custom modifiers. -or- An empty array of type `System.Type`, if the current `System.Type` is not a modified `System.Type`. A modified `System.Type` is obtained from `System.Reflection.FieldInfo.GetModifiedFieldType`, `System.Reflection.PropertyInfo.GetModifiedPropertyType`, or `System.Reflection.ParameterInfo.GetModifiedParameterType`.</returns>
  public Type[] GetRequiredCustomModifiers();

  /// <summary>Gets the current `System.Type`.</summary>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <returns>The current `System.Type`.</returns>
  public Type GetType();

  /// <summary>Gets the `System.Type` with the specified name, performing a case-sensitive search.</summary>
  /// <param name="typeName">The assembly-qualified name of the type to get. See `System.Type.AssemblyQualifiedName`. If the type is in the currently executing assembly or in mscorlib.dll/System.Private.CoreLib.dll, it's sufficient to supply the type name qualified by its namespace.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <exception cref="T:System.ArgumentException">`typeName` represents a generic type that has a pointer type, a `ByRef` type, or `System.Void` as one of its type arguments. -or- `typeName` represents a generic type that has an incorrect number of type arguments. -or- `typeName` represents a generic type, and one of its type arguments does not satisfy the constraints for the corresponding type parameter.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` represents an invalid type, for example, an array of `System.TypedReference`.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly or one of its dependencies was found, but could not be loaded. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.IO.IOException`, instead.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly is not valid for the currently loaded runtime.</exception>
  /// <returns>The type with the specified name, if found; otherwise, `null`.</returns>
  public static Type GetType(string typeName);

  /// <summary>Gets the `System.Type` with the specified name, performing a case-sensitive search and specifying whether to throw an exception if the type is not found.</summary>
  /// <param name="typeName">The assembly-qualified name of the type to get. See `System.Type.AssemblyQualifiedName`. If the type is in the currently executing assembly or in mscorlib.dll/System.Private.CoreLib.dll, it's sufficient to supply the type name qualified by its namespace.</param>
  /// <param name="throwOnError">`true` to throw an exception if the type cannot be found; `false` to return `null`. Specifying `false` also suppresses some other exception conditions, but not all of them. See the Exceptions section.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <exception cref="T:System.TypeLoadException">`throwOnError` is `true` and the type is not found. -or- `throwOnError` is `true` and `typeName` contains invalid characters, such as an embedded tab. -or- `throwOnError` is `true` and `typeName` is an empty string. -or- `throwOnError` is `true` and `typeName` represents an array type with an invalid size. -or- `typeName` represents an array of `System.TypedReference`.</exception>
  /// <exception cref="T:System.ArgumentException">`throwOnError` is `true` and `typeName` contains invalid syntax. For example, "MyType[,*,]". -or- `typeName` represents a generic type that has a pointer type, a `ByRef` type, or `System.Void` as one of its type arguments. -or- `typeName` represents a generic type that has an incorrect number of type arguments. -or- `typeName` represents a generic type, and one of its type arguments does not satisfy the constraints for the corresponding type parameter.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`throwOnError` is `true` and the assembly or one of its dependencies was not found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly or one of its dependencies was found, but could not be loaded. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.IO.IOException`, instead.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly or one of its dependencies is not valid for the currently loaded runtime.</exception>
  /// <returns>The type with the specified name. If the type is not found, the `throwOnError` parameter specifies whether `null` is returned or an exception is thrown. In some cases, an exception is thrown regardless of the value of `throwOnError`. See the Exceptions section.</returns>
  public static Type GetType(string typeName, bool throwOnError);

  /// <summary>Gets the `System.Type` with the specified name, specifying whether to throw an exception if the type is not found and whether to perform a case-sensitive search.</summary>
  /// <param name="typeName">The assembly-qualified name of the type to get. See `System.Type.AssemblyQualifiedName`. If the type is in the currently executing assembly or in mscorlib.dll/System.Private.CoreLib.dll, it's sufficient to supply the type name qualified by its namespace.</param>
  /// <param name="throwOnError">`true` to throw an exception if the type cannot be found; `false` to return `null`. Specifying `false` also suppresses some other exception conditions, but not all of them. See the Exceptions section.</param>
  /// <param name="ignoreCase">`true` to perform a case-insensitive search for `typeName`, `false` to perform a case-sensitive search for `typeName`.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <exception cref="T:System.TypeLoadException">`throwOnError` is `true` and the type is not found. -or- `throwOnError` is `true` and `typeName` contains invalid characters, such as an embedded tab. -or- `throwOnError` is `true` and `typeName` is an empty string. -or- `throwOnError` is `true` and `typeName` represents an array type with an invalid size. -or- `typeName` represents an array of `System.TypedReference`.</exception>
  /// <exception cref="T:System.ArgumentException">`throwOnError` is `true` and `typeName` contains invalid syntax. For example, "MyType[,*,]". -or- `typeName` represents a generic type that has a pointer type, a `ByRef` type, or `System.Void` as one of its type arguments. -or- `typeName` represents a generic type that has an incorrect number of type arguments. -or- `typeName` represents a generic type, and one of its type arguments does not satisfy the constraints for the corresponding type parameter.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`throwOnError` is `true` and the assembly or one of its dependencies was not found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly or one of its dependencies was found, but could not be loaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly is not valid for the currently loaded runtime.</exception>
  /// <returns>The type with the specified name. If the type is not found, the `throwOnError` parameter specifies whether `null` is returned or an exception is thrown. In some cases, an exception is thrown regardless of the value of `throwOnError`. See the Exceptions section.</returns>
  public static Type GetType(string typeName, bool throwOnError, bool ignoreCase);

  /// <summary>Gets the type with the specified name, optionally providing custom methods to resolve the assembly and the type.</summary>
  /// <param name="typeName">The name of the type to get. If the `typeResolver` parameter is provided, the type name can be any string that `typeResolver` is capable of resolving. If the `assemblyResolver` parameter is provided or if standard type resolution is used, `typeName` must be an assembly-qualified name (see `System.Type.AssemblyQualifiedName`), unless the type is in the currently executing assembly or in mscorlib.dll/System.Private.CoreLib.dll, in which case it's sufficient to supply the type name qualified by its namespace.</param>
  /// <param name="assemblyResolver">A method that locates and returns the assembly that is specified in `typeName`. The assembly name is passed to `assemblyResolver` as an `System.Reflection.AssemblyName` object. If `typeName` does not contain the name of an assembly, `assemblyResolver` is not called. If `assemblyResolver` is not supplied, standard assembly resolution is performed. Caution: Don't pass methods from unknown or untrusted callers. Doing so could result in elevation of privilege for malicious code. Use only methods that you provide or that you are familiar with.</param>
  /// <param name="typeResolver">A method that locates and returns the type that is specified by `typeName` from the assembly that is returned by `assemblyResolver` or by standard assembly resolution. If no assembly is provided, the `typeResolver` method can provide one. The method also takes a parameter that specifies whether to perform a case-insensitive search; `false` is passed to that parameter. Caution: Don't pass methods from unknown or untrusted callers.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <exception cref="T:System.ArgumentException">An error occurs when `typeName` is parsed into a type name and an assembly name (for example, when the simple type name includes an unescaped special character). -or- `typeName` represents a generic type that has a pointer type, a `ByRef` type, or `System.Void` as one of its type arguments. -or- `typeName` represents a generic type that has an incorrect number of type arguments. -or- `typeName` represents a generic type, and one of its type arguments does not satisfy the constraints for the corresponding type parameter.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` represents an invalid type, for example, an array of `System.TypedReference`.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly or one of its dependencies was found, but could not be loaded. -or- `typeName` contains an invalid assembly name. -or- `typeName` is a valid assembly name without a type name.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly or one of its dependencies is not valid for the currently loaded runtime.</exception>
  /// <returns>The type with the specified name, or `null` if the type is not found.</returns>
  public static Type GetType(string typeName, Func<AssemblyName,Assembly> assemblyResolver, Func<Assembly,string,bool,Type> typeResolver);

  /// <summary>Gets the type with the specified name, specifying whether to throw an exception if the type is not found, and optionally providing custom methods to resolve the assembly and the type.</summary>
  /// <param name="typeName">The name of the type to get. If the `typeResolver` parameter is provided, the type name can be any string that `typeResolver` is capable of resolving. If the `assemblyResolver` parameter is provided or if standard type resolution is used, `typeName` must be an assembly-qualified name (see `System.Type.AssemblyQualifiedName`), unless the type is in the currently executing assembly or in mscorlib.dll/System.Private.CoreLib.dll, in which case it's sufficient to supply the type name qualified by its namespace.</param>
  /// <param name="assemblyResolver">A method that locates and returns the assembly that is specified in `typeName`. The assembly name is passed to `assemblyResolver` as an `System.Reflection.AssemblyName` object. If `typeName` does not contain the name of an assembly, `assemblyResolver` is not called. If `assemblyResolver` is not supplied, standard assembly resolution is performed. Caution: Don't pass methods from unknown or untrusted callers. Doing so could result in elevation of privilege for malicious code. Use only methods that you provide or that you are familiar with.</param>
  /// <param name="typeResolver">A method that locates and returns the type that is specified by `typeName` from the assembly that is returned by `assemblyResolver` or by standard assembly resolution. If no assembly is provided, the method can provide one. The method also takes a parameter that specifies whether to perform a case-insensitive search; `false` is passed to that parameter. Caution: Don't pass methods from unknown or untrusted callers.</param>
  /// <param name="throwOnError">`true` to throw an exception if the type cannot be found; `false` to return `null`. Specifying `false` also suppresses some other exception conditions, but not all of them. See the Exceptions section.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <exception cref="T:System.TypeLoadException">`throwOnError` is `true` and the type is not found. -or- `throwOnError` is `true` and `typeName` contains invalid characters, such as an embedded tab. -or- `throwOnError` is `true` and `typeName` is an empty string. -or- `throwOnError` is `true` and `typeName` represents an array type with an invalid size. -or- `typeName` represents an array of `System.TypedReference`.</exception>
  /// <exception cref="T:System.ArgumentException">An error occurs when `typeName` is parsed into a type name and an assembly name (for example, when the simple type name includes an unescaped special character). -or- `throwOnError` is `true` and `typeName` contains invalid syntax (for example, "MyType[,*,]"). -or- `typeName` represents a generic type that has a pointer type, a `ByRef` type, or `System.Void` as one of its type arguments. -or- `typeName` represents a generic type that has an incorrect number of type arguments. -or- `typeName` represents a generic type, and one of its type arguments does not satisfy the constraints for the corresponding type parameter.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`throwOnError` is `true` and the assembly or one of its dependencies was not found. -or- `typeName` contains an invalid assembly name. -or- `typeName` is a valid assembly name without a type name.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly or one of its dependencies was found, but could not be loaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly or one of its dependencies is not valid for the currently loaded runtime.</exception>
  /// <returns>The type with the specified name. If the type is not found, the `throwOnError` parameter specifies whether `null` is returned or an exception is thrown. In some cases, an exception is thrown regardless of the value of `throwOnError`. See the Exceptions section.</returns>
  public static Type GetType(string typeName, Func<AssemblyName,Assembly> assemblyResolver, Func<Assembly,string,bool,Type> typeResolver, bool throwOnError);

  /// <summary>Gets the type with the specified name, specifying whether to perform a case-sensitive search and whether to throw an exception if the type is not found, and optionally providing custom methods to resolve the assembly and the type.</summary>
  /// <param name="typeName">The name of the type to get. If the `typeResolver` parameter is provided, the type name can be any string that `typeResolver` is capable of resolving. If the `assemblyResolver` parameter is provided or if standard type resolution is used, `typeName` must be an assembly-qualified name (see `System.Type.AssemblyQualifiedName`), unless the type is in the currently executing assembly or in mscorlib.dll/System.Private.CoreLib.dll, in which case it's sufficient to supply the type name qualified by its namespace.</param>
  /// <param name="assemblyResolver">A method that locates and returns the assembly that is specified in `typeName`. The assembly name is passed to `assemblyResolver` as an `System.Reflection.AssemblyName` object. If `typeName` does not contain the name of an assembly, `assemblyResolver` is not called. If `assemblyResolver` is not supplied, standard assembly resolution is performed. Caution: Don't pass methods from unknown or untrusted callers. Doing so could result in elevation of privilege for malicious code. Use only methods that you provide or that you are familiar with.</param>
  /// <param name="typeResolver">A method that locates and returns the type that is specified by `typeName` from the assembly that is returned by `assemblyResolver` or by standard assembly resolution. If no assembly is provided, the method can provide one. The method also takes a parameter that specifies whether to perform a case-insensitive search; the value of `ignoreCase` is passed to that parameter. Caution: Don't pass methods from unknown or untrusted callers.</param>
  /// <param name="throwOnError">`true` to throw an exception if the type cannot be found; `false` to return `null`. Specifying `false` also suppresses some other exception conditions, but not all of them. See the Exceptions section.</param>
  /// <param name="ignoreCase">`true` to perform a case-insensitive search for `typeName`, `false` to perform a case-sensitive search for `typeName`.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <exception cref="T:System.TypeLoadException">`throwOnError` is `true` and the type is not found. -or- `throwOnError` is `true` and `typeName` contains invalid characters, such as an embedded tab. -or- `throwOnError` is `true` and `typeName` is an empty string. -or- `throwOnError` is `true` and `typeName` represents an array type with an invalid size. -or- `typeName` represents an array of `System.TypedReference`.</exception>
  /// <exception cref="T:System.ArgumentException">An error occurs when `typeName` is parsed into a type name and an assembly name (for example, when the simple type name includes an unescaped special character). -or- `throwOnError` is `true` and `typeName` contains invalid syntax (for example, "MyType[,*,]"). -or- `typeName` represents a generic type that has a pointer type, a `ByRef` type, or `System.Void` as one of its type arguments. -or- `typeName` represents a generic type that has an incorrect number of type arguments. -or- `typeName` represents a generic type, and one of its type arguments does not satisfy the constraints for the corresponding type parameter.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`throwOnError` is `true` and the assembly or one of its dependencies was not found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly or one of its dependencies was found, but could not be loaded. -or- `typeName` contains an invalid assembly name. -or- `typeName` is a valid assembly name without a type name.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly or one of its dependencies is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>The type with the specified name. If the type is not found, the `throwOnError` parameter specifies whether `null` is returned or an exception is thrown. In some cases, an exception is thrown regardless of the value of `throwOnError`. See the Exceptions section.</returns>
  public static Type GetType(string typeName, Func<AssemblyName,Assembly> assemblyResolver, Func<Assembly,string,bool,Type> typeResolver, bool throwOnError, bool ignoreCase);

  /// <summary>Gets the types of the objects in the specified array.</summary>
  /// <param name="args">An array of objects whose types to determine.</param>
  /// <exception cref="T:System.ArgumentNullException">`args` is `null`. -or- One or more of the elements in `args` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The class initializers are invoked and at least one throws an exception.</exception>
  /// <returns>An array of `System.Type` objects representing the types of the corresponding elements in `args`.</returns>
  public static Type[] GetTypeArray(object[] args);

  /// <summary>Gets the underlying type code of the specified `System.Type`.</summary>
  /// <param name="type">The type whose underlying type code to get.</param>
  /// <returns>The code of the underlying type, or `System.TypeCode.Empty` if `type` is `null`.</returns>
  public static TypeCode GetTypeCode(Type type);

  /// <summary>Gets the type associated with the specified class identifier (CLSID).</summary>
  /// <param name="clsid">The CLSID of the type to get.</param>
  /// <returns>`System.__ComObject` regardless of whether the CLSID is valid.</returns>
  public static Type GetTypeFromCLSID(Guid clsid);

  /// <summary>Gets the type associated with the specified class identifier (CLSID), specifying whether to throw an exception if an error occurs while loading the type.</summary>
  /// <param name="clsid">The CLSID of the type to get.</param>
  /// <param name="throwOnError">`true` to throw any exception that occurs. -or- `false` to ignore any exception that occurs.</param>
  /// <returns>`System.__ComObject` regardless of whether the CLSID is valid.</returns>
  public static Type GetTypeFromCLSID(Guid clsid, bool throwOnError);

  /// <summary>Gets the type associated with the specified class identifier (CLSID) from the specified server.</summary>
  /// <param name="clsid">The CLSID of the type to get.</param>
  /// <param name="server">The server from which to load the type. If the server name is `null`, this method automatically reverts to the local machine.</param>
  /// <returns>`System.__ComObject` regardless of whether the CLSID is valid.</returns>
  public static Type GetTypeFromCLSID(Guid clsid, string server);

  /// <summary>Gets the type associated with the specified class identifier (CLSID) from the specified server, specifying whether to throw an exception if an error occurs while loading the type.</summary>
  /// <param name="clsid">The CLSID of the type to get.</param>
  /// <param name="server">The server from which to load the type. If the server name is `null`, this method automatically reverts to the local machine.</param>
  /// <param name="throwOnError">`true` to throw any exception that occurs. -or- `false` to ignore any exception that occurs.</param>
  /// <returns>`System.__ComObject` regardless of whether the CLSID is valid.</returns>
  public static Type GetTypeFromCLSID(Guid clsid, string server, bool throwOnError);

  /// <summary>Gets the type referenced by the specified type handle.</summary>
  /// <param name="handle">The object that refers to the type.</param>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <returns>The type referenced by the specified `System.RuntimeTypeHandle`, or `null` if the `System.RuntimeTypeHandle.Value` property of `handle` is `null`.</returns>
  public static Type GetTypeFromHandle(RuntimeTypeHandle handle);

  /// <summary>Gets the type associated with the specified program identifier (ProgID), returning null if an error is encountered while loading the `System.Type`.</summary>
  /// <param name="progID">The ProgID of the type to get.</param>
  /// <exception cref="T:System.ArgumentException">`progID` is `null`.</exception>
  /// <returns>The type associated with the specified ProgID, if `progID` is a valid entry in the registry and a type is associated with it; otherwise, `null`.</returns>
  public static Type GetTypeFromProgID(string progID);

  /// <summary>Gets the type associated with the specified program identifier (ProgID), specifying whether to throw an exception if an error occurs while loading the type.</summary>
  /// <param name="progID">The ProgID of the type to get.</param>
  /// <param name="throwOnError">`true` to throw any exception that occurs. -or- `false` to ignore any exception that occurs.</param>
  /// <exception cref="T:System.ArgumentException">`progID` is `null`.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">The specified ProgID is not registered.</exception>
  /// <returns>The type associated with the specified program identifier (ProgID), if `progID` is a valid entry in the registry and a type is associated with it; otherwise, `null`.</returns>
  public static Type GetTypeFromProgID(string progID, bool throwOnError);

  /// <summary>Gets the type associated with the specified program identifier (progID) from the specified server, returning null if an error is encountered while loading the type.</summary>
  /// <param name="progID">The progID of the type to get.</param>
  /// <param name="server">The server from which to load the type. If the server name is `null`, this method automatically reverts to the local machine.</param>
  /// <exception cref="T:System.ArgumentException">`progID` is `null`.</exception>
  /// <returns>The type associated with the specified program identifier (progID), if `progID` is a valid entry in the registry and a type is associated with it; otherwise, `null`.</returns>
  public static Type GetTypeFromProgID(string progID, string server);

  /// <summary>Gets the type associated with the specified program identifier (progID) from the specified server, specifying whether to throw an exception if an error occurs while loading the type.</summary>
  /// <param name="progID">The progID of the `System.Type` to get.</param>
  /// <param name="server">The server from which to load the type. If the server name is `null`, this method automatically reverts to the local machine.</param>
  /// <param name="throwOnError">`true` to throw any exception that occurs. -or- `false` to ignore any exception that occurs.</param>
  /// <exception cref="T:System.ArgumentException">`progID` is `null`.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">The specified progID is not registered.</exception>
  /// <returns>The type associated with the specified program identifier (progID), if `progID` is a valid entry in the registry and a type is associated with it; otherwise, `null`.</returns>
  public static Type GetTypeFromProgID(string progID, string server, bool throwOnError);

  /// <summary>Gets the handle for the `System.Type` of a specified object.</summary>
  /// <param name="o">The object for which to get the type handle.</param>
  /// <exception cref="T:System.ArgumentNullException">`o` is `null`.</exception>
  /// <returns>The handle for the `System.Type` of the specified `System.Object`.</returns>
  public static RuntimeTypeHandle GetTypeHandle(object o);

  /// <summary>Invokes the specified member, using the specified binding constraints and matching the specified argument list.</summary>
  /// <param name="name">The string containing the name of the constructor, method, property, or field member to invoke. -or- An empty string ("") to invoke the default member. -or- For `IDispatch` members, a string representing the DispID, for example "[DispID=3]".</param>
  /// <param name="invokeAttr">A bitwise combination of the enumeration values that specify how the search is conducted. The access can be one of the `BindingFlags` such as `Public`, `NonPublic`, `Private`, `InvokeMethod`, `GetField`, and so on. The type of lookup need not be specified. If the type of lookup is omitted, `BindingFlags.Public` | `BindingFlags.Instance` | `BindingFlags.Static` are used.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (`Nothing` in Visual Basic), to use the `System.Type.DefaultBinder`. Note that explicitly defining a `System.Reflection.Binder` object may be required for successfully invoking method overloads with variable arguments.</param>
  /// <param name="target">The object on which to invoke the specified member.</param>
  /// <param name="args">An array containing the arguments to pass to the member to invoke.</param>
  /// <exception cref="T:System.ArgumentNullException">`invokeAttr` does not contain `CreateInstance` and `name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`invokeAttr` is not a valid `System.Reflection.BindingFlags` attribute. -or- `invokeAttr` does not contain one of the following binding flags: `InvokeMethod`, `CreateInstance`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. -or- `invokeAttr` contains `CreateInstance` combined with `InvokeMethod`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. -or- `invokeAttr` contains both `GetField` and `SetField`. -or- `invokeAttr` contains both `GetProperty` and `SetProperty`. -or- `invokeAttr` contains `InvokeMethod` combined with `SetField` or `SetProperty`. -or- `invokeAttr` contains `SetField` and `args` has more than one element. -or- This method is called on a COM object and one of the following binding flags was not passed in: `BindingFlags.InvokeMethod`, `BindingFlags.GetProperty`, `BindingFlags.SetProperty`, `BindingFlags.PutDispProperty`, or `BindingFlags.PutRefDispProperty`. -or- One of the named parameter arrays contains a string that is `null`.</exception>
  /// <exception cref="T:System.MethodAccessException">The specified member is a class initializer.</exception>
  /// <exception cref="T:System.MissingFieldException">The field or property cannot be found.</exception>
  /// <exception cref="T:System.MissingMethodException">No method can be found that matches the arguments in `args`. -or- The current `System.Type` object represents a type that contains open type parameters, that is, `System.Type.ContainsGenericParameters` returns `true`.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The specified member cannot be invoked on `target`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method matches the binding criteria.</exception>
  /// <exception cref="T:System.NotSupportedException">The .NET Compact Framework does not currently support this method.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method represented by `name` has one or more unspecified generic type parameters. That is, the method's `System.Reflection.MethodBase.ContainsGenericParameters` property returns `true`.</exception>
  /// <returns>An object representing the return value of the invoked member.</returns>
  public object InvokeMember(string name, BindingFlags invokeAttr, Binder binder, object target, object[] args);

  /// <summary>Invokes the specified member, using the specified binding constraints and matching the specified argument list and culture.</summary>
  /// <param name="name">The string containing the name of the constructor, method, property, or field member to invoke. -or- An empty string ("") to invoke the default member. -or- For `IDispatch` members, a string representing the DispID, for example "[DispID=3]".</param>
  /// <param name="invokeAttr">A bitwise combination of the enumeration values that specify how the search is conducted. The access can be one of the `BindingFlags` such as `Public`, `NonPublic`, `Private`, `InvokeMethod`, `GetField`, and so on. The type of lookup need not be specified. If the type of lookup is omitted, `BindingFlags.Public` | `BindingFlags.Instance` | `BindingFlags.Static` are used.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (`Nothing` in Visual Basic), to use the `System.Type.DefaultBinder`. Note that explicitly defining a `System.Reflection.Binder` object may be required for successfully invoking method overloads with variable arguments.</param>
  /// <param name="target">The object on which to invoke the specified member.</param>
  /// <param name="args">An array containing the arguments to pass to the member to invoke.</param>
  /// <param name="culture">The object representing the globalization locale to use, which may be necessary for locale-specific conversions, such as converting a numeric `System.String` to a `System.Double`. -or- A null reference (`Nothing` in Visual Basic) to use the current thread's `System.Globalization.CultureInfo`.</param>
  /// <exception cref="T:System.ArgumentNullException">`invokeAttr` does not contain `CreateInstance` and `name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`invokeAttr` is not a valid `System.Reflection.BindingFlags` attribute. -or- `invokeAttr` does not contain one of the following binding flags: `InvokeMethod`, `CreateInstance`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. -or- `invokeAttr` contains `CreateInstance` combined with `InvokeMethod`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. -or- `invokeAttr` contains both `GetField` and `SetField`. -or- `invokeAttr` contains both `GetProperty` and `SetProperty`. -or- `invokeAttr` contains `InvokeMethod` combined with `SetField` or `SetProperty`. -or- `invokeAttr` contains `SetField` and `args` has more than one element. -or- This method is called on a COM object and one of the following binding flags was not passed in: `BindingFlags.InvokeMethod`, `BindingFlags.GetProperty`, `BindingFlags.SetProperty`, `BindingFlags.PutDispProperty`, or `BindingFlags.PutRefDispProperty`. -or- One of the named parameter arrays contains a string that is `null`.</exception>
  /// <exception cref="T:System.MethodAccessException">The specified member is a class initializer.</exception>
  /// <exception cref="T:System.MissingFieldException">The field or property cannot be found.</exception>
  /// <exception cref="T:System.MissingMethodException">No method can be found that matches the arguments in `args`. -or- The current `System.Type` object represents a type that contains open type parameters, that is, `System.Type.ContainsGenericParameters` returns `true`.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The specified member cannot be invoked on `target`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method matches the binding criteria.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method represented by `name` has one or more unspecified generic type parameters. That is, the method's `System.Reflection.MethodBase.ContainsGenericParameters` property returns `true`.</exception>
  /// <returns>An object representing the return value of the invoked member.</returns>
  public object InvokeMember(string name, BindingFlags invokeAttr, Binder binder, object target, object[] args, CultureInfo culture);

  /// <summary>When overridden in a derived class, invokes the specified member, using the specified binding constraints and matching the specified argument list, modifiers and culture.</summary>
  /// <param name="name">The string containing the name of the constructor, method, property, or field member to invoke. -or- An empty string ("") to invoke the default member. -or- For `IDispatch` members, a string representing the DispID, for example "[DispID=3]".</param>
  /// <param name="invokeAttr">A bitwise combination of the enumeration values that specify how the search is conducted. The access can be one of the `BindingFlags` such as `Public`, `NonPublic`, `Private`, `InvokeMethod`, `GetField`, and so on. The type of lookup need not be specified. If the type of lookup is omitted, `BindingFlags.Public` | `BindingFlags.Instance` | `BindingFlags.Static` are used.</param>
  /// <param name="binder">An object that defines a set of properties and enables binding, which can involve selection of an overloaded method, coercion of argument types, and invocation of a member through reflection. -or- A null reference (Nothing in Visual Basic), to use the `System.Type.DefaultBinder`. Note that explicitly defining a `System.Reflection.Binder` object may be required for successfully invoking method overloads with variable arguments.</param>
  /// <param name="target">The object on which to invoke the specified member.</param>
  /// <param name="args">An array containing the arguments to pass to the member to invoke.</param>
  /// <param name="modifiers">An array of `System.Reflection.ParameterModifier` objects representing the attributes associated with the corresponding element in the `args` array. A parameter's associated attributes are stored in the member's signature. The default binder processes this parameter only when calling a COM component.</param>
  /// <param name="culture">The `System.Globalization.CultureInfo` object representing the globalization locale to use, which may be necessary for locale-specific conversions, such as converting a numeric String to a Double. -or- A null reference (`Nothing` in Visual Basic) to use the current thread's `System.Globalization.CultureInfo`.</param>
  /// <param name="namedParameters">An array containing the names of the parameters to which the values in the `args` array are passed.</param>
  /// <exception cref="T:System.ArgumentNullException">`invokeAttr` does not contain `CreateInstance` and `name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`args` and `modifiers` do not have the same length. -or- `invokeAttr` is not a valid `System.Reflection.BindingFlags` attribute. -or- `invokeAttr` does not contain one of the following binding flags: `InvokeMethod`, `CreateInstance`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. -or- `invokeAttr` contains `CreateInstance` combined with `InvokeMethod`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. -or- `invokeAttr` contains both `GetField` and `SetField`. -or- `invokeAttr` contains both `GetProperty` and `SetProperty`. -or- `invokeAttr` contains `InvokeMethod` combined with `SetField` or `SetProperty`. -or- `invokeAttr` contains `SetField` and `args` has more than one element. -or- The named parameter array is larger than the argument array. -or- This method is called on a COM object and one of the following binding flags was not passed in: `BindingFlags.InvokeMethod`, `BindingFlags.GetProperty`, `BindingFlags.SetProperty`, `BindingFlags.PutDispProperty`, or `BindingFlags.PutRefDispProperty`. -or- One of the named parameter arrays contains a string that is `null`.</exception>
  /// <exception cref="T:System.MethodAccessException">The specified member is a class initializer.</exception>
  /// <exception cref="T:System.MissingFieldException">The field or property cannot be found.</exception>
  /// <exception cref="T:System.MissingMethodException">No method can be found that matches the arguments in `args`. -or- No member can be found that has the argument names supplied in `namedParameters`. -or- The current `System.Type` object represents a type that contains open type parameters, that is, `System.Type.ContainsGenericParameters` returns `true`.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The specified member cannot be invoked on `target`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method matches the binding criteria.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method represented by `name` has one or more unspecified generic type parameters. That is, the method's `System.Reflection.MethodBase.ContainsGenericParameters` property returns `true`.</exception>
  /// <returns>An object representing the return value of the invoked member.</returns>
  public object InvokeMember(string name, BindingFlags invokeAttr, Binder binder, object target, object[] args, ParameterModifier[] modifiers, CultureInfo culture, string[] namedParameters);

  /// <summary>Determines whether an instance of a specified type `c` can be assigned to a variable of the current type.</summary>
  /// <param name="c">The type to compare with the current type.</param>
  /// <returns>`true` if any of the following conditions is true: - `c` and the current instance represent the same type. - `c` is derived either directly or indirectly from the current instance. `c` is derived directly from the current instance if it inherits from the current instance; `c` is derived indirectly from the current instance if it inherits from a succession of one or more classes that inherit from the current instance. - The current instance is an interface that `c` implements. - `c` is a generic type parameter, and the current instance represents one of the constraints of `c`. - `c` represents a value type, and the current instance represents `Nullable&lt;c&gt;` (`Nullable(Of c)` in Visual Basic). `false` if none of these conditions are true, or if `c` is `null`.</returns>
  public bool IsAssignableFrom(Type c);

  /// <summary>Determines whether the current type can be assigned to a variable of the specified `targetType`.</summary>
  /// <param name="targetType">The type to compare with the current type.</param>
  /// <returns>`true` if any of the following conditions is true: - The current instance and `targetType` represent the same type. - The current type is derived either directly or indirectly from `targetType`. The current type is derived directly from `targetType` if it inherits from `targetType`; the current type is derived indirectly from `targetType` if it inherits from a succession of one or more classes that inherit from `targetType`. - `targetType` is an interface that the current type implements. - The current type is a generic type parameter, and `targetType` represents one of the constraints of the current type. - The current type represents a value type, and `targetType` represents `Nullable&lt;c&gt;` (`Nullable(Of c)` in Visual Basic). `false` if none of these conditions are true, or if `targetType` is `null`.</returns>
  public bool IsAssignableTo(Type targetType);

  /// <summary>Returns a value that indicates whether the specified value exists in the current enumeration type.</summary>
  /// <param name="value">The value to be tested.</param>
  /// <exception cref="T:System.ArgumentException">The current type is not an enumeration.</exception>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`value` is of a type that cannot be the underlying type of an enumeration.</exception>
  /// <returns>`true` if the specified value is a member of the current enumeration type; otherwise, `false`.</returns>
  public bool IsEnumDefined(object value);

  /// <summary>Determines whether two COM types have the same identity and are eligible for type equivalence.</summary>
  /// <param name="other">The COM type that is tested for equivalence with the current type.</param>
  /// <returns>`true` if the COM types are equivalent; otherwise, `false`. This method also returns `false` if one type is in an assembly that is loaded for execution, and the other is in an assembly that is loaded into the reflection-only context.</returns>
  public bool IsEquivalentTo(Type other);

  /// <summary>Determines whether the specified object is an instance of the current `System.Type`.</summary>
  /// <param name="o">The object to compare with the current type.</param>
  /// <returns>`true` if the current `Type` is in the inheritance hierarchy of the object represented by `o`, or if the current `Type` is an interface that `o` implements. `false` if neither of these conditions is the case, if `o` is `null`, or if the current `Type` is an open generic type (that is, `System.Type.ContainsGenericParameters` returns `true`).</returns>
  public bool IsInstanceOfType(object o);

  /// <summary>Determines whether the current `System.Type` derives from the specified `System.Type`.</summary>
  /// <param name="c">The type to compare with the current type.</param>
  /// <exception cref="T:System.ArgumentNullException">`c` is `null`.</exception>
  /// <returns>`true` if the current `Type` derives from `c`; otherwise, `false`. This method also returns `false` if `c` and the current `Type` are equal.</returns>
  public bool IsSubclassOf(Type c);

  /// <summary>Returns a `System.Type` object representing a one-dimensional array of the current type, with a lower bound of zero.</summary>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class. Derived classes must provide an implementation.</exception>
  /// <exception cref="T:System.TypeLoadException">The current type is `System.TypedReference`. -or- The current type is a `ByRef` type. That is, `System.Type.IsByRef` returns `true`.</exception>
  /// <returns>A `System.Type` object representing a one-dimensional array of the current type, with a lower bound of zero.</returns>
  public Type MakeArrayType();

  /// <summary>Returns a `System.Type` object representing an array of the current type, with the specified number of dimensions.</summary>
  /// <param name="rank">The number of dimensions for the array. This number must be less than or equal to 32.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`rank` is invalid. For example, 0 or negative.</exception>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class.</exception>
  /// <exception cref="T:System.TypeLoadException">The current type is `System.TypedReference`. -or- The current type is a `ByRef` type. That is, `System.Type.IsByRef` returns `true`. -or- `rank` is greater than 32.</exception>
  /// <returns>An object representing an array of the current type, with the specified number of dimensions.</returns>
  public Type MakeArrayType(int rank);

  /// <summary>Returns a `System.Type` object that represents the current type when passed as a `ref` parameter (`ByRef` parameter in Visual Basic).</summary>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class.</exception>
  /// <exception cref="T:System.TypeLoadException">The current type is `System.TypedReference`. -or- The current type is a `ByRef` type. That is, `System.Type.IsByRef` returns `true`.</exception>
  /// <returns>A `System.Type` object that represents the current type when passed as a `ref` parameter (`ByRef` parameter in Visual Basic).</returns>
  public Type MakeByRefType();

  /// <summary>Call `Type.MakeFunctionPointerSignatureType(returnType, parameterTypes, isUnmanaged, callingConventions)` to obtain a `Type` value.</summary>
  public static Type MakeFunctionPointerSignatureType(Type returnType, Type[] parameterTypes, bool isUnmanaged = false, Type[] callingConventions = default);

  /// <summary>Call `MakeFunctionPointerType(parameterTypes, isUnmanaged)` to obtain a `Type` value.</summary>
  public Type MakeFunctionPointerType(Type[] parameterTypes, bool isUnmanaged = false);

  /// <summary>Returns a signature type object that can be passed into the `Type[]` array parameter of a `erload:System.Type.GetMethod` method to represent a generic parameter reference.</summary>
  /// <param name="position">The typed parameter position.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` is negative.</exception>
  /// <returns>A signature type object that can be passed into the `Type[]` array parameter of a `erload:System.Type.GetMethod` method to represent a generic parameter reference.</returns>
  public static Type MakeGenericMethodParameter(int position);

  /// <summary>Creates a generic signature type, which allows third party reimplementations of Reflection to fully support the use of signature types in querying type members.</summary>
  /// <param name="genericTypeDefinition">The generic type definition.</param>
  /// <param name="typeArguments">An array of type arguments.</param>
  /// <returns>A generic signature type.</returns>
  public static Type MakeGenericSignatureType(Type genericTypeDefinition, params Type[] typeArguments);

  /// <summary>Substitutes the elements of an array of types for the type parameters of the current generic type definition and returns a `System.Type` object representing the resulting constructed type.</summary>
  /// <param name="typeArguments">An array of types to be substituted for the type parameters of the current generic type.</param>
  /// <exception cref="T:System.InvalidOperationException">The current type does not represent a generic type definition. That is, `System.Type.IsGenericTypeDefinition` returns `false`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`typeArguments` is `null`. -or- Any element of `typeArguments` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in `typeArguments` is not the same as the number of type parameters in the current generic type definition. -or- Any element of `typeArguments` does not satisfy the constraints specified for the corresponding type parameter of the current generic type. -or- `typeArguments` contains an element that is a pointer type (`System.Type.IsPointer` returns `true`), a by-ref type (`System.Type.IsByRef` returns `true`), or `System.Void`.</exception>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class. Derived classes must provide an implementation.</exception>
  /// <returns>A `System.Type` representing the constructed type formed by substituting the elements of `typeArguments` for the type parameters of the current generic type.</returns>
  public Type MakeGenericType(params Type[] typeArguments);

  /// <summary>Call `Type.MakeModifiedSignatureType(type, requiredCustomModifiers, optionalCustomModifiers)` to obtain a `Type` value.</summary>
  public static Type MakeModifiedSignatureType(Type type, Type[] requiredCustomModifiers, Type[] optionalCustomModifiers);

  /// <summary>Returns a `System.Type` object that represents a pointer to the current type.</summary>
  /// <exception cref="T:System.NotSupportedException">The invoked method is not supported in the base class.</exception>
  /// <exception cref="T:System.TypeLoadException">The current type is `System.TypedReference`. -or- The current type is a `ByRef` type. That is, `System.Type.IsByRef` returns `true`.</exception>
  /// <returns>A `System.Type` object that represents a pointer to the current type.</returns>
  public Type MakePointerType();

  /// <summary>Gets the `System.Type` with the specified name, specifying whether to perform a case-sensitive search and whether to throw an exception if the type is not found. The type is loaded for reflection only, not for execution.</summary>
  /// <param name="typeName">The assembly-qualified name of the `System.Type` to get.</param>
  /// <param name="throwIfNotFound">`true` to throw a `System.TypeLoadException` if the type cannot be found; `false` to return `null` if the type cannot be found. Specifying `false` also suppresses some other exception conditions, but not all of them. See the Exceptions section.</param>
  /// <param name="ignoreCase">`true` to perform a case-insensitive search for `typeName`; `false` to perform a case-sensitive search for `typeName`.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <exception cref="T:System.TypeLoadException">`throwIfNotFound` is `true` and the type is not found. -or- `throwIfNotFound` is `true` and `typeName` contains invalid characters, such as an embedded tab. -or- `throwIfNotFound` is `true` and `typeName` is an empty string. -or- `throwIfNotFound` is `true` and `typeName` represents an array type with an invalid size. -or- `typeName` represents an array of `System.TypedReference` objects.</exception>
  /// <exception cref="T:System.ArgumentException">`typeName` does not include the assembly name. -or- `throwIfNotFound` is `true` and `typeName` contains invalid syntax; for example, "MyType[,*,]". -or- `typeName` represents a generic type that has a pointer type, a `ByRef` type, or `System.Void` as one of its type arguments. -or- `typeName` represents a generic type that has an incorrect number of type arguments. -or- `typeName` represents a generic type, and one of its type arguments does not satisfy the constraints for the corresponding type parameter.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`throwIfNotFound` is `true` and the assembly or one of its dependencies was not found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly or one of its dependencies was found, but could not be loaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly or one of its dependencies is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>The type with the specified name, if found; otherwise, `null`. If the type is not found, the `throwIfNotFound` parameter specifies whether `null` is returned or an exception is thrown. In some cases, an exception is thrown regardless of the value of `throwIfNotFound`. See the Exceptions section.</returns>
  public static Type ReflectionOnlyGetType(string typeName, bool throwIfNotFound, bool ignoreCase);

  /// <summary>Returns a `String` representing the name of the current `Type`.</summary>
  /// <returns>A `System.String` representing the name of the current `System.Type`.</returns>
  public string ToString();
}
