using System.Reflection.Emit;

/// <summary>Defines and creates generic type parameters for dynamically defined generic types and methods. This class cannot be inherited.</summary>
public class GenericTypeParameterBuilder : TypeInfo {

  /// <summary>Gets an `System.Reflection.Assembly` object representing the dynamic assembly that contains the generic type definition the current type parameter belongs to.</summary>
  /// <returns>An `System.Reflection.Assembly` object representing the dynamic assembly that contains the generic type definition the current type parameter belongs to.</returns>
  public Assembly Assembly { get; }

  /// <summary>Gets `null` in all cases.</summary>
  /// <returns>A null reference (`Nothing` in Visual Basic) in all cases.</returns>
  public string AssemblyQualifiedName { get; }

  /// <summary>Gets the base type constraint of the current generic type parameter.</summary>
  /// <returns>A `System.Type` object that represents the base type constraint of the generic type parameter, or `null` if the type parameter has no base type constraint.</returns>
  public Type BaseType { get; }

  /// <summary>Gets `true` in all cases.</summary>
  /// <returns>`true` in all cases.</returns>
  public bool ContainsGenericParameters { get; }

  /// <summary>Gets a `System.Reflection.MethodInfo` that represents the declaring method, if the current `System.Reflection.Emit.GenericTypeParameterBuilder` represents a type parameter of a generic method.</summary>
  /// <returns>A `System.Reflection.MethodInfo` that represents the declaring method, if the current `System.Reflection.Emit.GenericTypeParameterBuilder` represents a type parameter of a generic method; otherwise, `null`.</returns>
  public MethodBase DeclaringMethod { get; }

  /// <summary>Gets the generic type definition or generic method definition to which the generic type parameter belongs.</summary>
  /// <returns>If the type parameter belongs to a generic type, a `System.Type` object representing that generic type; if the type parameter belongs to a generic method, a `System.Type` object representing that type that declared that generic method.</returns>
  public Type DeclaringType { get; }

  /// <summary>Gets `null` in all cases.</summary>
  /// <returns>A null reference (`Nothing` in Visual Basic) in all cases.</returns>
  public string FullName { get; }

  /// <summary>Gets a combination of `System.Reflection.GenericParameterAttributes` flags that describe the covariance and special constraints of the current generic type parameter.</summary>
  /// <returns>A bitwise combination of values that describes the covariance and special constraints of the current generic type parameter.</returns>
  public GenericParameterAttributes GenericParameterAttributes { get; }

  /// <summary>Gets the position of the type parameter in the type parameter list of the generic type or method that declared the parameter.</summary>
  /// <returns>The position of the type parameter in the type parameter list of the generic type or method that declared the parameter.</returns>
  public int GenericParameterPosition { get; }

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public Guid GUID { get; }

  /// <summary>Gets a value that indicates whether the type is a byref-like structure.</summary>
  /// <returns>`true` if the `System.Type` is a byref-like structure; otherwise, `false`.</returns>
  public bool IsByRefLike { get; }

  /// <summary>Gets a value that indicates whether this object represents a constructed generic type.</summary>
  /// <returns>`true` if this object represents a constructed generic type; otherwise, `false`.</returns>
  public bool IsConstructedGenericType { get; }

  /// <summary>Gets `true` in all cases.</summary>
  /// <returns>`true` in all cases.</returns>
  public bool IsGenericParameter { get; }

  /// <summary>Returns `false` in all cases.</summary>
  /// <returns>`false` in all cases.</returns>
  public bool IsGenericType { get; }

  /// <summary>Gets `false` in all cases.</summary>
  /// <returns>`false` in all cases.</returns>
  public bool IsGenericTypeDefinition { get; }

  /// <summary>Gets a value that indicates whether the type is an array type that can represent only a single-dimensional array with a zero lower bound.</summary>
  /// <returns>`true` if the current `System.Type` is an array type that can represent only a single-dimensional array with a zero lower bound; otherwise, `false`.</returns>
  public bool IsSZArray { get; }

  /// <summary>Gets a value that indicates whether the type is a type definition.</summary>
  /// <returns>`true` if the current `System.Type` is a type definition; otherwise, `false`.</returns>
  public bool IsTypeDefinition { get; }

  /// <summary>Gets a token that identifies the current dynamic module in metadata.</summary>
  /// <returns>An integer token that identifies the current module in metadata.</returns>
  public int MetadataToken { get; }

  /// <summary>Gets the dynamic module that contains the generic type parameter.</summary>
  /// <returns>A `System.Reflection.Module` object that represents the dynamic module that contains the generic type parameter.</returns>
  public Module Module { get; }

  /// <summary>Gets the name of the generic type parameter.</summary>
  /// <returns>The name of the generic type parameter.</returns>
  public string Name { get; }

  /// <summary>Gets `null` in all cases.</summary>
  /// <returns>A null reference (`Nothing` in Visual Basic) in all cases.</returns>
  public string Namespace { get; }

  /// <summary>Gets the `System.Type` object that was used to obtain the `System.Reflection.Emit.GenericTypeParameterBuilder`.</summary>
  /// <returns>The `System.Type` object that was used to obtain the `System.Reflection.Emit.GenericTypeParameterBuilder`.</returns>
  public Type ReflectedType { get; }

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public RuntimeTypeHandle TypeHandle { get; }

  /// <summary>Gets the current generic type parameter.</summary>
  /// <returns>The current `System.Reflection.Emit.GenericTypeParameterBuilder` object.</returns>
  public Type UnderlyingSystemType { get; }

  /// <summary>Tests whether the given object is an instance of `EventToken` and is equal to the current instance.</summary>
  /// <param name="o">The object to be compared with the current instance.</param>
  /// <returns>`true` if `o` is an instance of `EventToken` and equals the current instance; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public ConstructorInfo[] GetConstructors(BindingFlags bindingAttr);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="attributeType">The type of attribute to search for. Only attributes that are assignable to this type are returned.</param>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Throws a `System.NotSupportedException` in all cases.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>The type referred to by the current array type, pointer type, or `ByRef` type; or `null` if the current type is not an array type, is not a pointer type, and is not passed by reference.</returns>
  public Type GetElementType();

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="name">Not supported.</param>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public EventInfo GetEvent(string name, BindingFlags bindingAttr);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public EventInfo[] GetEvents();

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public EventInfo[] GetEvents(BindingFlags bindingAttr);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="name">Not supported.</param>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public FieldInfo GetField(string name, BindingFlags bindingAttr);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public FieldInfo[] GetFields(BindingFlags bindingAttr);

  /// <summary>Not valid for generic type parameters.</summary>
  /// <exception cref="T:System.InvalidOperationException">In all cases.</exception>
  /// <returns>Not valid for generic type parameters.</returns>
  public Type[] GetGenericArguments();

  /// <summary>Not valid for generic type parameters.</summary>
  /// <exception cref="T:System.InvalidOperationException">In all cases.</exception>
  /// <returns>Not valid for generic type parameters.</returns>
  public Type GetGenericTypeDefinition();

  /// <summary>Returns a 32-bit integer hash code for the current instance.</summary>
  /// <returns>A 32-bit integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="name">The name of the interface.</param>
  /// <param name="ignoreCase">`true` to search without regard for case; `false` to make a case-sensitive search.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public Type GetInterface(string name, bool ignoreCase);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="interfaceType">A `System.Type` object that represents the interface type for which the mapping is to be retrieved.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public InterfaceMapping GetInterfaceMap(Type interfaceType);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public Type[] GetInterfaces();

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="name">Not supported.</param>
  /// <param name="type">Not supported.</param>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public MemberInfo[] GetMember(string name, MemberTypes type, BindingFlags bindingAttr);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public MemberInfo[] GetMembers(BindingFlags bindingAttr);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public MethodInfo[] GetMethods(BindingFlags bindingAttr);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="name">Not supported.</param>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public Type GetNestedType(string name, BindingFlags bindingAttr);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public Type[] GetNestedTypes(BindingFlags bindingAttr);

  /// <summary>Call `GetNullableUnderlyingType()` to obtain a `Type` value.</summary>
  public Type GetNullableUnderlyingType();

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="bindingAttr">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public PropertyInfo[] GetProperties(BindingFlags bindingAttr);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="name">Not supported.</param>
  /// <param name="invokeAttr">Not supported.</param>
  /// <param name="binder">Not supported.</param>
  /// <param name="target">Not supported.</param>
  /// <param name="args">Not supported.</param>
  /// <param name="modifiers">Not supported.</param>
  /// <param name="culture">Not supported.</param>
  /// <param name="namedParameters">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public object InvokeMember(string name, BindingFlags invokeAttr, Binder binder, object target, object[] args, ParameterModifier[] modifiers, CultureInfo culture, string[] namedParameters);

  /// <summary>Throws a `System.NotSupportedException` exception in all cases.</summary>
  /// <param name="typeInfo">The object to test.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Throws a `System.NotSupportedException` exception in all cases.</returns>
  public bool IsAssignableFrom(TypeInfo typeInfo);

  /// <summary>Throws a `System.NotSupportedException` exception in all cases.</summary>
  /// <param name="c">The object to test.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Throws a `System.NotSupportedException` exception in all cases.</returns>
  public bool IsAssignableFrom(Type c);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="attributeType">Not supported.</param>
  /// <param name="inherit">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Not supported for incomplete generic type parameters.</summary>
  /// <param name="c">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  /// <returns>Not supported for incomplete generic type parameters.</returns>
  public bool IsSubclassOf(Type c);

  /// <summary>Returns the type of a one-dimensional array whose element type is the generic type parameter.</summary>
  /// <returns>A `System.Type` object that represents the type of a one-dimensional array whose element type is the generic type parameter.</returns>
  public Type MakeArrayType();

  /// <summary>Returns the type of an array whose element type is the generic type parameter, with the specified number of dimensions.</summary>
  /// <param name="rank">The number of dimensions for the array.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`rank` is not a valid number of dimensions. For example, its value is less than 1.</exception>
  /// <returns>A `System.Type` object that represents the type of an array whose element type is the generic type parameter, with the specified number of dimensions.</returns>
  public Type MakeArrayType(int rank);

  /// <summary>Returns a `System.Type` object that represents the current generic type parameter when passed as a reference parameter.</summary>
  /// <returns>A `System.Type` object that represents the current generic type parameter when passed as a reference parameter.</returns>
  public Type MakeByRefType();

  /// <summary>Not valid for incomplete generic type parameters.</summary>
  /// <param name="typeArguments">An array of type arguments.</param>
  /// <exception cref="T:System.InvalidOperationException">In all cases.</exception>
  /// <returns>This method is invalid for incomplete generic type parameters.</returns>
  public Type MakeGenericType(params Type[] typeArguments);

  /// <summary>Returns a `System.Type` object that represents a pointer to the current generic type parameter.</summary>
  /// <returns>A `System.Type` object that represents a pointer to the current generic type parameter.</returns>
  public Type MakePointerType();

  /// <summary>Sets the base type that a type must inherit in order to be substituted for the type parameter.</summary>
  /// <param name="baseTypeConstraint">The `System.Type` that must be inherited by any type that is to be substituted for the type parameter.</param>
  public void SetBaseTypeConstraint(Type baseTypeConstraint);

  /// <summary>Sets a custom attribute using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` is `null`. -or- `binaryAttribute` is a null reference.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Set a custom attribute using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class that defines the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);

  /// <summary>Sets the variance characteristics and special constraints of the generic parameter, such as the parameterless constructor constraint.</summary>
  /// <param name="genericParameterAttributes">A bitwise combination of `System.Reflection.GenericParameterAttributes` values that represent the variance characteristics and special constraints of the generic type parameter.</param>
  public void SetGenericParameterAttributes(GenericParameterAttributes genericParameterAttributes);

  /// <summary>Sets the interfaces a type must implement in order to be substituted for the type parameter.</summary>
  /// <param name="interfaceConstraints">An array of `System.Type` objects that represent the interfaces a type must implement in order to be substituted for the type parameter.</param>
  public void SetInterfaceConstraints(params Type[] interfaceConstraints);

  /// <summary>Returns a string representation of the current generic type parameter.</summary>
  /// <returns>A string that contains the name of the generic type parameter.</returns>
  public string ToString();
}
