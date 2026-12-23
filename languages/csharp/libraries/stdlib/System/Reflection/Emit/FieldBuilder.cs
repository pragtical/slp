using System.Reflection.Emit;

/// <summary>Defines and represents a field. This class cannot be inherited.</summary>
public class FieldBuilder : FieldInfo {

  /// <summary>Indicates the attributes of this field. This property is read-only.</summary>
  /// <returns>The attributes of this field.</returns>
  public FieldAttributes Attributes { get; }

  /// <summary>Indicates a reference to the `System.Type` object for the type that declares this field. This property is read-only.</summary>
  /// <returns>A reference to the `System.Type` object for the type that declares this field.</returns>
  public Type DeclaringType { get; }

  /// <summary>Indicates the internal metadata handle for this field. This property is read-only.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>The internal metadata handle for this field.</returns>
  public RuntimeFieldHandle FieldHandle { get; }

  /// <summary>Indicates the `System.Type` object that represents the type of this field. This property is read-only.</summary>
  /// <returns>The `System.Type` object that represents the type of this field.</returns>
  public Type FieldType { get; }

  /// <summary>Gets a token that identifies the current dynamic module in metadata.</summary>
  /// <returns>An integer token that identifies the current module in metadata.</returns>
  public int MetadataToken { get; }

  /// <summary>Gets the module in which the type that contains this field is being defined.</summary>
  /// <returns>A `System.Reflection.Module` that represents the dynamic module in which this field is being defined.</returns>
  public Module Module { get; }

  /// <summary>Indicates the name of this field. This property is read-only.</summary>
  /// <returns>A `System.String` containing the name of this field.</returns>
  public string Name { get; }

  /// <summary>Indicates the reference to the `System.Type` object from which this object was obtained. This property is read-only.</summary>
  /// <returns>A reference to the `System.Type` object from which this instance was obtained.</returns>
  public Type ReflectedType { get; }

  /// <summary>Returns all the custom attributes defined for this field.</summary>
  /// <param name="inherit">Controls inheritance of custom attributes from base classes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>An array of type `System.Object` representing all the custom attributes of the constructor represented by this `System.Reflection.Emit.FieldBuilder` instance.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns all the custom attributes defined for this field identified by the given type.</summary>
  /// <param name="attributeType">The custom attribute type.</param>
  /// <param name="inherit">Controls inheritance of custom attributes from base classes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>An array of type `System.Object` representing all the custom attributes of the constructor represented by this `System.Reflection.Emit.FieldBuilder` instance.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Retrieves the value of the field supported by the given object.</summary>
  /// <param name="obj">The object on which to access the field.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>An `System.Object` containing the value of the field reflected by this instance.</returns>
  public object GetValue(object obj);

  /// <summary>Indicates whether an attribute having the specified type is defined on a field.</summary>
  /// <param name="attributeType">The type of the attribute.</param>
  /// <param name="inherit">Controls inheritance of custom attributes from base classes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported. Retrieve the field using `System.Type.GetField(System.String,System.Reflection.BindingFlags)` and call `System.Reflection.MemberInfo.IsDefined(System.Type,System.Boolean)` on the returned `System.Reflection.FieldInfo`.</exception>
  /// <returns>`true` if one or more instance of `attributeType` is defined on this field; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Sets the default value of this field.</summary>
  /// <param name="defaultValue">The new default value for this field.</param>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <exception cref="T:System.ArgumentException">The field is not one of the supported types. -or- The type of `defaultValue` does not match the type of the field. -or- The field is of type `System.Object` or other reference type, `defaultValue` is not `null`, and the value cannot be assigned to the reference type.</exception>
  public void SetConstant(object defaultValue);

  /// <summary>Sets a custom attribute using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The parent type of this field is complete.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Sets a custom attribute using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class to define the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The parent type of this field is complete.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);

  /// <summary>Specifies the field layout.</summary>
  /// <param name="iOffset">The offset of the field within the type containing this field.</param>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <exception cref="T:System.ArgumentException">`iOffset` is less than zero.</exception>
  public void SetOffset(int iOffset);

  /// <summary>Sets the value of the field supported by the given object.</summary>
  /// <param name="obj">The object on which to access the field.</param>
  /// <param name="val">The value to assign to the field.</param>
  /// <param name="invokeAttr">A member of `IBinder` that specifies the type of binding that is desired (for example, IBinder.CreateInstance, IBinder.ExactBinding).</param>
  /// <param name="binder">A set of properties and enabling for binding, coercion of argument types, and invocation of members using reflection. If binder is null, then IBinder.DefaultBinding is used.</param>
  /// <param name="culture">The software preferences of a particular culture.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  public void SetValue(object obj, object val, BindingFlags invokeAttr, Binder binder, CultureInfo culture);
}
