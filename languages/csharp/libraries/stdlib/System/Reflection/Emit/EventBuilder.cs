using System.Reflection.Emit;

/// <summary>Defines events for a class.</summary>
public class EventBuilder {

  /// <summary>Adds one of the "other" methods associated with this event. "Other" methods are methods other than the "on" and "raise" methods associated with an event. This function can be called many times to add as many "other" methods.</summary>
  /// <param name="mdBuilder">A `MethodBuilder` object that represents the other method.</param>
  /// <exception cref="T:System.ArgumentNullException">`mdBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void AddOtherMethod(MethodBuilder mdBuilder);

  /// <summary>Sets the method used to subscribe to this event.</summary>
  /// <param name="mdBuilder">A `MethodBuilder` object that represents the method used to subscribe to this event.</param>
  /// <exception cref="T:System.ArgumentNullException">`mdBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void SetAddOnMethod(MethodBuilder mdBuilder);

  /// <summary>Set a custom attribute using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Sets a custom attribute using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class to describe the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);

  /// <summary>Sets the method used to raise this event.</summary>
  /// <param name="mdBuilder">A `MethodBuilder` object that represents the method used to raise this event.</param>
  /// <exception cref="T:System.ArgumentNullException">`mdBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void SetRaiseMethod(MethodBuilder mdBuilder);

  /// <summary>Sets the method used to unsubscribe to this event.</summary>
  /// <param name="mdBuilder">A `MethodBuilder` object that represents the method used to unsubscribe to this event.</param>
  /// <exception cref="T:System.ArgumentNullException">`mdBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void SetRemoveOnMethod(MethodBuilder mdBuilder);
}
