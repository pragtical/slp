using System.Reflection.Metadata;

/// <summary>Use `DebugMetadataHeader` from `System.Reflection.Metadata.DebugMetadataHeader`.</summary>
public class DebugMetadataHeader {

  /// <summary>Access the `MethodDefinitionHandle` property `DebugMetadataHeader.EntryPoint`.</summary>
  public MethodDefinitionHandle EntryPoint { get; }

  /// <summary>Access the `ImmutableArray&lt;byte&gt;` property `DebugMetadataHeader.Id`.</summary>
  public ImmutableArray<byte> Id { get; }

  /// <summary>Gets the offset (in bytes) from the start of the metadata blob to the start of the `System.Reflection.Metadata.DebugMetadataHeader.Id` blob.</summary>
  public int IdStartOffset { get; }
}
