using System.Reflection.PortableExecutable;

/// <summary>Represents a PDB Checksum debug directory entry.</summary>
public struct PdbChecksumDebugDirectoryData {

  /// <summary>Gets the name of the crypto hash algorithm used to calculate the checksum.</summary>
  /// <returns>The name of the crypto hash algorithm used to calculate the checksum, for example, "SHA256".</returns>
  public string AlgorithmName { get; }

  /// <summary>Gets the checksum of the PDB content.</summary>
  /// <returns>An immutable array of bytes representing the checksum of the PDB content.</returns>
  public ImmutableArray<byte> Checksum { get; }
}
