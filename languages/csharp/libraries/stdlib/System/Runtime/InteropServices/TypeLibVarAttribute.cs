using System.Runtime.InteropServices;

/// <summary>Contains the `System.Runtime.InteropServices.VARFLAGS` that were originally imported for this field from the COM type library.</summary>
public class TypeLibVarAttribute : Attribute {

  /// <summary>Gets the `System.Runtime.InteropServices.TypeLibVarFlags` value for this field.</summary>
  /// <returns>The `System.Runtime.InteropServices.TypeLibVarFlags` value for this field.</returns>
  public TypeLibVarFlags Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.TypeLibVarAttribute` class with the specified `System.Runtime.InteropServices.TypeLibVarFlags` value.</summary>
  /// <param name="flags">The `System.Runtime.InteropServices.TypeLibVarFlags` value for the attributed field as found in the type library it was imported from.</param>
  public TypeLibVarAttribute(short flags);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.TypeLibVarAttribute` class with the specified `System.Runtime.InteropServices.TypeLibVarFlags` value.</summary>
  /// <param name="flags">The `System.Runtime.InteropServices.TypeLibVarFlags` value for the attributed field as found in the type library it was imported from.</param>
  public TypeLibVarAttribute(TypeLibVarFlags flags);
}
