using System.Reflection.PortableExecutable;

/// <summary>Builds PE directories.</summary>
public class PEDirectoriesBuilder {

  /// <summary>The address of the entry point relative to the image base when the PE file is loaded into memory.</summary>
  /// <returns>For program images, this is the starting address. For device drivers, this is the address of the initialization function. An entry point is optional for DLLs. When no entry point is present, this field must be zero.</returns>
  public int AddressOfEntryPoint { get; set; }

  /// <summary>The base relocation table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry BaseRelocationTable { get; set; }

  /// <summary>The bound import image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry BoundImportTable { get; set; }

  /// <summary>The copyright/architecture image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry CopyrightTable { get; set; }

  /// <summary>The COM descriptortable image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry CorHeaderTable { get; set; }

  /// <summary>The debug table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry DebugTable { get; set; }

  /// <summary>The delay import table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry DelayImportTable { get; set; }

  /// <summary>The exception table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry ExceptionTable { get; set; }

  /// <summary>The export table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry ExportTable { get; set; }

  /// <summary>The global pointer table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry GlobalPointerTable { get; set; }

  /// <summary>The import address table (IAT) image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry ImportAddressTable { get; set; }

  /// <summary>The import table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry ImportTable { get; set; }

  /// <summary>The load configuration table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry LoadConfigTable { get; set; }

  /// <summary>The resource table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry ResourceTable { get; set; }

  /// <summary>The thread local storage (TLS) table image directory entry.</summary>
  /// <returns>A directory entry instance.</returns>
  public DirectoryEntry ThreadLocalStorageTable { get; set; }

  /// <summary>Initializes an instance of the `System.Reflection.PortableExecutable.PEDirectoriesBuilder` class.</summary>
  public PEDirectoriesBuilder();
}
