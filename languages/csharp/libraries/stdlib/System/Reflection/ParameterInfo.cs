using System.Reflection;

/// <summary>Discovers the attributes of a parameter and provides access to parameter metadata.</summary>
public class ParameterInfo {

  /// <summary>Gets the attributes for this parameter.</summary>
  /// <returns>A `ParameterAttributes` object representing the attributes for this parameter.</returns>
  public ParameterAttributes Attributes { get; }

  /// <summary>Gets a collection that contains this parameter's custom attributes.</summary>
  /// <returns>A collection that contains this parameter's custom attributes.</returns>
  public IEnumerable<CustomAttributeData> CustomAttributes { get; }

  /// <summary>Gets a value indicating the default value if the parameter has a default value.</summary>
  /// <returns>The default value of the parameter, or `System.DBNull.Value` if the parameter has no default value.</returns>
  public object DefaultValue { get; }

  /// <summary>Gets a value that indicates whether this parameter has a default value.</summary>
  /// <returns>`true` if this parameter has a default value; otherwise, `false`.</returns>
  public bool HasDefaultValue { get; }

  /// <summary>Gets a value indicating whether this is an input parameter.</summary>
  /// <returns>`true` if the parameter is an input parameter; otherwise, `false`.</returns>
  public bool IsIn { get; }

  /// <summary>Gets a value indicating whether this parameter is a locale identifier (lcid).</summary>
  /// <returns>`true` if the parameter is a locale identifier; otherwise, `false`.</returns>
  public bool IsLcid { get; }

  /// <summary>Gets a value indicating whether this parameter is optional.</summary>
  /// <returns>`true` if the parameter is optional; otherwise, `false`.</returns>
  public bool IsOptional { get; }

  /// <summary>Gets a value indicating whether this is an output parameter.</summary>
  /// <returns>`true` if the parameter is an output parameter; otherwise, `false`.</returns>
  public bool IsOut { get; }

  /// <summary>Gets a value indicating whether this is a `Retval` parameter.</summary>
  /// <returns>`true` if the parameter is a `Retval`; otherwise, `false`.</returns>
  public bool IsRetval { get; }

  /// <summary>Gets a value indicating the member in which the parameter is implemented.</summary>
  /// <returns>The member which implanted the parameter represented by this `System.Reflection.ParameterInfo`.</returns>
  public MemberInfo Member { get; }

  /// <summary>Gets a value that identifies this parameter in metadata.</summary>
  /// <returns>A value which, in combination with the module, uniquely identifies this parameter in metadata.</returns>
  public int MetadataToken { get; }

  /// <summary>Gets the name of the parameter.</summary>
  /// <returns>The simple name of this parameter.</returns>
  public string Name { get; }

  /// <summary>Gets the `Type` of this parameter.</summary>
  /// <returns>The `Type` object that represents the `Type` of this parameter.</returns>
  public Type ParameterType { get; }

  /// <summary>Gets the zero-based position of the parameter in the formal parameter list.</summary>
  /// <returns>An integer representing the position this parameter occupies in the parameter list.</returns>
  public int Position { get; }

  /// <summary>Gets a value indicating the default value if the parameter has a default value.</summary>
  /// <returns>The default value of the parameter, or `System.DBNull.Value` if the parameter has no default value.</returns>
  public object RawDefaultValue { get; }

  /// <summary>Gets all the custom attributes defined on this parameter.</summary>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type could not be loaded.</exception>
  /// <returns>An array that contains all the custom attributes applied to this parameter.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Gets the custom attributes of the specified type or its derived types that are applied to this parameter.</summary>
  /// <param name="attributeType">The custom attributes identified by type.</param>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <exception cref="T:System.ArgumentException">The type must be a type provided by the underlying runtime system.</exception>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type could not be loaded.</exception>
  /// <returns>An array that contains the custom attributes of the specified type or its derived types.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns a list of `System.Reflection.CustomAttributeData` objects for the current parameter, which can be used in the reflection-only context.</summary>
  /// <returns>A generic list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the current parameter.</returns>
  public IList<CustomAttributeData> GetCustomAttributesData();

  /// <summary>Gets the modified type of this parameter object.</summary>
  /// <returns>A modified type.</returns>
  public Type GetModifiedParameterType();

  /// <summary>Gets the optional custom modifiers of the parameter.</summary>
  /// <returns>An array of `System.Type` objects that identify the optional custom modifiers of the current parameter, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsImplicitlyDereferenced`.</returns>
  public Type[] GetOptionalCustomModifiers();

  /// <summary>Returns the real object that should be deserialized instead of the object that the serialized stream specifies.</summary>
  /// <param name="context">The serialized stream from which the current object is deserialized.</param>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The parameter's position in the parameter list of its associated member is not valid for that member's type.</exception>
  /// <returns>The actual object that is put into the graph.</returns>
  public object GetRealObject(StreamingContext context);

  /// <summary>Gets the required custom modifiers of the parameter.</summary>
  /// <returns>An array of `System.Type` objects that identify the required custom modifiers of the current parameter, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsImplicitlyDereferenced`.</returns>
  public Type[] GetRequiredCustomModifiers();

  /// <summary>Determines whether the custom attribute of the specified type or its derived types is applied to this parameter.</summary>
  /// <param name="attributeType">The `Type` object to search for.</param>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not a `System.Type` object supplied by the common language runtime.</exception>
  /// <returns>`true` if one or more instances of `attributeType` or its derived types are applied to this parameter; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Gets the parameter type and name represented as a string.</summary>
  /// <returns>A string containing the type and the name of the parameter.</returns>
  public string ToString();
}
