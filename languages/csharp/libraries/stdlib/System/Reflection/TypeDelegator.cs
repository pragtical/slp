using System.Reflection;

/// <summary>Wraps a `System.Type` object and delegates methods to that `Type`.</summary>
public class TypeDelegator : TypeInfo {

  /// <summary>Gets the assembly of the implemented type.</summary>
  /// <returns>An `System.Reflection.Assembly` object representing the assembly of the implemented type.</returns>
  public Assembly Assembly { get; }

  /// <summary>Gets the assembly's fully qualified name.</summary>
  /// <returns>A `String` containing the assembly's fully qualified name.</returns>
  public string AssemblyQualifiedName { get; }

  /// <summary>Gets the base type for the current type.</summary>
  /// <returns>The base type for a type.</returns>
  public Type BaseType { get; }

  /// <summary>Gets the fully qualified name of the implemented type.</summary>
  /// <returns>A `String` containing the type's fully qualified name.</returns>
  public string FullName { get; }

  /// <summary>Gets the GUID (globally unique identifier) of the implemented type.</summary>
  /// <returns>A GUID.</returns>
  public Guid GUID { get; }

  /// <summary>Access the `bool` property `TypeDelegator.IsByRefLike`.</summary>
  public bool IsByRefLike { get; }

  /// <summary>Gets the `System.Reflection.MemberInfo.IsCollectible` value for this object's `System.Reflection.TypeDelegator.typeImpl`, which indicates whether this object, which is a `System.Reflection.MemberInfo` implementation, references one or more assemblies held in a collectible `System.Runtime.Loader.AssemblyLoadContext`.</summary>
  /// <returns>`true` if this object, which is a `System.Reflection.MemberInfo` implementation, references one or more assemblies held in a collectible assembly load context; otherwise, `false`.</returns>
  public bool IsCollectible { get; }

  /// <summary>Gets a value that indicates whether this object represents a constructed generic type.</summary>
  /// <returns>`true` if this object represents a constructed generic type; otherwise, `false`.</returns>
  public bool IsConstructedGenericType { get; }

  /// <summary>Gets a value that indicates whether the current `System.Type` is a function pointer.</summary>
  /// <returns>`true` if the current `System.Type` is a function pointer; otherwise, `false`.</returns>
  public bool IsFunctionPointer { get; }

  /// <summary>Access the `bool` property `TypeDelegator.IsGenericMethodParameter`.</summary>
  public bool IsGenericMethodParameter { get; }

  /// <summary>Access the `bool` property `TypeDelegator.IsGenericTypeParameter`.</summary>
  public bool IsGenericTypeParameter { get; }

  /// <summary>Access the `bool` property `TypeDelegator.IsSZArray`.</summary>
  public bool IsSZArray { get; }

  /// <summary>Access the `bool` property `TypeDelegator.IsTypeDefinition`.</summary>
  public bool IsTypeDefinition { get; }

  /// <summary>Gets a value that indicates whether the current `System.Type` is an unmanaged function pointer.</summary>
  /// <returns>`true` if the current `System.Type` is an unmanaged function pointer; otherwise, `false`.</returns>
  public bool IsUnmanagedFunctionPointer { get; }

  /// <summary>Access the `bool` property `TypeDelegator.IsVariableBoundArray`.</summary>
  public bool IsVariableBoundArray { get; }

  /// <summary>Gets a value that identifies this entity in metadata.</summary>
  /// <returns>A value which, in combination with the module, uniquely identifies this entity in metadata.</returns>
  public int MetadataToken { get; }

  /// <summary>Gets the module that contains the implemented type.</summary>
  /// <returns>A `System.Reflection.Module` object representing the module of the implemented type.</returns>
  public Module Module { get; }

  /// <summary>Gets the name of the implemented type, with the path removed.</summary>
  /// <returns>A `String` containing the type's non-qualified name.</returns>
  public string Name { get; }

  /// <summary>Gets the namespace of the implemented type.</summary>
  /// <returns>A `String` containing the type's namespace.</returns>
  public string Namespace { get; }

  /// <summary>Gets a handle to the internal metadata representation of an implemented type.</summary>
  /// <returns>A `RuntimeTypeHandle` object.</returns>
  public RuntimeTypeHandle TypeHandle { get; }

  /// <summary>Gets the underlying `System.Type` that represents the implemented type.</summary>
  /// <returns>The underlying type.</returns>
  public Type UnderlyingSystemType { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.TypeDelegator` class specifying the encapsulating instance.</summary>
  /// <param name="delegatingType">The instance of the class `System.Type` that encapsulates the call to the method of an object.</param>
  /// <exception cref="T:System.ArgumentNullException">`delegatingType` is `null`.</exception>
  public TypeDelegator(Type delegatingType);

  /// <summary>Returns an array of `System.Reflection.ConstructorInfo` objects representing constructors defined for the type wrapped by the current `System.Reflection.TypeDelegator`.</summary>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <returns>An array of type `ConstructorInfo` containing the specified constructors defined for this class. If no constructors are defined, an empty array is returned. Depending on the value of a specified parameter, only public constructors or both public and non-public constructors will be returned.</returns>
  public ConstructorInfo[] GetConstructors(BindingFlags bindingAttr);

  /// <summary>Returns all the custom attributes defined for this type, specifying whether to search the type's inheritance chain.</summary>
  /// <param name="inherit">Specifies whether to search this type's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An array of objects containing all the custom attributes defined for this type.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns an array of custom attributes identified by type.</summary>
  /// <param name="attributeType">An array of custom attributes identified by type.</param>
  /// <param name="inherit">Specifies whether to search this type's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.ArgumentException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An array of objects containing the custom attributes defined in this type that match the `attributeType` parameter, specifying whether to search the type's inheritance chain, or `null` if no custom attributes are defined on this type.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns the `System.Type` of the object encompassed or referred to by the current array, pointer or ByRef.</summary>
  /// <returns>The `System.Type` of the object encompassed or referred to by the current array, pointer or `ByRef`, or `null` if the current `System.Type` is not an array, a pointer or a `ByRef`.</returns>
  public Type GetElementType();

  /// <summary>Returns the specified event.</summary>
  /// <param name="name">The name of the event to get.</param>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <returns>An `System.Reflection.EventInfo` object representing the event declared or inherited by this type with the specified name. This method returns `null` if no such event is found.</returns>
  public EventInfo GetEvent(string name, BindingFlags bindingAttr);

  /// <summary>Returns an array of `System.Reflection.EventInfo` objects representing all the public events declared or inherited by the current `TypeDelegator`.</summary>
  /// <returns>An array that contains all the events declared or inherited by the current type. If there are no events, an empty array is returned.</returns>
  public EventInfo[] GetEvents();

  /// <summary>Returns the events specified in `bindingAttr` that are declared or inherited by the current `TypeDelegator`.</summary>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <returns>An array of type `EventInfo` containing the events specified in `bindingAttr`. If there are no events, an empty array is returned.</returns>
  public EventInfo[] GetEvents(BindingFlags bindingAttr);

  /// <summary>Returns a `System.Reflection.FieldInfo` object representing the field with the specified name.</summary>
  /// <param name="name">The name of the field to find.</param>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <returns>A `FieldInfo` object representing the field declared or inherited by this `TypeDelegator` with the specified name. Returns `null` if no such field is found.</returns>
  public FieldInfo GetField(string name, BindingFlags bindingAttr);

  /// <summary>Returns an array of `System.Reflection.FieldInfo` objects representing the data fields defined for the type wrapped by the current `System.Reflection.TypeDelegator`.</summary>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <returns>An array of type `FieldInfo` containing the fields declared or inherited by the current `TypeDelegator`. An empty array is returned if there are no matched fields.</returns>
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

  /// <summary>Returns the specified interface implemented by the type wrapped by the current `System.Reflection.TypeDelegator`.</summary>
  /// <param name="name">The fully qualified name of the interface implemented by the current class.</param>
  /// <param name="ignoreCase">`true` if the case is to be ignored; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <returns>A `Type` object representing the interface implemented (directly or indirectly) by the current class with the fully qualified name matching the specified name. If no interface that matches name is found, null is returned.</returns>
  public Type GetInterface(string name, bool ignoreCase);

  /// <summary>Returns an interface mapping for the specified interface type.</summary>
  /// <param name="interfaceType">The `System.Type` of the interface to retrieve a mapping of.</param>
  /// <returns>An `System.Reflection.InterfaceMapping` object representing the interface mapping for `interfaceType`.</returns>
  public InterfaceMapping GetInterfaceMap(Type interfaceType);

  /// <summary>Returns all the interfaces implemented on the current class and its base classes.</summary>
  /// <returns>An array of type `Type` containing all the interfaces implemented on the current class and its base classes. If none are defined, an empty array is returned.</returns>
  public Type[] GetInterfaces();

  /// <summary>Returns members (properties, methods, constructors, fields, events, and nested types) specified by the given `name`, `type`, and `bindingAttr`.</summary>
  /// <param name="name">The name of the member to get.</param>
  /// <param name="type">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <param name="bindingAttr">The type of members to get.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <returns>An array of type `MemberInfo` containing all the members of the current class and its base class meeting the specified criteria.</returns>
  public MemberInfo[] GetMember(string name, MemberTypes type, BindingFlags bindingAttr);

  /// <summary>Returns members specified by `bindingAttr`.</summary>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <returns>An array of type `MemberInfo` containing all the members of the current class and its base classes that meet the `bindingAttr` filter.</returns>
  public MemberInfo[] GetMembers(BindingFlags bindingAttr);

  /// <summary>Searches for the `System.Reflection.MemberInfo` on the current `System.Type` that matches the specified `System.Reflection.MemberInfo`.</summary>
  /// <param name="member">The `System.Reflection.MemberInfo` to find on the current `System.Type`.</param>
  /// <exception cref="T:System.ArgumentNullException">`member` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`member` does not match a member on the current `System.Type`.</exception>
  /// <returns>An object representing the member on the current `System.Type` that matches the specified member.</returns>
  public MemberInfo GetMemberWithSameMetadataDefinitionAs(MemberInfo member);

  /// <summary>Returns an array of `System.Reflection.MethodInfo` objects representing specified methods of the type wrapped by the current `System.Reflection.TypeDelegator`.</summary>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <returns>An array of `MethodInfo` objects representing the methods defined on this `TypeDelegator`.</returns>
  public MethodInfo[] GetMethods(BindingFlags bindingAttr);

  /// <summary>Returns a nested type specified by `name` and in `bindingAttr` that are declared or inherited by the type represented by the current `System.Reflection.TypeDelegator`.</summary>
  /// <param name="name">The nested type's name.</param>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <returns>A `Type` object representing the nested type.</returns>
  public Type GetNestedType(string name, BindingFlags bindingAttr);

  /// <summary>Returns the nested types specified in `bindingAttr` that are declared or inherited by the type wrapped by the current `System.Reflection.TypeDelegator`.</summary>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <returns>An array of type `Type` containing the nested types.</returns>
  public Type[] GetNestedTypes(BindingFlags bindingAttr);

  /// <summary>Call `GetNullableUnderlyingType()` to obtain a `Type` value.</summary>
  public Type GetNullableUnderlyingType();

  /// <summary>Returns an array of `System.Reflection.PropertyInfo` objects representing properties of the type wrapped by the current `System.Reflection.TypeDelegator`.</summary>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of zero or more bit flags from `System.Reflection.BindingFlags`.</param>
  /// <returns>An array of `PropertyInfo` objects representing properties defined on this `TypeDelegator`.</returns>
  public PropertyInfo[] GetProperties(BindingFlags bindingAttr);

  /// <summary>Invokes the specified member. The method that is to be invoked must be accessible and provide the most specific match with the specified argument list, under the constraints of the specified binder and invocation attributes.</summary>
  /// <param name="name">The name of the member to invoke. This may be a constructor, method, property, or field. If an empty string ("") is passed, the default member is invoked.</param>
  /// <param name="invokeAttr">The invocation attribute. This must be one of the following `System.Reflection.BindingFlags` : `InvokeMethod`, `CreateInstance`, `Static`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. A suitable invocation attribute must be specified. If a static member is to be invoked, the `Static` flag must be set.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `MemberInfo` objects via reflection. If `binder` is `null`, the default binder is used. See `System.Reflection.Binder`.</param>
  /// <param name="target">The object on which to invoke the specified member.</param>
  /// <param name="args">An array of type `Object` that contains the number, order, and type of the parameters of the member to be invoked. If `args` contains an uninitialized `Object`, it is treated as empty, which, with the default binder, can be widened to 0, 0.0 or a string.</param>
  /// <param name="modifiers">An array of type `ParameterModifier` that is the same length as `args`, with elements that represent the attributes associated with the arguments of the member to be invoked. A parameter has attributes associated with it in the member's signature. For ByRef, use `ParameterModifier.ByRef`, and for none, use `ParameterModifier.None`. The default binder does exact matching on these. Attributes such as `In` and `InOut` are not used in binding, and can be viewed using `ParameterInfo`.</param>
  /// <param name="culture">An instance of `CultureInfo` used to govern the coercion of types. This is necessary, for example, to convert a string that represents 1000 to a `System.Double` value, since 1000 is represented differently by different cultures. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread's `System.Globalization.CultureInfo` is used.</param>
  /// <param name="namedParameters">A string array containing parameter names that match up, starting at element zero, with the `args` array. There must be no holes in the array. If `args`. `Length` is greater than `namedParameters`. `Length`, the remaining parameters are filled in order.</param>
  /// <returns>An `Object` representing the return value of the invoked member.</returns>
  public object InvokeMember(string name, BindingFlags invokeAttr, Binder binder, object target, object[] args, ParameterModifier[] modifiers, CultureInfo culture, string[] namedParameters);

  /// <summary>Returns a value that indicates whether the specified type can be assigned to this type.</summary>
  /// <param name="typeInfo">The type to check.</param>
  /// <returns>`true` if the specified type can be assigned to this type; otherwise, `false`.</returns>
  public bool IsAssignableFrom(TypeInfo typeInfo);

  /// <summary>Indicates whether a custom attribute identified by `attributeType` is defined.</summary>
  /// <param name="attributeType">Specifies whether to search this type's inheritance chain to find the attributes.</param>
  /// <param name="inherit">An array of custom attributes identified by type.</param>
  /// <exception cref="T:System.ArgumentException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.Reflection.ReflectionTypeLoadException">The custom attribute type cannot be loaded.</exception>
  /// <returns>`true` if a custom attribute identified by `attributeType` is defined; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);
}
