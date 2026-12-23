using System.Reflection;

/// <summary>Represents type declarations for class types, interface types, array types, value types, enumeration types, type parameters, generic type definitions, and open or closed constructed generic types.</summary>
public class TypeInfo : Type {

  /// <summary>Gets a collection of the constructors declared by the current type.</summary>
  /// <returns>A collection of the constructors declared by the current type.</returns>
  public IEnumerable<ConstructorInfo> DeclaredConstructors { get; }

  /// <summary>Gets a collection of the events defined by the current type.</summary>
  /// <returns>A collection of the events defined by the current type.</returns>
  public IEnumerable<EventInfo> DeclaredEvents { get; }

  /// <summary>Gets a collection of the fields defined by the current type.</summary>
  /// <returns>A collection of the fields defined by the current type.</returns>
  public IEnumerable<FieldInfo> DeclaredFields { get; }

  /// <summary>Gets a collection of the members defined by the current type.</summary>
  /// <returns>A collection of the members defined by the current type.</returns>
  public IEnumerable<MemberInfo> DeclaredMembers { get; }

  /// <summary>Gets a collection of the methods defined by the current type.</summary>
  /// <returns>A collection of the methods defined by the current type.</returns>
  public IEnumerable<MethodInfo> DeclaredMethods { get; }

  /// <summary>Gets a collection of the nested types defined by the current type.</summary>
  /// <returns>A collection of nested types defined by the current type.</returns>
  public IEnumerable<TypeInfo> DeclaredNestedTypes { get; }

  /// <summary>Gets a collection of the properties defined by the current type.</summary>
  /// <returns>A collection of the properties defined by the current type.</returns>
  public IEnumerable<PropertyInfo> DeclaredProperties { get; }

  /// <summary>Gets an array of the generic type parameters of the current instance.</summary>
  /// <returns>An array that contains the current instance's generic type parameters, or an array of `System.Array.Length` zero if the current instance has no generic type parameters.</returns>
  public Type[] GenericTypeParameters { get; }

  /// <summary>Gets a collection of the interfaces implemented by the current type.</summary>
  /// <returns>A collection of the interfaces implemented by the current type.</returns>
  public IEnumerable<Type> ImplementedInterfaces { get; }

  /// <summary>Returns the current type as a `System.Type` object.</summary>
  /// <returns>The current type.</returns>
  public Type AsType();

  /// <summary>Returns an object that represents the specified event declared by the current type.</summary>
  /// <param name="name">The name of the event.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object that represents the specified event, if found; otherwise, `null`.</returns>
  public EventInfo GetDeclaredEvent(string name);

  /// <summary>Returns an object that represents the specified field declared by the current type.</summary>
  /// <param name="name">The name of the field.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object that represents the specified field, if found; otherwise, `null`.</returns>
  public FieldInfo GetDeclaredField(string name);

  /// <summary>Returns an object that represents the specified method declared by the current type.</summary>
  /// <param name="name">The name of the method.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object that represents the specified method, if found; otherwise, `null`.</returns>
  public MethodInfo GetDeclaredMethod(string name);

  /// <summary>Returns a collection that contains all methods declared on the current type that match the specified name.</summary>
  /// <param name="name">The method name to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A collection that contains methods that match `name`.</returns>
  public IEnumerable<MethodInfo> GetDeclaredMethods(string name);

  /// <summary>Returns an object that represents the specified nested type declared by the current type.</summary>
  /// <param name="name">The name of the nested type.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object that represents the specified nested type, if found; otherwise, `null`.</returns>
  public TypeInfo GetDeclaredNestedType(string name);

  /// <summary>Returns an object that represents the specified property declared by the current type.</summary>
  /// <param name="name">The name of the property.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>An object that represents the specified property, if found; otherwise, `null`.</returns>
  public PropertyInfo GetDeclaredProperty(string name);

  /// <summary>Returns a value that indicates whether the specified type can be assigned to the current type.</summary>
  /// <param name="typeInfo">The type to check.</param>
  /// <returns>`true` if the specified type can be assigned to this type; otherwise, `false`.</returns>
  public bool IsAssignableFrom(TypeInfo typeInfo);
}
