using System.Reflection.PortableExecutable;

/// <summary>Use `DebugDirectoryBuilder` from `System.Reflection.PortableExecutable.DebugDirectoryBuilder`.</summary>
public class DebugDirectoryBuilder {

  /// <summary>Initializes a new instance of the `System.Reflection.PortableExecutable.DebugDirectoryBuilder` class.</summary>
  public DebugDirectoryBuilder();

  /// <summary>Adds a CodeView entry.</summary>
  /// <param name="pdbPath">The path to the PDB. It should not be empty.</param>
  /// <param name="pdbContentId">The unique id of the PDB content.</param>
  /// <param name="portablePdbVersion">The version of Portable PDB format (e.g. 0x0100 for 1.0), or 0 if the PDB is not portable.</param>
  /// <exception cref="T:System.ArgumentNullException">`pdbPath` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pdbPath` contains a NUL character.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`portablePdbVersion` is smaller than 0x0100.</exception>
  public void AddCodeViewEntry(string pdbPath, BlobContentId pdbContentId, ushort portablePdbVersion);

  /// <summary>Adds a CodeView entry.</summary>
  /// <param name="pdbPath">The path to the PDB. It should not be empty.</param>
  /// <param name="pdbContentId">The unique id of the PDB content.</param>
  /// <param name="portablePdbVersion">The version of Portable PDB format (e.g. 0x0100 for 1.0), or 0 if the PDB is not portable.</param>
  /// <param name="age">Age (iteration) of the PDB. Shall be 1 for Portable PDBs.</param>
  /// <exception cref="T:System.ArgumentNullException">`pdbPath` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pdbPath` contains a NUL character.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Either `portablePdbVersion` is smaller than 0x0100 or `age` is less than 1.</exception>
  public void AddCodeViewEntry(string pdbPath, BlobContentId pdbContentId, ushort portablePdbVersion, int age);

  /// <summary>Adds an Embedded Portable PDB entry.</summary>
  /// <param name="debugMetadata">A Portable PDB metadata builder.</param>
  /// <param name="portablePdbVersion">The version of Portable PDB format (e.g. 0x0100 for 1.0).</param>
  /// <exception cref="T:System.ArgumentNullException">`debugMetadata` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`portablePdbVersion` is smaller than 0x0100.</exception>
  public void AddEmbeddedPortablePdbEntry(BlobBuilder debugMetadata, ushort portablePdbVersion);

  /// <summary>Adds an entry of the specified type.</summary>
  /// <param name="type">The entry type.</param>
  /// <param name="version">The entry version.</param>
  /// <param name="stamp">The entry stamp.</param>
  public void AddEntry(DebugDirectoryEntryType type, uint version, uint stamp);

  /// <summary>Adds an entry of the specified type and serializes its data.</summary>
  /// <param name="type">The entry type.</param>
  /// <param name="version">The entry version.</param>
  /// <param name="stamp">The entry stamp.</param>
  /// <param name="data">The data to pass to `dataSerializer`.</param>
  /// <param name="dataSerializer">A serializer for serializing data to a `System.Reflection.Metadata.BlobBuilder`.</param>
  public void AddEntry<TData>(DebugDirectoryEntryType type, uint version, uint stamp, TData data, Action<BlobBuilder,TData> dataSerializer);

  /// <summary>Adds PDB checksum entry.</summary>
  /// <param name="algorithmName">The hash algorithm name (for example, "SHA256").</param>
  /// <param name="checksum">The checksum.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithmName` or `checksum` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`algorithmName` or `checksum` is empty.</exception>
  public void AddPdbChecksumEntry(string algorithmName, ImmutableArray<byte> checksum);

  /// <summary>Adds a reproducible entry.</summary>
  public void AddReproducibleEntry();
}
