using System.Reflection;

/// <summary>Discovers the attributes of a field and provides access to field metadata.</summary>
public class FieldInfo : MemberInfo {

  /// <summary>Gets the attributes associated with this field.</summary>
  /// <returns>The `FieldAttributes` for this field.</returns>
  public FieldAttributes Attributes { get; }

  /// <summary>Gets a `RuntimeFieldHandle`, which is a handle to the internal metadata representation of a field.</summary>
  /// <returns>A handle to the internal metadata representation of a field.</returns>
  public RuntimeFieldHandle FieldHandle { get; }

  /// <summary>Gets the type of this field object.</summary>
  /// <returns>The type of this field object.</returns>
  public Type FieldType { get; }

  /// <summary>Gets a value indicating whether the potential visibility of this field is described by `System.Reflection.FieldAttributes.Assembly`; that is, the field is visible at most to other types in the same assembly, and is not visible to derived types outside the assembly.</summary>
  /// <returns>`true` if the visibility of this field is exactly described by `System.Reflection.FieldAttributes.Assembly`; otherwise, `false`.</returns>
  public bool IsAssembly { get; }

  /// <summary>Gets a value indicating whether the visibility of this field is described by `System.Reflection.FieldAttributes.Family`; that is, the field is visible only within its class and derived classes.</summary>
  /// <returns>`true` if access to this field is exactly described by `System.Reflection.FieldAttributes.Family`; otherwise, `false`.</returns>
  public bool IsFamily { get; }

  /// <summary>Gets a value indicating whether the visibility of this field is described by `System.Reflection.FieldAttributes.FamANDAssem`; that is, the field can be accessed from derived classes, but only if they are in the same assembly.</summary>
  /// <returns>`true` if access to this field is exactly described by `System.Reflection.FieldAttributes.FamANDAssem`; otherwise, `false`.</returns>
  public bool IsFamilyAndAssembly { get; }

  /// <summary>Gets a value indicating whether the potential visibility of this field is described by `System.Reflection.FieldAttributes.FamORAssem`; that is, the field can be accessed by derived classes wherever they are, and by classes in the same assembly.</summary>
  /// <returns>`true` if access to this field is exactly described by `System.Reflection.FieldAttributes.FamORAssem`; otherwise, `false`.</returns>
  public bool IsFamilyOrAssembly { get; }

  /// <summary>Gets a value indicating whether the field can only be set in the body of the constructor.</summary>
  /// <returns>`true` if the field has the `InitOnly` attribute set; otherwise, `false`.</returns>
  public bool IsInitOnly { get; }

  /// <summary>Gets a value indicating whether the value is written at compile time and cannot be changed.</summary>
  /// <returns>`true` if the field has the `Literal` attribute set; otherwise, `false`.</returns>
  public bool IsLiteral { get; }

  /// <summary>Gets a value indicating whether this field has the `NotSerialized` attribute.</summary>
  /// <returns>`true` if the field has the `NotSerialized` attribute set; otherwise, `false`.</returns>
  public bool IsNotSerialized { get; }

  /// <summary>Gets a value indicating whether the corresponding `PinvokeImpl` attribute is set in `System.Reflection.FieldAttributes`.</summary>
  /// <returns>`true` if the `PinvokeImpl` attribute is set in `System.Reflection.FieldAttributes`; otherwise, `false`.</returns>
  public bool IsPinvokeImpl { get; }

  /// <summary>Gets a value indicating whether the field is private.</summary>
  /// <returns>`true` if the field is private; otherwise; `false`.</returns>
  public bool IsPrivate { get; }

  /// <summary>Gets a value indicating whether the field is public.</summary>
  /// <returns>`true` if this field is public; otherwise, `false`.</returns>
  public bool IsPublic { get; }

  /// <summary>Gets a value that indicates whether the current field is security-critical or security-safe-critical at the current trust level.</summary>
  /// <returns>`true` if the current field is security-critical or security-safe-critical at the current trust level; `false` if it is transparent.</returns>
  public bool IsSecurityCritical { get; }

  /// <summary>Gets a value that indicates whether the current field is security-safe-critical at the current trust level.</summary>
  /// <returns>`true` if the current field is security-safe-critical at the current trust level; `false` if it is security-critical or transparent.</returns>
  public bool IsSecuritySafeCritical { get; }

  /// <summary>Gets a value that indicates whether the current field is transparent at the current trust level.</summary>
  /// <returns>`true` if the field is security-transparent at the current trust level; otherwise, `false`.</returns>
  public bool IsSecurityTransparent { get; }

  /// <summary>Gets a value indicating whether the corresponding `SpecialName` attribute is set in the `System.Reflection.FieldAttributes` enumerator.</summary>
  /// <returns>`true` if the `SpecialName` attribute is set in `System.Reflection.FieldAttributes`; otherwise, `false`.</returns>
  public bool IsSpecialName { get; }

  /// <summary>Gets a value indicating whether the field is static.</summary>
  /// <returns>`true` if this field is static; otherwise, `false`.</returns>
  public bool IsStatic { get; }

  /// <summary>Gets a `System.Reflection.MemberTypes` value indicating that this member is a field.</summary>
  /// <returns>A `System.Reflection.MemberTypes` value indicating that this member is a field.</returns>
  public MemberTypes MemberType { get; }

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Gets a `System.Reflection.FieldInfo` for the field represented by the specified handle.</summary>
  /// <param name="handle">A `System.RuntimeFieldHandle` structure that contains the handle to the internal metadata representation of a field.</param>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid.</exception>
  /// <returns>A `System.Reflection.FieldInfo` object representing the field specified by `handle`.</returns>
  public static FieldInfo GetFieldFromHandle(RuntimeFieldHandle handle);

  /// <summary>Gets a `System.Reflection.FieldInfo` for the field represented by the specified handle, for the specified generic type.</summary>
  /// <param name="handle">A `System.RuntimeFieldHandle` structure that contains the handle to the internal metadata representation of a field.</param>
  /// <param name="declaringType">A `System.RuntimeTypeHandle` structure that contains the handle to the generic type that defines the field.</param>
  /// <exception cref="T:System.ArgumentException">`handle` is invalid. -or- `declaringType` is not compatible with `handle`. For example, `declaringType` is the runtime type handle of the generic type definition, and `handle` comes from a constructed type.</exception>
  /// <returns>A `System.Reflection.FieldInfo` object representing the field specified by `handle`, in the generic type specified by `declaringType`.</returns>
  public static FieldInfo GetFieldFromHandle(RuntimeFieldHandle handle, RuntimeTypeHandle declaringType);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets the modified type of this field object.</summary>
  /// <returns>A modified type.</returns>
  public Type GetModifiedFieldType();

  /// <summary>Gets an array of types that identify the optional custom modifiers of the field.</summary>
  /// <returns>An array of `System.Type` objects that identify the optional custom modifiers of the current field, such as `System.Runtime.CompilerServices.IsConst`.</returns>
  public Type[] GetOptionalCustomModifiers();

  /// <summary>Returns a literal value associated with the field by a compiler.</summary>
  /// <exception cref="T:System.InvalidOperationException">The Constant table in unmanaged metadata does not contain a constant value for the current field.</exception>
  /// <exception cref="T:System.FormatException">The type of the value is not one of the types permitted by the Common Language Specification (CLS). See the ECMA Partition II specification Metadata Logical Format: Other Structures, Element Types used in Signatures.</exception>
  /// <exception cref="T:System.NotSupportedException">The constant value for the field is not set.</exception>
  /// <returns>An `System.Object` that contains the literal value associated with the field. If the literal value is a class type with an element value of zero, the return value is `null`.</returns>
  public object GetRawConstantValue();

  /// <summary>Gets an array of types that identify the required custom modifiers of the property.</summary>
  /// <returns>An array of `System.Type` objects that identify the required custom modifiers of the current property, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsImplicitlyDereferenced`.</returns>
  public Type[] GetRequiredCustomModifiers();

  /// <summary>When overridden in a derived class, returns the value of a field supported by a given object.</summary>
  /// <param name="obj">The object whose field value will be returned.</param>
  /// <exception cref="T:System.Reflection.TargetException">The field is non-static and `obj` is `null`. Note: In .NET for Windows Store apps or the Portable Class Library, catch `System.Exception` instead.</exception>
  /// <exception cref="T:System.NotSupportedException">A field is marked literal, but the field does not have one of the accepted literal types.</exception>
  /// <exception cref="T:System.FieldAccessException">The caller does not have permission to access this field. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.ArgumentException">The method is neither declared nor inherited by the class of `obj`.</exception>
  /// <returns>An object containing the value of the field reflected by this instance.</returns>
  public object GetValue(object obj);

  /// <summary>Returns the value of a field supported by a given object.</summary>
  /// <param name="obj">A `System.TypedReference` structure that encapsulates a managed pointer to a location and a runtime representation of the type that might be stored at that location.</param>
  /// <exception cref="T:System.NotSupportedException">The caller requires the Common Language Specification (CLS) alternative, but called this method instead.</exception>
  /// <returns>An `Object` containing a field value.</returns>
  public object GetValueDirect(TypedReference obj);

  /// <summary>Sets the value of the field supported by the given object.</summary>
  /// <param name="obj">The object whose field value will be set.</param>
  /// <param name="value">The value to assign to the field.</param>
  /// <exception cref="T:System.FieldAccessException">The caller does not have permission to access this field. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The `obj` parameter is `null` and the field is an instance field. Note: In .NET for Windows Store apps or the Portable Class Library, catch `System.Exception` instead.</exception>
  /// <exception cref="T:System.ArgumentException">The field does not exist on the object. -or- The `value` parameter cannot be converted and stored in the field.</exception>
  public void SetValue(object obj, object value);

  /// <summary>When overridden in a derived class, sets the value of the field supported by the given object.</summary>
  /// <param name="obj">The object whose field value will be set.</param>
  /// <param name="value">The value to assign to the field.</param>
  /// <param name="invokeAttr">A field of `Binder` that specifies the type of binding that is desired (for example, `Binder.CreateInstance` or `Binder.ExactBinding`).</param>
  /// <param name="binder">A set of properties that enables the binding, coercion of argument types, and invocation of members through reflection. If `binder` is `null`, then `Binder.DefaultBinding` is used.</param>
  /// <param name="culture">The software preferences of a particular culture.</param>
  /// <exception cref="T:System.FieldAccessException">The caller does not have permission to access this field.</exception>
  /// <exception cref="T:System.Reflection.TargetException">The `obj` parameter is `null` and the field is an instance field.</exception>
  /// <exception cref="T:System.ArgumentException">The field does not exist on the object. -or- The `value` parameter cannot be converted and stored in the field.</exception>
  public void SetValue(object obj, object value, BindingFlags invokeAttr, Binder binder, CultureInfo culture);

  /// <summary>Sets the value of the field supported by the given object.</summary>
  /// <param name="obj">A `System.TypedReference` structure that encapsulates a managed pointer to a location and a runtime representation of the type that can be stored at that location.</param>
  /// <param name="value">The value to assign to the field.</param>
  /// <exception cref="T:System.NotSupportedException">The caller requires the Common Language Specification (CLS) alternative, but called this method instead.</exception>
  public void SetValueDirect(TypedReference obj, object value);
}
