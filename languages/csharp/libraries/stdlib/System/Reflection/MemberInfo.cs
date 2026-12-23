using System.Reflection;

/// <summary>Obtains information about the attributes of a member and provides access to member metadata.</summary>
public class MemberInfo {

  /// <summary>Gets a collection that contains this member's custom attributes.</summary>
  /// <returns>A collection that contains this member's custom attributes.</returns>
  public IEnumerable<CustomAttributeData> CustomAttributes { get; }

  /// <summary>Gets the class that declares this member.</summary>
  /// <returns>The `Type` object for the class that declares this member.</returns>
  public Type DeclaringType { get; }

  /// <summary>Gets a value that indicates whether this `System.Reflection.MemberInfo` object references one or more assemblies held in a collectible `System.Runtime.Loader.AssemblyLoadContext`.</summary>
  /// <returns>`true` if the `System.Reflection.MemberInfo` references one or more assemblies held in a collectible assembly load context; otherwise, `false`.</returns>
  public bool IsCollectible { get; }

  /// <summary>When overridden in a derived class, gets a `System.Reflection.MemberTypes` value indicating the type of the member - method, constructor, event, and so on.</summary>
  /// <returns>A `System.Reflection.MemberTypes` value indicating the type of member.</returns>
  public MemberTypes MemberType { get; }

  /// <summary>Gets a value that identifies a metadata element.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Reflection.MemberInfo` represents an array method, such as `Address`, on an array type whose element type is a dynamic type that has not been completed. To get a metadata token in this case, pass the `System.Reflection.MemberInfo` object to the `System.Reflection.Emit.ModuleBuilder.GetMethodToken(System.Reflection.MethodInfo)` method; or use the `System.Reflection.Emit.ModuleBuilder.GetArrayMethodToken(System.Type,System.String,System.Reflection.CallingConventions,System.Type,System.Type[])` method to get the token directly, instead of using the `System.Reflection.Emit.ModuleBuilder.GetArrayMethod(System.Type,System.String,System.Reflection.CallingConventions,System.Type,System.Type[])` method to get a `System.Reflection.MethodInfo` first.</exception>
  /// <returns>A value which, in combination with `System.Reflection.MemberInfo.Module`, uniquely identifies a metadata element.</returns>
  public int MetadataToken { get; }

  /// <summary>Gets the module in which the type that declares the member represented by the current `System.Reflection.MemberInfo` is defined.</summary>
  /// <exception cref="T:System.NotImplementedException">This method is not implemented.</exception>
  /// <returns>The `System.Reflection.Module` in which the type that declares the member represented by the current `System.Reflection.MemberInfo` is defined.</returns>
  public Module Module { get; }

  /// <summary>Gets the name of the current member.</summary>
  /// <returns>A `System.String` containing the name of this member.</returns>
  public string Name { get; }

  /// <summary>Gets the class object that was used to obtain this instance of `MemberInfo`.</summary>
  /// <returns>The `Type` object through which this `MemberInfo` object was obtained.</returns>
  public Type ReflectedType { get; }

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>When overridden in a derived class, returns an array of all custom attributes applied to this member.</summary>
  /// <param name="inherit">`true` to search this member's inheritance chain to find the attributes; otherwise, `false`. This parameter is ignored for properties and events.</param>
  /// <exception cref="T:System.InvalidOperationException">This member belongs to a type that is loaded into the reflection-only context. See How to: Load Assemblies into the Reflection-Only Context.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type could not be loaded.</exception>
  /// <returns>An array that contains all the custom attributes applied to this member, or an array with zero elements if no attributes are defined.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>When overridden in a derived class, returns an array of custom attributes applied to this member and identified by `System.Type`.</summary>
  /// <param name="attributeType">The type of attribute to search for. Only attributes that are assignable to this type are returned.</param>
  /// <param name="inherit">`true` to search this member's inheritance chain to find the attributes; otherwise, `false`. This parameter is ignored for properties and events.</param>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <exception cref="T:System.ArgumentNullException">If `attributeType` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This member belongs to a type that is loaded into the reflection-only context. See How to: Load Assemblies into the Reflection-Only Context.</exception>
  /// <returns>An array of custom attributes applied to this member, or an array with zero elements if no attributes assignable to `attributeType` have been applied.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns a list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the target member.</summary>
  /// <returns>A generic list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the target member.</returns>
  public IList<CustomAttributeData> GetCustomAttributesData();

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Call `HasSameMetadataDefinitionAs(other)` to obtain a `bool` value.</summary>
  public bool HasSameMetadataDefinitionAs(MemberInfo other);

  /// <summary>When overridden in a derived class, indicates whether one or more attributes of the specified type or of its derived types is applied to this member.</summary>
  /// <param name="attributeType">The type of custom attribute to search for. The search includes derived types.</param>
  /// <param name="inherit">`true` to search this member's inheritance chain to find the attributes; otherwise, `false`. This parameter is ignored for properties and events.</param>
  /// <returns>`true` if one or more instances of `attributeType` or any of its derived types is applied to this member; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);
}
