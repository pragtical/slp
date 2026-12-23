using System.Reflection.Metadata.Ecma335;

/// <summary>Builder of a Metadata Root to be embedded in a Portable Executable image.</summary>
public class MetadataRootBuilder {

  /// <summary>The metadata version.</summary>
  /// <returns>A string that represents the metadata version.</returns>
  public string MetadataVersion { get; }

  /// <summary>Returns sizes of various metadata structures.</summary>
  public MetadataSizes Sizes { get; }

  /// <summary>Determines if basic validation of metadata tables should be suppressed. The validation verifies that entries in the tables were added in order required by the ECMA specification. It does not enforce all specification requirements on metadata tables.</summary>
  /// <returns>`true` to suppress basic validation of metadata tables; otherwise, `false`.</returns>
  public bool SuppressValidation { get; }

  /// <summary>Creates a builder of a metadata root.</summary>
  /// <param name="tablesAndHeaps">Builder populated with metadata entities stored in tables and values stored in heaps. The entities and values will be enumerated when serializing the metadata root.</param>
  /// <param name="metadataVersion">The version string written to the metadata header. The default value is "v4.0.30319".</param>
  /// <param name="suppressValidation">`true` to suppress basic validation of metadata tables during serialization; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`tablesAndHeaps` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`metadataVersion` is too long (the number of bytes when UTF8-encoded must be less than 255).</exception>
  public MetadataRootBuilder(MetadataBuilder tablesAndHeaps, string metadataVersion = default, bool suppressValidation = false);

  /// <summary>Serializes metadata root content into the given `System.Reflection.Metadata.BlobBuilder`.</summary>
  /// <param name="builder">Builder to write to.</param>
  /// <param name="methodBodyStreamRva">The relative virtual address of the start of the method body stream. Used to calculate the final value of RVA fields of MethodDef table.</param>
  /// <param name="mappedFieldDataStreamRva">The relative virtual address of the start of the field init data stream. Used to calculate the final value of RVA fields of FieldRVA table.</param>
  /// <exception cref="T:System.ArgumentNullException">`builder` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`methodBodyStreamRva` or `mappedFieldDataStreamRva` is negative.</exception>
  /// <exception cref="T:System.InvalidOperationException">A metadata table is not ordered as required by the specification and `System.Reflection.Metadata.Ecma335.MetadataRootBuilder.SuppressValidation` is `false`.</exception>
  public void Serialize(BlobBuilder builder, int methodBodyStreamRva, int mappedFieldDataStreamRva);
}
