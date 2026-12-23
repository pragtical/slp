using System.Reflection.Metadata.Ecma335;

/// <summary>Provides an extension method to access the TypeDefinitionId column of the ExportedType table.</summary>
public class ExportedTypeExtensions {

  /// <summary>Gets a hint at the likely row number of the target type in the TypeDef table of its module. If the namespaces and names do not match, resolution falls back to a full search of the target TypeDef table. Ignored and should be zero if `System.Reflection.Metadata.ExportedType.IsForwarder` is `true`.</summary>
  public static int GetTypeDefinitionId(ExportedType exportedType);
}
