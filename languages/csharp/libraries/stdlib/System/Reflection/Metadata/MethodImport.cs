using System.Reflection.Metadata;

/// <summary>Use `MethodImport` from `System.Reflection.Metadata.MethodImport`.</summary>
public struct MethodImport {

  /// <summary>Access the `MethodImportAttributes` property `MethodImport.Attributes`.</summary>
  public MethodImportAttributes Attributes { get; }

  /// <summary>Access the `ModuleReferenceHandle` property `MethodImport.Module`.</summary>
  public ModuleReferenceHandle Module { get; }

  /// <summary>Access the `StringHandle` property `MethodImport.Name`.</summary>
  public StringHandle Name { get; }
}
