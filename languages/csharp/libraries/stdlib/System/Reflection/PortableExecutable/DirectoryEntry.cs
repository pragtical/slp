using System.Reflection.PortableExecutable;

/// <summary>Represents a directory entry in the Portable Executable (PE) image.</summary>
public struct DirectoryEntry {

  /// <summary>Specifies the address of the entry relative to the base address of the image.</summary>
  public int RelativeVirtualAddress;

  /// <summary>Specifies the size of the entry, in bytes.</summary>
  public int Size;

  /// <summary>Instantiates a new instance of the `System.Reflection.PortableExecutable.DirectoryEntry` structure.</summary>
  /// <param name="relativeVirtualAddress">The Relative Virtual Address of the entry.</param>
  /// <param name="size">The size of the entry, in bytes.</param>
  public DirectoryEntry(int relativeVirtualAddress, int size);
}
