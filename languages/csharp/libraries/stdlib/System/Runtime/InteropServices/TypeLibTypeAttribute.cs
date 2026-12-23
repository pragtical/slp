using System.Runtime.InteropServices;

/// <summary>Contains the `System.Runtime.InteropServices.TYPEFLAGS` that were originally imported for this type from the COM type library.</summary>
public class TypeLibTypeAttribute : Attribute {

  /// <summary>Gets the `System.Runtime.InteropServices.TypeLibTypeFlags` value for this type.</summary>
  /// <returns>The `System.Runtime.InteropServices.TypeLibTypeFlags` value for this type.</returns>
  public TypeLibTypeFlags Value { get; }

  /// <summary>Initializes a new instance of the `TypeLibTypeAttribute` class with the specified `System.Runtime.InteropServices.TypeLibTypeFlags` value.</summary>
  /// <param name="flags">The `System.Runtime.InteropServices.TypeLibTypeFlags` value for the attributed type as found in the type library it was imported from.</param>
  public TypeLibTypeAttribute(short flags);

  /// <summary>Initializes a new instance of the `TypeLibTypeAttribute` class with the specified `System.Runtime.InteropServices.TypeLibTypeFlags` value.</summary>
  /// <param name="flags">The `System.Runtime.InteropServices.TypeLibTypeFlags` value for the attributed type as found in the type library it was imported from.</param>
  public TypeLibTypeAttribute(TypeLibTypeFlags flags);
}
