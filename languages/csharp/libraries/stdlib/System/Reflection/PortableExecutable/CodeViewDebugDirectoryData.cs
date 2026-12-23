using System.Reflection.PortableExecutable;

/// <summary>Provides information about a Program Debug Database (PDB) file.</summary>
public struct CodeViewDebugDirectoryData {

  /// <summary>The iteration of the PDB. The first iteration is 1. The iteration is incremented each time the PDB content is augmented.</summary>
  public int Age { get; }

  /// <summary>The Globally Unique Identifier (GUID) of the associated PDB.</summary>
  public Guid Guid { get; }

  /// <summary>The path to the .pdb file that contains debug information for the PE/COFF file.</summary>
  public string Path { get; }
}
