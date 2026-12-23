using System.Reflection.Metadata;

/// <summary>Use `ImportDefinition` from `System.Reflection.Metadata.ImportDefinition`.</summary>
public struct ImportDefinition {

  /// <summary>Access the `BlobHandle` property `ImportDefinition.Alias`.</summary>
  public BlobHandle Alias { get; }

  /// <summary>Access the `ImportDefinitionKind` property `ImportDefinition.Kind`.</summary>
  public ImportDefinitionKind Kind { get; }

  /// <summary>Access the `AssemblyReferenceHandle` property `ImportDefinition.TargetAssembly`.</summary>
  public AssemblyReferenceHandle TargetAssembly { get; }

  /// <summary>Access the `BlobHandle` property `ImportDefinition.TargetNamespace`.</summary>
  public BlobHandle TargetNamespace { get; }

  /// <summary>Access the `EntityHandle` property `ImportDefinition.TargetType`.</summary>
  public EntityHandle TargetType { get; }
}
