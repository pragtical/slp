using System.Reflection.Emit;

/// <summary>Provides an AssemblyBuilder implementation that can persist assembly to a disk or stream.</summary>
public class PersistedAssemblyBuilder : AssemblyBuilder {

  /// <summary>Gets the display name of the current dynamic assembly.</summary>
  public string FullName { get; }

  /// <summary>Gets the module in the current `System.Reflection.Emit.PersistedAssemblyBuilder` that contains the assembly manifest.</summary>
  public Module ManifestModule { get; }

  /// <summary>Creates a `System.Reflection.Emit.PersistedAssemblyBuilder` instance that can be saved to a file or stream.</summary>
  /// <param name="name">The name of the assembly.</param>
  /// <param name="coreAssembly">The assembly that denotes the "system assembly" that houses the well-known types such as `System.Object`</param>
  /// <param name="assemblyAttributes">A collection that contains the attributes of the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` or `coreAssembly` is `null`.</exception>
  public PersistedAssemblyBuilder(AssemblyName name, Assembly coreAssembly, IEnumerable<CustomAttributeBuilder> assemblyAttributes = default);

  /// <summary>Generates the metadata for the `System.Reflection.Emit.PersistedAssemblyBuilder`.</summary>
  /// <param name="ilStream">When this method returns, contains the `System.Reflection.Metadata.BlobBuilder` bytes that includes all method's IL (body) emitted.</param>
  /// <param name="mappedFieldData">When this method returns, contains the `System.Reflection.Metadata.BlobBuilder` bytes that includes all field RVA data defined in the assembly.</param>
  /// <exception cref="T:System.InvalidOperationException">A module is not defined for the assembly.</exception>
  /// <exception cref="T:System.InvalidOperationException">The metadata was previously populated for the assembly.</exception>
  /// <returns>A `System.Reflection.Metadata.Ecma335.MetadataBuilder` that includes all members defined in the Assembly.</returns>
  public MetadataBuilder GenerateMetadata(out BlobBuilder ilStream, out BlobBuilder mappedFieldData);

  /// <summary>Generates the metadata for the `System.Reflection.Emit.PersistedAssemblyBuilder`.</summary>
  /// <param name="ilStream">When this method returns, contains the `System.Reflection.Metadata.BlobBuilder` bytes that includes all method's IL (body) emitted.</param>
  /// <param name="mappedFieldData">When this method returns, contains the `System.Reflection.Metadata.BlobBuilder` bytes that includes all field RVA data defined in the assembly.</param>
  /// <param name="pdbBuilder">When this method returns, contains the `System.Reflection.Metadata.Ecma335.MetadataBuilder` that includes PDB metadata.</param>
  /// <exception cref="T:System.InvalidOperationException">A module not defined for the assembly.</exception>
  /// <exception cref="T:System.InvalidOperationException">The metadata already populated for the assembly previously.</exception>
  /// <returns>A `System.Reflection.Metadata.Ecma335.MetadataBuilder` that includes all members defined in the Assembly.</returns>
  public MetadataBuilder GenerateMetadata(out BlobBuilder ilStream, out BlobBuilder mappedFieldData, out MetadataBuilder pdbBuilder);

  /// <summary>Gets the `System.Reflection.AssemblyName` that was specified when the current dynamic assembly was created.</summary>
  /// <param name="copiedName">`true` to get a copied name; `false` to set get the original name.</param>
  /// <returns>The name of the dynamic assembly.</returns>
  public AssemblyName GetName(bool copiedName);

  /// <summary>Saves the assembly to disk.</summary>
  /// <param name="assemblyFileName">The file name of the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFileName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A module not defined for the assembly.</exception>
  /// <exception cref="T:System.InvalidOperationException">The metadata already populated for the assembly before.</exception>
  public void Save(string assemblyFileName);

  /// <summary>Serializes the assembly to the specified stream.</summary>
  /// <param name="stream">The `System.IO.Stream` to which the assembly should be serialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A module not defined for the assembly.</exception>
  /// <exception cref="T:System.InvalidOperationException">The metadata already populated for the assembly before.</exception>
  public void Save(Stream stream);
}
