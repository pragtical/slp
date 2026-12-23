using System.Reflection.Metadata;

/// <summary>Provides information about the lexical scope within which a group of imports are available. This information is stored in debug metadata.</summary>
public struct ImportScope {

  /// <summary>Access the `BlobHandle` property `ImportScope.ImportsBlob`.</summary>
  public BlobHandle ImportsBlob { get; }

  /// <summary>Access the `ImportScopeHandle` property `ImportScope.Parent`.</summary>
  public ImportScopeHandle Parent { get; }

  /// <summary>Call `GetImports()` to obtain a `ImportDefinitionCollection` value.</summary>
  public ImportDefinitionCollection GetImports();
}
