using System.Reflection.Metadata.Ecma335;

/// <summary>Represents the builder of a Portable PDB image.</summary>
public class PortablePdbBuilder {

  /// <summary>Access the `ushort` property `PortablePdbBuilder.FormatVersion`.</summary>
  public ushort FormatVersion { get; }

  /// <summary>Access the `Func&lt;IEnumerable&lt;Blob&gt;,BlobContentId&gt;` property `PortablePdbBuilder.IdProvider`.</summary>
  public Func<IEnumerable<Blob>,BlobContentId> IdProvider { get; }

  /// <summary>Access the `string` property `PortablePdbBuilder.MetadataVersion`.</summary>
  public string MetadataVersion { get; }

  /// <summary>Creates a builder of a Portable PDB image.</summary>
  /// <param name="tablesAndHeaps">A builder populated with debug metadata entities stored in tables and values stored in heaps. The entities and values are enumerated when serializing the Portable PDB image.</param>
  /// <param name="typeSystemRowCounts">The row counts of all tables that the associated type system metadata contain. Each slot in the array corresponds to a table (`System.Reflection.Metadata.Ecma335.TableIndex`). The length of the array must be equal `System.Reflection.Metadata.Ecma335.MetadataTokens.TableCount`.</param>
  /// <param name="entryPoint">An entry point method definition handle.</param>
  /// <param name="idProvider">A function that calculates the ID of content represented as a sequence of blobs. If not specified, a default function that ignores the content and returns a content ID based on the current time is used (`System.Reflection.Metadata.BlobContentId.GetTimeBasedProvider`). You must specify a deterministic function to produce a deterministic Portable PDB image.</param>
  /// <exception cref="T:System.ArgumentNullException">`tablesAndHeaps` or `typeSystemRowCounts` is `null`.</exception>
  public PortablePdbBuilder(MetadataBuilder tablesAndHeaps, ImmutableArray<int> typeSystemRowCounts, MethodDefinitionHandle entryPoint, Func<IEnumerable<Blob>,BlobContentId> idProvider = default);

  /// <summary>Serializes portable PDB content into the given `System.Reflection.Metadata.BlobBuilder`.</summary>
  /// <param name="builder">The builder to write to.</param>
  /// <exception cref="T:System.ArgumentNullException">`builder` is `null`.</exception>
  /// <returns>The ID of the serialized content.</returns>
  public BlobContentId Serialize(BlobBuilder builder);
}
