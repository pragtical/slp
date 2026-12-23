using System.Runtime.InteropServices;

/// <summary>Represents an attribute that declares that an assembly should be inspected during type map building.</summary>
public class TypeMapAssemblyTargetAttribute<TTypeMapGroup> : Attribute {

  /// <summary>Initializes a new instance of `System.Runtime.InteropServices.TypeMapAssemblyTargetAttribute`.</summary>
  /// <param name="assemblyName">The assembly to reference.</param>
  public TypeMapAssemblyTargetAttribute(string assemblyName);
}
