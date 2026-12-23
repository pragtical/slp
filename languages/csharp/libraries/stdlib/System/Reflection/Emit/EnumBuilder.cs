using System.Reflection.Emit;

/// <summary>Describes and represents an enumeration type.</summary>
public class EnumBuilder : TypeInfo {

  /// <summary>Retrieves the dynamic assembly that contains this enum definition.</summary>
  /// <returns>Read-only. The dynamic assembly that contains this enum definition.</returns>
  public Assembly Assembly { get; }

  /// <summary>Returns the full path of this enum qualified by the display name of the parent assembly.</summary>
  /// <returns>Read-only. The full path of this enum qualified by the display name of the parent assembly.</returns>
  public string AssemblyQualifiedName { get; }

  /// <summary>Returns the parent `System.Type` of this type which is always `System.Enum`.</summary>
  /// <returns>Read-only. The parent `System.Type` of this type.</returns>
  public Type BaseType { get; }

  /// <summary>Returns the type that declared this `System.Reflection.Emit.EnumBuilder`.</summary>
  /// <returns>Read-only. The type that declared this `System.Reflection.Emit.EnumBuilder`.</returns>
  public Type DeclaringType { get; }

  /// <summary>Returns the full path of this enum.</summary>
  /// <returns>Read-only. The full path of this enum.</returns>
  public string FullName { get; }

  /// <summary>Returns the GUID of this enum.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Read-only. The GUID of this enum.</returns>
  public Guid GUID { get; }

  /// <summary>Gets a value that indicates whether the type is a byref-like structure.</summary>
  /// <returns>`true` if the `System.Type` is a byref-like structure; otherwise, `false`.</returns>
  public bool IsByRefLike { get; }

  /// <summary>Gets a value that indicates whether this object represents a constructed generic type.</summary>
  /// <returns>`true` if this object represents a constructed generic type; otherwise, `false`.</returns>
  public bool IsConstructedGenericType { get; }

  /// <summary>Gets a value that indicates whether the type is an array type that can represent only a single-dimensional array with a zero lower bound.</summary>
  /// <returns>`true` if the current `System.Type` is an array type that can represent only a single-dimensional array with a zero lower bound; otherwise, `false`.</returns>
  public bool IsSZArray { get; }

  /// <summary>Gets a value that indicates whether the type is a type definition.</summary>
  /// <returns>`true` if the current `System.Type` is a type definition; otherwise, `false`.</returns>
  public bool IsTypeDefinition { get; }

  /// <summary>Retrieves the dynamic module that contains this `System.Reflection.Emit.EnumBuilder` definition.</summary>
  /// <returns>Read-only. The dynamic module that contains this `System.Reflection.Emit.EnumBuilder` definition.</returns>
  public Module Module { get; }

  /// <summary>Returns the name of this enum.</summary>
  /// <returns>Read-only. The name of this enum.</returns>
  public string Name { get; }

  /// <summary>Returns the namespace of this enum.</summary>
  /// <returns>Read-only. The namespace of this enum.</returns>
  public string Namespace { get; }

  /// <summary>Returns the type that was used to obtain this `System.Reflection.Emit.EnumBuilder`.</summary>
  /// <returns>Read-only. The type that was used to obtain this `System.Reflection.Emit.EnumBuilder`.</returns>
  public Type ReflectedType { get; }

  /// <summary>Retrieves the internal handle for this enum.</summary>
  /// <exception cref="T:System.NotSupportedException">This property is not currently supported.</exception>
  /// <returns>Read-only. The internal handle for this enum.</returns>
  public RuntimeTypeHandle TypeHandle { get; }

  /// <summary>Returns the underlying field for this enum.</summary>
  /// <returns>Read-only. The underlying field for this enum.</returns>
  public FieldBuilder UnderlyingField { get; }

  /// <summary>Returns the underlying system type for this enum.</summary>
  /// <returns>Read-only. Returns the underlying system type.</returns>
  public Type UnderlyingSystemType { get; }

  /// <summary>Creates a `System.Type` object for this enum.</summary>
  /// <exception cref="T:System.InvalidOperationException">This type has been previously created. -or- The enclosing type has not been created.</exception>
  /// <returns>A `System.Type` object for this enum.</returns>
  public Type CreateType();

  /// <summary>Gets a `System.Reflection.TypeInfo` object that represents this enumeration.</summary>
  /// <returns>An object that represents this enumeration.</returns>
  public TypeInfo CreateTypeInfo();

  /// <summary>Defines the named static field in an enumeration type with the specified constant value.</summary>
  /// <param name="literalName">The name of the static field.</param>
  /// <param name="literalValue">The constant value of the literal.</param>
  /// <returns>The defined field.</returns>
  public FieldBuilder DefineLiteral(string literalName, object literalValue);

  /// <summary>Returns an array of `System.Reflection.ConstructorInfo` objects representing the public and non-public constructors defined for this class, as specified.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags` : `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of `System.Reflection.ConstructorInfo` objects representing the specified constructors defined for this class. If no constructors are defined, an empty array is returned.</returns>
  public ConstructorInfo[] GetConstructors(BindingFlags bindingAttr);

  /// <summary>Returns all the custom attributes defined for this constructor.</summary>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of objects representing all the custom attributes of the constructor represented by this `System.Reflection.Emit.ConstructorBuilder` instance.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns the custom attributes identified by the given type.</summary>
  /// <param name="attributeType">The `Type` object to which the custom attributes are applied.</param>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of objects representing the attributes of this constructor that are of `System.Type``attributeType`.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Calling this method always throws `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <returns>This method is not supported. No value is returned.</returns>
  public Type GetElementType();

  /// <summary>Returns the underlying integer type of the current enumeration, which is set when the enumeration builder is defined.</summary>
  /// <returns>The underlying type.</returns>
  public Type GetEnumUnderlyingType();

  /// <summary>Returns the event with the specified name.</summary>
  /// <param name="name">The name of the event to get.</param>
  /// <param name="bindingAttr">This invocation attribute. This must be a bit flag from `System.Reflection.BindingFlags` : `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an `System.Reflection.EventInfo` object representing the event declared or inherited by this type with the specified name. If there are no matches, `null` is returned.</returns>
  public EventInfo GetEvent(string name, BindingFlags bindingAttr);

  /// <summary>Returns the events for the public events declared or inherited by this type.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of `System.Reflection.EventInfo` objects representing the public events declared or inherited by this type. An empty array is returned if there are no public events.</returns>
  public EventInfo[] GetEvents();

  /// <summary>Returns the public and non-public events that are declared by this type.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags`, such as `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of `System.Reflection.EventInfo` objects representing the public and non-public events declared or inherited by this type. An empty array is returned if there are no events, as specified.</returns>
  public EventInfo[] GetEvents(BindingFlags bindingAttr);

  /// <summary>Returns the field specified by the given name.</summary>
  /// <param name="name">The name of the field to get.</param>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags` : `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns the `System.Reflection.FieldInfo` object representing the field declared or inherited by this type with the specified name and public or non-public modifier. If there are no matches, then null is returned.</returns>
  public FieldInfo GetField(string name, BindingFlags bindingAttr);

  /// <summary>Returns the public and non-public fields that are declared by this type.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags`, such as InvokeMethod, NonPublic, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of `System.Reflection.FieldInfo` objects representing the public and non-public fields declared or inherited by this type. An empty array is returned if there are no fields, as specified.</returns>
  public FieldInfo[] GetFields(BindingFlags bindingAttr);

  /// <summary>Returns the interface implemented (directly or indirectly) by this type, with the specified fully-qualified name.</summary>
  /// <param name="name">The name of the interface.</param>
  /// <param name="ignoreCase">If `true`, the search is case-insensitive. If `false`, the search is case-sensitive.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns a `System.Type` object representing the implemented interface. Returns null if no interface matching name is found.</returns>
  public Type GetInterface(string name, bool ignoreCase);

  /// <summary>Returns an interface mapping for the interface requested.</summary>
  /// <param name="interfaceType">The type of the interface for which the interface mapping is to be retrieved.</param>
  /// <exception cref="T:System.ArgumentException">The type does not implement the interface.</exception>
  /// <returns>The requested interface mapping.</returns>
  public InterfaceMapping GetInterfaceMap(Type interfaceType);

  /// <summary>Returns an array of all the interfaces implemented on this a class and its base classes.</summary>
  /// <returns>Returns an array of `System.Type` objects representing the implemented interfaces. If none are defined, an empty array is returned.</returns>
  public Type[] GetInterfaces();

  /// <summary>Returns all members with the specified name, type, and binding that are declared or inherited by this type.</summary>
  /// <param name="name">The name of the member.</param>
  /// <param name="type">The type of member that is to be returned.</param>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags` : `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of `System.Reflection.MemberInfo` objects representing the public and non-public members defined on this type if `nonPublic` is used; otherwise, only the public members are returned.</returns>
  public MemberInfo[] GetMember(string name, MemberTypes type, BindingFlags bindingAttr);

  /// <summary>Returns the specified members declared or inherited by this type.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags` : `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of `System.Reflection.MemberInfo` objects representing the public and non-public members declared or inherited by this type. An empty array is returned if there are no matching members.</returns>
  public MemberInfo[] GetMembers(BindingFlags bindingAttr);

  /// <summary>Returns all the public and non-public methods declared or inherited by this type, as specified.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags`, such as `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of `System.Reflection.MethodInfo` objects representing the public and non-public methods defined on this type if `nonPublic` is used; otherwise, only the public methods are returned.</returns>
  public MethodInfo[] GetMethods(BindingFlags bindingAttr);

  /// <summary>Returns the specified nested type that is declared by this type.</summary>
  /// <param name="name">The `System.String` containing the name of the nested type to get.</param>
  /// <param name="bindingAttr">A bitmask comprised of one or more `System.Reflection.BindingFlags` that specify how the search is conducted. -or- Zero, to conduct a case-sensitive search for public methods.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>A `System.Type` object representing the nested type that matches the specified requirements, if found; otherwise, `null`.</returns>
  public Type GetNestedType(string name, BindingFlags bindingAttr);

  /// <summary>Returns the public and non-public nested types that are declared or inherited by this type.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags`, such as `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>An array of `System.Type` objects representing all the types nested within the current `System.Type` that match the specified binding constraints. An empty array of type `System.Type`, if no types are nested within the current `System.Type`, or if none of the nested types match the binding constraints.</returns>
  public Type[] GetNestedTypes(BindingFlags bindingAttr);

  /// <summary>Call `GetNullableUnderlyingType()` to obtain a `Type` value.</summary>
  public Type GetNullableUnderlyingType();

  /// <summary>Returns all the public and non-public properties declared or inherited by this type, as specified.</summary>
  /// <param name="bindingAttr">This invocation attribute. This must be a bit flag from `System.Reflection.BindingFlags` : `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns an array of `System.Reflection.PropertyInfo` objects representing the public and non-public properties defined on this type if `nonPublic` is used; otherwise, only the public properties are returned.</returns>
  public PropertyInfo[] GetProperties(BindingFlags bindingAttr);

  /// <summary>Invokes the specified member. The method that is to be invoked must be accessible and provide the most specific match with the specified argument list, under the constraints of the specified binder and invocation attributes.</summary>
  /// <param name="name">The name of the member to invoke. This can be a constructor, method, property, or field. A suitable invocation attribute must be specified. Note that it is possible to invoke the default member of a class by passing an empty string as the name of the member.</param>
  /// <param name="invokeAttr">The invocation attribute. This must be a bit flag from `BindingFlags`.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `MemberInfo` objects using reflection. If binder is `null`, the default binder is used. See `System.Reflection.Binder`.</param>
  /// <param name="target">The object on which to invoke the specified member. If the member is static, this parameter is ignored.</param>
  /// <param name="args">An argument list. This is an array of objects that contains the number, order, and type of the parameters of the member to be invoked. If there are no parameters this should be null.</param>
  /// <param name="modifiers">An array of the same length as `args` with elements that represent the attributes associated with the arguments of the member to be invoked. A parameter has attributes associated with it in the metadata. They are used by various interoperability services. See the metadata specs for details such as this.</param>
  /// <param name="culture">An instance of `CultureInfo` used to govern the coercion of types. If this is null, the `CultureInfo` for the current thread is used. (Note that this is necessary to, for example, convert a string that represents 1000 to a double value, since 1000 is represented differently by different cultures.)</param>
  /// <param name="namedParameters">Each parameter in the `namedParameters` array gets the value in the corresponding element in the `args` array. If the length of `args` is greater than the length of `namedParameters`, the remaining argument values are passed in order.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>Returns the return value of the invoked member.</returns>
  public object InvokeMember(string name, BindingFlags invokeAttr, Binder binder, object target, object[] args, ParameterModifier[] modifiers, CultureInfo culture, string[] namedParameters);

  /// <summary>Gets a value that indicates whether a specified `System.Reflection.TypeInfo` object can be assigned to this object.</summary>
  /// <param name="typeInfo">The object to test.</param>
  /// <returns>`true` if `typeInfo` can be assigned to this object; otherwise, `false`.</returns>
  public bool IsAssignableFrom(TypeInfo typeInfo);

  /// <summary>Checks if the specified custom attribute type is defined.</summary>
  /// <param name="attributeType">The `Type` object to which the custom attributes are applied.</param>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported in types that are not complete.</exception>
  /// <returns>`true` if one or more instance of `attributeType` is defined on this member; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Returns a `System.Type` object representing a one-dimensional array of the current type, with a lower bound of zero.</summary>
  /// <returns>A `System.Type` object representing a one-dimensional array of the current type, with a lower bound of zero.</returns>
  public Type MakeArrayType();

  /// <summary>Returns a `System.Type` object representing an array of the current type, with the specified number of dimensions.</summary>
  /// <param name="rank">The number of dimensions for the array. This number must be less than or equal to 32.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`rank` is less than 1.</exception>
  /// <returns>An object representing an array of the current type, with the specified number of dimensions.</returns>
  public Type MakeArrayType(int rank);

  /// <summary>Returns a `System.Type` object that represents the current type when passed as a ref parameter (ByRef parameter in Visual Basic).</summary>
  /// <returns>A `System.Type` object that represents the current type when passed as a ref parameter (ByRef parameter in Visual Basic).</returns>
  public Type MakeByRefType();

  /// <summary>Returns a `System.Type` object that represents a pointer to the current type.</summary>
  /// <returns>A `System.Type` object that represents a pointer to the current type.</returns>
  public Type MakePointerType();

  /// <summary>Sets a custom attribute using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Sets a custom attribute using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class to define the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);
}
