using System.Reflection.Metadata;

/// <summary>Use `NamespaceDefinition` from `System.Reflection.Metadata.NamespaceDefinition`.</summary>
public struct NamespaceDefinition {

  /// <summary>Gets all exported types that reside directly in a namespace.</summary>
  /// <returns>An immutable array of exported type handles.</returns>
  public ImmutableArray<ExportedTypeHandle> ExportedTypes { get; }

  /// <summary>Gets the unqualified name of the namespace definition.</summary>
  /// <returns>The unqualified name of the namespace definition.</returns>
  public StringHandle Name { get; }

  /// <summary>Gets the namespace definitions that are direct children of the current namespace definition.</summary>
  /// <returns>An immutable array of namespace definitions that are direct children of the current namespace definition.</returns>
  public ImmutableArray<NamespaceDefinitionHandle> NamespaceDefinitions { get; }

  /// <summary>Gets the parent namespace.</summary>
  /// <returns>The parent namespace.</returns>
  public NamespaceDefinitionHandle Parent { get; }

  /// <summary>Gets all type definitions that reside directly in a namespace.</summary>
  /// <returns>An immutable array of type definition handles.</returns>
  public ImmutableArray<TypeDefinitionHandle> TypeDefinitions { get; }
}
