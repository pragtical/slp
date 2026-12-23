using System.Runtime.InteropServices;

/// <summary>Represents an attribute that creates a type association between a type and its proxy.</summary>
public class TypeMapAssociationAttribute<TTypeMapGroup> : Attribute {

  /// <summary>Initializes a new instance of `System.Runtime.InteropServices.TypeMapAssociationAttribute`.</summary>
  /// <param name="source">The target type.</param>
  /// <param name="proxy">The type to associate with `source`.</param>
  public TypeMapAssociationAttribute(Type source, Type proxy);
}
