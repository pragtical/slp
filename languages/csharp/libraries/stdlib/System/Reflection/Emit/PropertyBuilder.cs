using System.Reflection.Emit;

/// <summary>Defines the properties for a type.</summary>
public class PropertyBuilder : PropertyInfo {

  /// <summary>Gets the attributes for this property.</summary>
  /// <returns>Attributes of this property.</returns>
  public PropertyAttributes Attributes { get; }

  /// <summary>Gets a value indicating whether the property can be read.</summary>
  /// <returns>`true` if this property can be read; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether the property can be written to.</summary>
  /// <returns>`true` if this property can be written to; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets the class that declares this member.</summary>
  /// <returns>The `Type` object for the class that declares this member.</returns>
  public Type DeclaringType { get; }

  /// <summary>Gets the module in which the type that declares the current property is being defined.</summary>
  /// <returns>The `System.Reflection.Module` in which the type that declares the current property is defined.</returns>
  public Module Module { get; }

  /// <summary>Gets the name of this member.</summary>
  /// <returns>A `System.String` containing the name of this member.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the field of this property.</summary>
  /// <returns>The type of this property.</returns>
  public Type PropertyType { get; }

  /// <summary>Gets the class object that was used to obtain this instance of `MemberInfo`.</summary>
  /// <returns>The `Type` object through which this `MemberInfo` object was obtained.</returns>
  public Type ReflectedType { get; }

  /// <summary>Adds one of the other methods associated with this property.</summary>
  /// <param name="mdBuilder">A `MethodBuilder` object that represents the other method.</param>
  /// <exception cref="T:System.ArgumentNullException">`mdBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void AddOtherMethod(MethodBuilder mdBuilder);

  /// <summary>Returns an array of the public and non-public `get` and `set` accessors on this property.</summary>
  /// <param name="nonPublic">Indicates whether non-public methods should be returned in the `MethodInfo` array. `true` if non-public methods are to be included; otherwise, `false`.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>An array of type `MethodInfo` containing the matching public or non-public accessors, or an empty array if matching accessors do not exist on this property.</returns>
  public MethodInfo[] GetAccessors(bool nonPublic);

  /// <summary>Returns an array of all the custom attributes for this property.</summary>
  /// <param name="inherit">If `true`, walks up this property's inheritance chain to find the custom attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>An array of all the custom attributes.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns an array of custom attributes identified by `System.Type`.</summary>
  /// <param name="attributeType">An array of custom attributes identified by type.</param>
  /// <param name="inherit">If `true`, walks up this property's inheritance chain to find the custom attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>An array of custom attributes defined on this reflected member, or `null` if no attributes are defined on this member.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns the public and non-public get accessor for this property.</summary>
  /// <param name="nonPublic">Indicates whether non-public get accessors should be returned. `true` if non-public methods are to be included; otherwise, `false`.</param>
  /// <returns>A `MethodInfo` object representing the get accessor for this property, if `nonPublic` is `true`. Returns `null` if `nonPublic` is `false` and the get accessor is non-public, or if `nonPublic` is `true` but no get accessors exist.</returns>
  public MethodInfo GetGetMethod(bool nonPublic);

  /// <summary>Returns an array of all the index parameters for the property.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>An array of type `ParameterInfo` containing the parameters for the indexes.</returns>
  public ParameterInfo[] GetIndexParameters();

  /// <summary>Returns the set accessor for this property.</summary>
  /// <param name="nonPublic">Indicates whether the accessor should be returned if it is non-public. `true` if non-public methods are to be included; otherwise, `false`.</param>
  /// <returns>The property's `Set` method, or `null`, as shown in the following table. ``` Value`` Condition```` A `System.Reflection.MethodInfo` object representing the Set method for this property.`` The set accessor is public. `nonPublic` is true and non-public methods can be returned.```` null```nonPublic` is true, but the property is read-only. `nonPublic` is false and the set accessor is non-public.```</returns>
  public MethodInfo GetSetMethod(bool nonPublic);

  /// <summary>Gets the value of the indexed property by calling the property's getter method.</summary>
  /// <param name="obj">The object whose property value will be returned.</param>
  /// <param name="index">Optional index values for indexed properties. This value should be `null` for non-indexed properties.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>The value of the specified indexed property.</returns>
  public object GetValue(object obj, object[] index);

  /// <summary>Gets the value of a property having the specified binding, index, and `CultureInfo`.</summary>
  /// <param name="obj">The object whose property value will be returned.</param>
  /// <param name="invokeAttr">The invocation attribute. This must be a bit flag from `BindingFlags` : `InvokeMethod`, `CreateInstance`, `Static`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. A suitable invocation attribute must be specified. If a static member is to be invoked, the `Static` flag of `BindingFlags` must be set.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `MemberInfo` objects using reflection. If `binder` is `null`, the default binder is used.</param>
  /// <param name="index">Optional index values for indexed properties. This value should be `null` for non-indexed properties.</param>
  /// <param name="culture">The `CultureInfo` object that represents the culture for which the resource is to be localized. Note that if the resource is not localized for this culture, the `CultureInfo.Parent` method will be called successively in search of a match. If this value is `null`, the `CultureInfo` is obtained from the `CultureInfo.CurrentUICulture` property.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>The property value for `obj`.</returns>
  public object GetValue(object obj, BindingFlags invokeAttr, Binder binder, object[] index, CultureInfo culture);

  /// <summary>Indicates whether one or more instance of `attributeType` is defined on this property.</summary>
  /// <param name="attributeType">The `Type` object to which the custom attributes are applied.</param>
  /// <param name="inherit">Specifies whether to walk up this property's inheritance chain to find the custom attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>`true` if one or more instance of `attributeType` is defined on this property; otherwise `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Sets the default value of this property.</summary>
  /// <param name="defaultValue">The default value of this property.</param>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  /// <exception cref="T:System.ArgumentException">The property is not one of the supported types. -or- The type of `defaultValue` does not match the type of the property. -or- The property is of type `System.Object` or other reference type, `defaultValue` is not `null`, and the value cannot be assigned to the reference type.</exception>
  public void SetConstant(object defaultValue);

  /// <summary>Set a custom attribute using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Set a custom attribute using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class to define the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">if `System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);

  /// <summary>Sets the method that gets the property value.</summary>
  /// <param name="mdBuilder">A `MethodBuilder` object that represents the method that gets the property value.</param>
  /// <exception cref="T:System.ArgumentNullException">`mdBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void SetGetMethod(MethodBuilder mdBuilder);

  /// <summary>Sets the method that sets the property value.</summary>
  /// <param name="mdBuilder">A `MethodBuilder` object that represents the method that sets the property value.</param>
  /// <exception cref="T:System.ArgumentNullException">`mdBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been called on the enclosing type.</exception>
  public void SetSetMethod(MethodBuilder mdBuilder);

  /// <summary>Sets the value of the property with optional index values for index properties.</summary>
  /// <param name="obj">The object whose property value will be set.</param>
  /// <param name="value">The new value for this property.</param>
  /// <param name="index">Optional index values for indexed properties. This value should be `null` for non-indexed properties.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  public void SetValue(object obj, object value, object[] index);

  /// <summary>Sets the property value for the given object to the given value.</summary>
  /// <param name="obj">The object whose property value will be returned.</param>
  /// <param name="value">The new value for this property.</param>
  /// <param name="invokeAttr">The invocation attribute. This must be a bit flag from `BindingFlags` : `InvokeMethod`, `CreateInstance`, `Static`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. A suitable invocation attribute must be specified. If a static member is to be invoked, the `Static` flag of `BindingFlags` must be set.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `MemberInfo` objects using reflection. If `binder` is `null`, the default binder is used.</param>
  /// <param name="index">Optional index values for indexed properties. This value should be `null` for non-indexed properties.</param>
  /// <param name="culture">The `CultureInfo` object that represents the culture for which the resource is to be localized. Note that if the resource is not localized for this culture, the `CultureInfo.Parent` method will be called successively in search of a match. If this value is `null`, the `CultureInfo` is obtained from the `CultureInfo.CurrentUICulture` property.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  public void SetValue(object obj, object value, BindingFlags invokeAttr, Binder binder, object[] index, CultureInfo culture);
}
