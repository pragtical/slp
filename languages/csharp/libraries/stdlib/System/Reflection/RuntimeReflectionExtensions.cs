using System.Reflection;

/// <summary>Provides methods that retrieve information about types at run time.</summary>
public class RuntimeReflectionExtensions {

  /// <summary>Gets an object that represents the method represented by the specified delegate.</summary>
  /// <param name="del">The delegate to examine.</param>
  /// <exception cref="T:System.ArgumentNullException">`del` is `null`.</exception>
  /// <exception cref="T:System.MemberAccessException">The caller does not have access to the method represented by the delegate (for example, if the method is private).</exception>
  /// <returns>An object that represents the method.</returns>
  public static MethodInfo GetMethodInfo(Delegate del);

  /// <summary>Retrieves an object that represents the specified method on the direct or indirect base class where the method was first declared.</summary>
  /// <param name="method">The method to retrieve information about.</param>
  /// <exception cref="T:System.ArgumentNullException">`method` is `null`.</exception>
  /// <returns>An object that represents the specified method's initial declaration on a base class.</returns>
  public static MethodInfo GetRuntimeBaseDefinition(MethodInfo method);

  /// <summary>Retrieves an object that represents the specified event.</summary>
  /// <param name="type">The type that contains the event.</param>
  /// <param name="name">The name of the event.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `name` is `null`.</exception>
  /// <returns>An object that represents the specified event, or `null` if the event is not found.</returns>
  public static EventInfo GetRuntimeEvent(Type type, string name);

  /// <summary>Retrieves a collection that represents all the events defined on a specified type.</summary>
  /// <param name="type">The type that contains the events.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A collection of events for the specified type.</returns>
  public static IEnumerable<EventInfo> GetRuntimeEvents(Type type);

  /// <summary>Retrieves an object that represents a specified field.</summary>
  /// <param name="type">The type that contains the field.</param>
  /// <param name="name">The name of the field.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `name` is `null`.</exception>
  /// <returns>An object that represents the specified field, or `null` if the field is not found.</returns>
  public static FieldInfo GetRuntimeField(Type type, string name);

  /// <summary>Retrieves a collection that represents all the fields defined on a specified type.</summary>
  /// <param name="type">The type that contains the fields.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A collection of fields for the specified type.</returns>
  public static IEnumerable<FieldInfo> GetRuntimeFields(Type type);

  /// <summary>Returns an interface mapping for the specified type and the specified interface.</summary>
  /// <param name="typeInfo">The type to retrieve a mapping for.</param>
  /// <param name="interfaceType">The interface to retrieve a mapping for.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeInfo` is `null`. -or- `interfaceType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`interfaceType` is not implemented by `typeInfo`. -or- `interfaceType` does not refer to an interface. -or- `typeInfo` or `interfaceType` is an open generic type. -or- `interfaceType` is a generic interface, and `typeInfo` is an array type.</exception>
  /// <exception cref="T:System.InvalidOperationException">`typeInfo` represents a generic type parameter.</exception>
  /// <exception cref="T:System.NotSupportedException">`typeInfo` is a `System.Reflection.Emit.TypeBuilder` instance whose `System.Reflection.Emit.TypeBuilder.CreateType` method has not yet been called. -or- The invoked method is not supported in the base class. Derived classes must provide an implementation.</exception>
  /// <returns>An object that represents the interface mapping for the specified interface and type.</returns>
  public static InterfaceMapping GetRuntimeInterfaceMap(TypeInfo typeInfo, Type interfaceType);

  /// <summary>Retrieves an object that represents a specified method.</summary>
  /// <param name="type">The type that contains the method.</param>
  /// <param name="name">The name of the method.</param>
  /// <param name="parameters">An array that contains the method's parameters.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `name` is `null`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one method is found with the specified name.</exception>
  /// <returns>An object that represents the specified method, or `null` if the method is not found.</returns>
  public static MethodInfo GetRuntimeMethod(Type type, string name, Type[] parameters);

  /// <summary>Retrieves a collection that represents all methods defined on a specified type.</summary>
  /// <param name="type">The type that contains the methods.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A collection of methods for the specified type.</returns>
  public static IEnumerable<MethodInfo> GetRuntimeMethods(Type type);

  /// <summary>Retrieves a collection that represents all the properties defined on a specified type.</summary>
  /// <param name="type">The type that contains the properties.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A collection of properties for the specified type.</returns>
  public static IEnumerable<PropertyInfo> GetRuntimeProperties(Type type);

  /// <summary>Retrieves an object that represents a specified property.</summary>
  /// <param name="type">The type that contains the property.</param>
  /// <param name="name">The name of the property.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not a `RuntimeType`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one property with the requested name was found.</exception>
  /// <returns>An object that represents the specified property, or `null` if the property is not found.</returns>
  public static PropertyInfo GetRuntimeProperty(Type type, string name);
}
