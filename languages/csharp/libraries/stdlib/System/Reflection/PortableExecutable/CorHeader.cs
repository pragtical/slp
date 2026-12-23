using System.Reflection.PortableExecutable;

/// <summary>Represents the Common Language Infrastructure (CLI) header of the .NET executable image.</summary>
public class CorHeader {

  /// <summary>Gets the Code Manager Table entry.</summary>
  /// <returns>The Code Manager Table entry.</returns>
  public DirectoryEntry CodeManagerTableDirectory { get; }

  /// <summary>Gets the metadata token of the entry point method of this image.</summary>
  /// <returns>The metadata token of the entry point method.</returns>
  public int EntryPointTokenOrRelativeVirtualAddress { get; }

  /// <summary>Gets the Export Address Table Jumps entry.</summary>
  /// <returns>The Export Address Table Jumps entry.</returns>
  public DirectoryEntry ExportAddressTableJumpsDirectory { get; }

  /// <summary>Gets the runtime flags for this image.</summary>
  /// <returns>A bitwise combination of runtime flags.</returns>
  public CorFlags Flags { get; }

  /// <summary>Gets the major part of the runtime version required to load this image.</summary>
  /// <returns>The major part of the runtime version</returns>
  public ushort MajorRuntimeVersion { get; }

  /// <summary>Gets the Managed Native Header entry.</summary>
  /// <returns>The Managed Native Header entry.</returns>
  public DirectoryEntry ManagedNativeHeaderDirectory { get; }

  /// <summary>Gets the Metadata entry.</summary>
  /// <returns>The Metadata entry.</returns>
  public DirectoryEntry MetadataDirectory { get; }

  /// <summary>Gets the minor part of the runtime version required to load this image.</summary>
  /// <returns>The minor part of the runtime version.</returns>
  public ushort MinorRuntimeVersion { get; }

  /// <summary>Gets the Resources entry.</summary>
  /// <returns>The Resources entry.</returns>
  public DirectoryEntry ResourcesDirectory { get; }

  /// <summary>Gets the Strong Name Signature entry.</summary>
  /// <returns>The Strong Name Signature entry.</returns>
  public DirectoryEntry StrongNameSignatureDirectory { get; }

  /// <summary>Gets the VTable Fixups entry.</summary>
  /// <returns>The VTable Fixups entry.</returns>
  public DirectoryEntry VtableFixupsDirectory { get; }
}
