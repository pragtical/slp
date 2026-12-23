using System.Reflection;

/// <summary>Discovers the attributes of a property and provides access to property metadata.</summary>
public class PropertyInfo : MemberInfo {

  /// <summary>Gets the attributes for this property.</summary>
  /// <returns>The attributes of this property.</returns>
  public PropertyAttributes Attributes { get; }

  /// <summary>Gets a value indicating whether the property can be read.</summary>
  /// <returns>`true` if this property can be read; otherwise, `false`.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value indicating whether the property can be written to.</summary>
  /// <returns>`true` if this property can be written to; otherwise, `false`.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets the `get` accessor for this property.</summary>
  /// <returns>The `get` accessor for this property.</returns>
  public MethodInfo GetMethod { get; }

  /// <summary>Gets a value indicating whether the property is the special name.</summary>
  /// <returns>`true` if this property is the special name; otherwise, `false`.</returns>
  public bool IsSpecialName { get; }

  /// <summary>Gets a `System.Reflection.MemberTypes` value indicating that this member is a property.</summary>
  /// <returns>A `System.Reflection.MemberTypes` value indicating that this member is a property.</returns>
  public MemberTypes MemberType { get; }

  /// <summary>Gets the type of this property.</summary>
  /// <returns>The type of this property.</returns>
  public Type PropertyType { get; }

  /// <summary>Gets the `set` accessor for this property.</summary>
  /// <returns>The `set` accessor for this property, or `null` if the property is read-only.</returns>
  public MethodInfo SetMethod { get; }

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns an array whose elements reflect the public `get` and `set` accessors of the property reflected by the current instance.</summary>
  /// <returns>An array of `System.Reflection.MethodInfo` objects that reflect the public `get` and `set` accessors of the property reflected by the current instance, if found; otherwise, this method returns an array with zero (0) elements.</returns>
  public MethodInfo[] GetAccessors();

  /// <summary>Returns an array whose elements reflect the public and, if specified, non-public `get` and `set` accessors of the property reflected by the current instance.</summary>
  /// <param name="nonPublic">Indicates whether non-public methods should be returned in the returned array. `true` if non-public methods are to be included; otherwise, `false`.</param>
  /// <returns>An array whose elements reflect the `get` and `set` accessors of the property reflected by the current instance. If `nonPublic` is `true`, this array contains public and non-public `get` and `set` accessors. If `nonPublic` is `false`, this array contains only public `get` and `set` accessors. If no accessors with the specified visibility are found, this method returns an array with zero (0) elements.</returns>
  public MethodInfo[] GetAccessors(bool nonPublic);

  /// <summary>Returns a literal value associated with the property by a compiler.</summary>
  /// <exception cref="T:System.InvalidOperationException">The Constant table in unmanaged metadata does not contain a constant value for the current property.</exception>
  /// <exception cref="T:System.FormatException">The type of the value is not one of the types permitted by the Common Language Specification (CLS). See the ECMA Partition II specification, Metadata.</exception>
  /// <returns>An `System.Object` that contains the literal value associated with the property. If the literal value is a class type with an element value of zero, the return value is `null`.</returns>
  public object GetConstantValue();

  /// <summary>Returns the public `get` accessor for this property.</summary>
  /// <returns>A `MethodInfo` object representing the public `get` accessor for this property, or `null` if the `get` accessor is non-public or does not exist.</returns>
  public MethodInfo GetGetMethod();

  /// <summary>When overridden in a derived class, returns the public or non-public `get` accessor for this property.</summary>
  /// <param name="nonPublic">Indicates whether a non-public `get` accessor should be returned. `true` if a non-public accessor is to be returned; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.SecurityException">The requested method is non-public and the caller does not have `System.Security.Permissions.ReflectionPermission` to reflect on this non-public method.</exception>
  /// <returns>A `MethodInfo` object representing the `get` accessor for this property, if `nonPublic` is `true`. Returns `null` if `nonPublic` is `false` and the `get` accessor is non-public, or if `nonPublic` is `true` but no `get` accessors exist.</returns>
  public MethodInfo GetGetMethod(bool nonPublic);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>When overridden in a derived class, returns an array of all the index parameters for the property.</summary>
  /// <returns>An array of type `ParameterInfo` containing the parameters for the indexes. If the property is not indexed, the array has 0 (zero) elements.</returns>
  public ParameterInfo[] GetIndexParameters();

  /// <summary>Gets the modified type of this property object.</summary>
  /// <returns>A modified type.</returns>
  public Type GetModifiedPropertyType();

  /// <summary>Returns an array of types representing the optional custom modifiers of the property.</summary>
  /// <returns>An array of `System.Type` objects that identify the optional custom modifiers of the current property, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsImplicitlyDereferenced`.</returns>
  public Type[] GetOptionalCustomModifiers();

  /// <summary>Returns a literal value associated with the property by a compiler.</summary>
  /// <exception cref="T:System.InvalidOperationException">The Constant table in unmanaged metadata does not contain a constant value for the current property.</exception>
  /// <exception cref="T:System.FormatException">The type of the value is not one of the types permitted by the Common Language Specification (CLS). See the ECMA Partition II specification, Metadata Logical Format: Other Structures, Element Types used in Signatures.</exception>
  /// <returns>An `System.Object` that contains the literal value associated with the property. If the literal value is a class type with an element value of zero, the return value is `null`.</returns>
  public object GetRawConstantValue();

  /// <summary>Returns an array of types representing the required custom modifiers of the property.</summary>
  /// <returns>An array of `System.Type` objects that identify the required custom modifiers of the current property, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsImplicitlyDereferenced`.</returns>
  public Type[] GetRequiredCustomModifiers();

  /// <summary>Returns the public `set` accessor for this property.</summary>
  /// <returns>The `MethodInfo` object representing the `Set` method for this property if the `set` accessor is public, or `null` if the `set` accessor is not public.</returns>
  public MethodInfo GetSetMethod();

  /// <summary>When overridden in a derived class, returns the `set` accessor for this property.</summary>
  /// <param name="nonPublic">Indicates whether the accessor should be returned if it is non-public. `true` if a non-public accessor is to be returned; otherwise, `false`.</param>
  /// <exception cref="T:System.Security.SecurityException">The requested method is non-public and the caller does not have `System.Security.Permissions.ReflectionPermission` to reflect on this non-public method.</exception>
  /// <returns>This property's `Set` method, or `null`, as shown in the following table. ``` Value`` Condition```` The `Set` method for this property.`` The `set` accessor is public, OR `nonPublic` is `true` and the `set` accessor is non-public.`````null````nonPublic` is `true`, but the property is read-only, OR `nonPublic` is `false` and the `set` accessor is non-public, OR there is no `set` accessor.```</returns>
  public MethodInfo GetSetMethod(bool nonPublic);

  /// <summary>Returns the property value of a specified object.</summary>
  /// <param name="obj">The object whose property value will be returned.</param>
  /// <returns>The property value of the specified object.</returns>
  public object GetValue(object obj);

  /// <summary>Returns the property value of a specified object with optional index values for indexed properties.</summary>
  /// <param name="obj">The object whose property value will be returned.</param>
  /// <param name="index">Optional index values for indexed properties. The indexes of indexed properties are zero-based. This value should be `null` for non-indexed properties.</param>
  /// <exception cref="T:System.ArgumentException">The `index` array does not contain the type of arguments needed. -or- The property's `get` accessor is not found.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The object does not match the target type, or a property is an instance property but `obj` is `null`. Note: In .NET for Windows Store apps or the Portable Class Library, catch `System.Exception` instead.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">The number of parameters in `index` does not match the number of parameters the indexed property takes.</exception>
  /// <exception cref="T:System.MethodAccessException">There was an illegal attempt to access a private or protected method inside a class. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">An error occurred while retrieving the property value. For example, an index value specified for an indexed property is out of range. The `System.Exception.InnerException` property indicates the reason for the error.</exception>
  /// <returns>The property value of the specified object.</returns>
  public object GetValue(object obj, object[] index);

  /// <summary>When overridden in a derived class, returns the property value of a specified object that has the specified binding, index, and culture-specific information.</summary>
  /// <param name="obj">The object whose property value will be returned.</param>
  /// <param name="invokeAttr">A bitwise combination of the following enumeration members that specify the invocation attribute: `InvokeMethod`, `CreateInstance`, `Static`, `GetField`, `SetField`, `GetProperty`, and `SetProperty`. You must specify a suitable invocation attribute. For example, to invoke a static member, set the `Static` flag.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `System.Reflection.MemberInfo` objects through reflection. If `binder` is `null`, the default binder is used.</param>
  /// <param name="index">Optional index values for indexed properties. This value should be `null` for non-indexed properties.</param>
  /// <param name="culture">The culture for which the resource is to be localized. If the resource is not localized for this culture, the `System.Globalization.CultureInfo.Parent` property will be called successively in search of a match. If this value is `null`, the culture-specific information is obtained from the `System.Globalization.CultureInfo.CurrentUICulture` property.</param>
  /// <exception cref="T:System.ArgumentException">The `index` array does not contain the type of arguments needed. -or- The property's `get` accessor is not found.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The object does not match the target type, or a property is an instance property but `obj` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">The number of parameters in `index` does not match the number of parameters the indexed property takes.</exception>
  /// <exception cref="T:System.MethodAccessException">There was an illegal attempt to access a private or protected method inside a class.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">An error occurred while retrieving the property value. For example, an index value specified for an indexed property is out of range. The `System.Exception.InnerException` property indicates the reason for the error.</exception>
  /// <returns>The property value of the specified object.</returns>
  public object GetValue(object obj, BindingFlags invokeAttr, Binder binder, object[] index, CultureInfo culture);

  /// <summary>Sets the property value of a specified object.</summary>
  /// <param name="obj">The object whose property value will be set.</param>
  /// <param name="value">The new property value.</param>
  /// <exception cref="T:System.ArgumentException">The property's `set` accessor is not found. -or- `value` cannot be converted to the type of `System.Reflection.PropertyInfo.PropertyType`.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The type of `obj` does not match the target type, or a property is an instance property but `obj` is `null`. Note: In .NET for Windows Store apps or the Portable Class Library, catch `System.Exception` instead.</exception>
  /// <exception cref="T:System.MethodAccessException">There was an illegal attempt to access a private or protected method inside a class. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">An error occurred while setting the property value. The `System.Exception.InnerException` property indicates the reason for the error.</exception>
  public void SetValue(object obj, object value);

  /// <summary>Sets the property value of a specified object with optional index values for index properties.</summary>
  /// <param name="obj">The object whose property value will be set.</param>
  /// <param name="value">The new property value.</param>
  /// <param name="index">Optional index values for indexed properties. This value should be `null` for non-indexed properties.</param>
  /// <exception cref="T:System.ArgumentException">The `index` array does not contain the type of arguments needed. -or- The property's `set` accessor is not found. -or- `value` cannot be converted to the type of `System.Reflection.PropertyInfo.PropertyType`.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The object does not match the target type, or a property is an instance property but `obj` is `null`. Note: In .NET for Windows Store apps or the Portable Class Library, catch `System.Exception` instead.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">The number of parameters in `index` does not match the number of parameters the indexed property takes.</exception>
  /// <exception cref="T:System.MethodAccessException">There was an illegal attempt to access a private or protected method inside a class. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">An error occurred while setting the property value. For example, an index value specified for an indexed property is out of range. The `System.Exception.InnerException` property indicates the reason for the error.</exception>
  public void SetValue(object obj, object value, object[] index);

  /// <summary>When overridden in a derived class, sets the property value for a specified object that has the specified binding, index, and culture-specific information.</summary>
  /// <param name="obj">The object whose property value will be set.</param>
  /// <param name="value">The new property value.</param>
  /// <param name="invokeAttr">A bitwise combination of the following enumeration members that specify the invocation attribute: `InvokeMethod`, `CreateInstance`, `Static`, `GetField`, `SetField`, `GetProperty`, or `SetProperty`. You must specify a suitable invocation attribute. For example, to invoke a static member, set the `Static` flag.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `System.Reflection.MemberInfo` objects through reflection. If `binder` is `null`, the default binder is used.</param>
  /// <param name="index">Optional index values for indexed properties. This value should be `null` for non-indexed properties.</param>
  /// <param name="culture">The culture for which the resource is to be localized. If the resource is not localized for this culture, the `System.Globalization.CultureInfo.Parent` property will be called successively in search of a match. If this value is `null`, the culture-specific information is obtained from the `System.Globalization.CultureInfo.CurrentUICulture` property.</param>
  /// <exception cref="T:System.ArgumentException">The `index` array does not contain the type of arguments needed. -or- The property's `set` accessor is not found. -or- `value` cannot be converted to the type of `System.Reflection.PropertyInfo.PropertyType`.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The object does not match the target type, or a property is an instance property but `obj` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">The number of parameters in `index` does not match the number of parameters the indexed property takes.</exception>
  /// <exception cref="T:System.MethodAccessException">There was an illegal attempt to access a private or protected method inside a class.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">An error occurred while setting the property value. For example, an index value specified for an indexed property is out of range. The `System.Exception.InnerException` property indicates the reason for the error.</exception>
  public void SetValue(object obj, object value, BindingFlags invokeAttr, Binder binder, object[] index, CultureInfo culture);
}
