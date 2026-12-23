using System.Runtime.InteropServices;

/// <summary>Permits late-bound registration of an event handler.</summary>
public class ComAwareEventInfo : EventInfo {

  /// <summary>Gets the attributes for this event.</summary>
  /// <returns>The read-only attributes for this event.</returns>
  public EventAttributes Attributes { get; }

  /// <summary>Gets the class that declares this member.</summary>
  /// <returns>The `System.Type` object for the class that declares this member.</returns>
  public Type DeclaringType { get; }

  /// <summary>Gets the metadata token associated with the current `System.Runtime.InteropServices.ComAwareEventInfo` object.</summary>
  /// <returns>A 32-bit Integer that represents the metadata token.</returns>
  public int MetadataToken { get; }

  /// <summary>Gets the module associated with the current `System.Runtime.InteropServices.ComAwareEventInfo` object.</summary>
  /// <returns>The module associated with the current `System.Runtime.InteropServices.ComAwareEventInfo` object.</returns>
  public Module Module { get; }

  /// <summary>Gets the name of the current member.</summary>
  /// <returns>The name of this member.</returns>
  public string Name { get; }

  /// <summary>Gets the class object that was used to initialize this instance.</summary>
  /// <returns>The `System.Type` object that was used to initialize the current object.</returns>
  public Type ReflectedType { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.ComAwareEventInfo` class by using the specified type and a name of the event on the type.</summary>
  /// <param name="type">The type of object.</param>
  /// <param name="eventName">The name of an event on `type`.</param>
  public ComAwareEventInfo(Type type, string eventName);

  /// <summary>Attaches an event handler to a COM object.</summary>
  /// <param name="target">The target object that the event delegate should bind to.</param>
  /// <param name="handler">The event delegate.</param>
  public void AddEventHandler(object target, Delegate handler);

  /// <summary>Gets the method that was used to add an event handler delegate to the event source.</summary>
  /// <param name="nonPublic">`true` to return non-public methods; otherwise, `false`.</param>
  /// <exception cref="T:System.MethodAccessException">`nonPublic` is `true` and the method used to add an event handler delegate is non-public, but the caller does not have permission to reflect on non-public methods.</exception>
  /// <returns>The method that was used to add an event handler delegate to the event source.</returns>
  public MethodInfo GetAddMethod(bool nonPublic);

  /// <summary>When overridden in a derived class, gets an array that contains all the custom attributes that are applied to this member.</summary>
  /// <param name="inherit">`true` to search this member's inheritance chain to find the attributes; otherwise, `false`.</param>
  /// <exception cref="T:System.InvalidOperationException">This member belongs to a type that is loaded into the reflection-only context. See How to: Load Assemblies into the Reflection-Only Context.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An array that contains all the custom attributes, or an array that has no elements if no attributes were defined.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>When overridden in a derived class, gets an array that contains all the custom attributes of the specified type that are applied to this member.</summary>
  /// <param name="attributeType">The attribute type to search for. Only attributes that are assignable to this type can be returned.</param>
  /// <param name="inherit">`true` to search this member's inheritance chain to find the attributes; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This member belongs to a type that is loaded into the reflection-only context. See How to: Load Assemblies into the Reflection-Only Context</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An array that contains all the custom attributes of the specified type, or an array that has no elements if no attributes were defined.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns a list of `System.Reflection.CustomAttributeData` objects for the current `System.Runtime.InteropServices.ComAwareEventInfo`.</summary>
  /// <returns>A generic list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the current `System.Runtime.InteropServices.ComAwareEventInfo`.</returns>
  public IList<CustomAttributeData> GetCustomAttributesData();

  /// <summary>Returns the public or non-public methods that have been associated with an event in metadata.</summary>
  /// <param name="nonPublic">`true` to include non-public methods; otherwise, `false`.</param>
  /// <returns>An array representing the methods that have been associated with the event in metadata. If there are no such methods, an empty array is returned.</returns>
  public MethodInfo[] GetOtherMethods(bool nonPublic);

  /// <summary>When overridden in a derived class, returns the method that was called when the event was raised.</summary>
  /// <param name="nonPublic">`true` to return non-public methods; otherwise, `false`.</param>
  /// <exception cref="T:System.MethodAccessException">`nonPublic` is `true` and the method used to add an event handler delegate is non-public, but the caller does not have permission to reflect on non-public methods.</exception>
  /// <returns>The object that was called when the event was raised.</returns>
  public MethodInfo GetRaiseMethod(bool nonPublic);

  /// <summary>When overridden in a derived class, retrieves the `System.Reflection.MethodInfo` object for removing a method of the event.</summary>
  /// <param name="nonPublic">`true` to return non-public methods; otherwise, `false`.</param>
  /// <exception cref="T:System.MethodAccessException">`nonPublic` is `true` and the method used to add an event handler delegate is non-public, but the caller does not have permission to reflect on non-public methods.</exception>
  /// <returns>The method that was used to remove an event handler delegate from the event source.</returns>
  public MethodInfo GetRemoveMethod(bool nonPublic);

  /// <summary>Indicates whether one or more instances of the specified attribute are applied to this member.</summary>
  /// <param name="attributeType">The attribute type to search for.</param>
  /// <param name="inherit">`true` to search this member's inheritance chain to find the attributes; otherwise, `false`.</param>
  /// <returns>`true` if the specified attribute has been applied to this member; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Detaches an event handler from a COM object.</summary>
  /// <param name="target">The target object that the event delegate is bound to.</param>
  /// <param name="handler">The event delegate.</param>
  /// <exception cref="T:System.InvalidOperationException">The event does not have a public `remove` accessor.</exception>
  /// <exception cref="T:System.ArgumentException">The handler that was passed in cannot be used.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The `target` parameter is `null` and the event is not static. -or- The `System.Reflection.EventInfo` is not declared on the target. Note: In .NET for Windows Store apps or the Portable Class Library, catch `System.Exception` instead.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have access permission to the member. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  public void RemoveEventHandler(object target, Delegate handler);
}
