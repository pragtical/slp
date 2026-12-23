using System.Reflection;

/// <summary>Discovers the attributes of an event and provides access to event metadata.</summary>
public class EventInfo : MemberInfo {

  /// <summary>Gets the `System.Reflection.MethodInfo` object for the `System.Reflection.EventInfo.AddEventHandler(System.Object,System.Delegate)` method of the event, including non-public methods.</summary>
  /// <returns>The `System.Reflection.MethodInfo` object for the `System.Reflection.EventInfo.AddEventHandler(System.Object,System.Delegate)` method.</returns>
  public MethodInfo AddMethod { get; }

  /// <summary>Gets the attributes for this event.</summary>
  /// <returns>The read-only attributes for this event.</returns>
  public EventAttributes Attributes { get; }

  /// <summary>Gets the `Type` object of the underlying event-handler delegate associated with this event.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A read-only `Type` object representing the delegate event handler.</returns>
  public Type EventHandlerType { get; }

  /// <summary>Gets a value indicating whether the event is multicast.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>`true` if the delegate is an instance of a multicast delegate; otherwise, `false`.</returns>
  public bool IsMulticast { get; }

  /// <summary>Gets a value indicating whether the `EventInfo` has a name with a special meaning.</summary>
  /// <returns>`true` if this event has a special name; otherwise, `false`.</returns>
  public bool IsSpecialName { get; }

  /// <summary>Gets a `System.Reflection.MemberTypes` value indicating that this member is an event.</summary>
  /// <returns>A `System.Reflection.MemberTypes` value indicating that this member is an event.</returns>
  public MemberTypes MemberType { get; }

  /// <summary>Gets the method that is called when the event is raised, including non-public methods.</summary>
  /// <returns>The method that is called when the event is raised.</returns>
  public MethodInfo RaiseMethod { get; }

  /// <summary>Gets the `MethodInfo` object for removing a method of the event, including non-public methods.</summary>
  /// <returns>The `MethodInfo` object for removing a method of the event.</returns>
  public MethodInfo RemoveMethod { get; }

  /// <summary>Adds an event handler to an event source.</summary>
  /// <param name="target">The event source.</param>
  /// <param name="handler">Encapsulates a method or methods to be invoked when the event is raised by the target.</param>
  /// <exception cref="T:System.InvalidOperationException">The event does not have a public `add` accessor.</exception>
  /// <exception cref="T:System.ArgumentException">The handler that was passed in cannot be used.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have access permission to the member. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The `target` parameter is `null` and the event is not static. -or- The `System.Reflection.EventInfo` is not declared on the target. Note: In .NET for Windows Store apps or the Portable Class Library, catch `System.Exception` instead.</exception>
  public void AddEventHandler(object target, Delegate handler);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the method used to add an event handler delegate to the event source.</summary>
  /// <returns>A `System.Reflection.MethodInfo` object representing the method used to add an event handler delegate to the event source.</returns>
  public MethodInfo GetAddMethod();

  /// <summary>When overridden in a derived class, retrieves the `MethodInfo` object for the `System.Reflection.EventInfo.AddEventHandler(System.Object,System.Delegate)` method of the event, specifying whether to return non-public methods.</summary>
  /// <param name="nonPublic">`true` if non-public methods can be returned; otherwise, `false`.</param>
  /// <exception cref="T:System.MethodAccessException">`nonPublic` is `true`, the method used to add an event handler delegate is non-public, and the caller does not have permission to reflect on non-public methods.</exception>
  /// <returns>A `System.Reflection.MethodInfo` object representing the method used to add an event handler delegate to the event source.</returns>
  public MethodInfo GetAddMethod(bool nonPublic);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the public methods that have been associated with an event in metadata using the `.other` directive.</summary>
  /// <returns>An array representing the public methods that have been associated with the event in metadata by using the `.other` directive. If there are no such public methods, an empty array is returned.</returns>
  public MethodInfo[] GetOtherMethods();

  /// <summary>Returns the methods that have been associated with the event in metadata using the `.other` directive, specifying whether to include non-public methods.</summary>
  /// <param name="nonPublic">`true` to include non-public methods; otherwise, `false`.</param>
  /// <exception cref="T:System.NotImplementedException">This method is not implemented.</exception>
  /// <returns>An array representing methods that have been associated with an event in metadata by using the `.other` directive. If there are no methods matching the specification, an empty array is returned.</returns>
  public MethodInfo[] GetOtherMethods(bool nonPublic);

  /// <summary>Returns the method that is called when the event is raised.</summary>
  /// <returns>The method that is called when the event is raised.</returns>
  public MethodInfo GetRaiseMethod();

  /// <summary>When overridden in a derived class, returns the method that is called when the event is raised, specifying whether to return non-public methods.</summary>
  /// <param name="nonPublic">`true` if non-public methods can be returned; otherwise, `false`.</param>
  /// <exception cref="T:System.MethodAccessException">`nonPublic` is `true`, the method used to add an event handler delegate is non-public, and the caller does not have permission to reflect on non-public methods.</exception>
  /// <returns>A `MethodInfo` object that was called when the event was raised.</returns>
  public MethodInfo GetRaiseMethod(bool nonPublic);

  /// <summary>Returns the method used to remove an event handler delegate from the event source.</summary>
  /// <returns>A `System.Reflection.MethodInfo` object representing the method used to remove an event handler delegate from the event source.</returns>
  public MethodInfo GetRemoveMethod();

  /// <summary>When overridden in a derived class, retrieves the `MethodInfo` object for removing a method of the event, specifying whether to return non-public methods.</summary>
  /// <param name="nonPublic">`true` if non-public methods can be returned; otherwise, `false`.</param>
  /// <exception cref="T:System.MethodAccessException">`nonPublic` is `true`, the method used to add an event handler delegate is non-public, and the caller does not have permission to reflect on non-public methods.</exception>
  /// <returns>A `System.Reflection.MethodInfo` object representing the method used to remove an event handler delegate from the event source.</returns>
  public MethodInfo GetRemoveMethod(bool nonPublic);

  /// <summary>Removes an event handler from an event source.</summary>
  /// <param name="target">The event source.</param>
  /// <param name="handler">The delegate to be disassociated from the events raised by target.</param>
  /// <exception cref="T:System.InvalidOperationException">The event does not have a public `remove` accessor.</exception>
  /// <exception cref="T:System.ArgumentException">The handler that was passed in cannot be used.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The `target` parameter is `null` and the event is not static. -or- The `System.Reflection.EventInfo` is not declared on the target. Note: In .NET for Windows Store apps or the Portable Class Library, catch `System.Exception` instead.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have access permission to the member. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  public void RemoveEventHandler(object target, Delegate handler);
}
