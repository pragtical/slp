using System.Reflection.PortableExecutable;

/// <summary>Defines a type that reads PE (Portable Executable) and COFF (Common Object File Format) headers from a stream.</summary>
public class PEHeaders {

  /// <summary>Gets the COFF header of the image.</summary>
  /// <returns>The COFF header of the image.</returns>
  public CoffHeader CoffHeader { get; }

  /// <summary>Gets the byte offset from the start of the PE image to the start of the COFF header.</summary>
  /// <returns>The byte offset from the start of the PE image to the start of the COFF header.</returns>
  public int CoffHeaderStartOffset { get; }

  /// <summary>Gets the COR header.</summary>
  /// <returns>The COR header, or `null` if the image does not have one.</returns>
  public CorHeader CorHeader { get; }

  /// <summary>Gets the byte offset from the start of the image to the COR header.</summary>
  /// <returns>The byte offset from the start of the image to the COR header, or -1 if the image does not have a COR header.</returns>
  public int CorHeaderStartOffset { get; }

  /// <summary>Gets a value that indicates whether the image is Coff only.</summary>
  /// <returns>`true` if the image is Coff only; otherwise, `false`.</returns>
  public bool IsCoffOnly { get; }

  /// <summary>Gets a value that indicates whether the image represents a Windows console application.</summary>
  /// <returns>`true` if the image is a Windows console applications; otherwise, `false`.</returns>
  public bool IsConsoleApplication { get; }

  /// <summary>Gets a value that indicates whether the image represents a dynamic link library.</summary>
  /// <returns>`true` if the image is a DLL; otherwise, `false`.</returns>
  public bool IsDll { get; }

  /// <summary>Gets a value that indicates whether the image represents an executable.</summary>
  /// <returns>`true` if the image is an executable; otherwise, `false`.</returns>
  public bool IsExe { get; }

  /// <summary>Gets the size of the CLI metadata.</summary>
  /// <returns>the size of the CLI metadata, or 0 if the image does not contain metadata.</returns>
  public int MetadataSize { get; }

  /// <summary>Gets the offset (in bytes) from the start of the PE image to the start of the CLI metadata.</summary>
  /// <returns>The offset (in bytes) from the start of the PE image to the start of the CLI metadata, or -1 if the image does not contain metadata.</returns>
  public int MetadataStartOffset { get; }

  /// <summary>Gets the image's PE header.</summary>
  /// <returns>The image's PE header, or `null` if the image is COFF only.</returns>
  public PEHeader PEHeader { get; }

  /// <summary>Gets the byte offset of the header from the start of the image.</summary>
  /// <returns>The byte offset of the header from the start of the image.</returns>
  public int PEHeaderStartOffset { get; }

  /// <summary>Gets the PE section headers.</summary>
  /// <returns>An array containing the PE section headers.</returns>
  public ImmutableArray<SectionHeader> SectionHeaders { get; }

  /// <summary>Instantiates a new instance of the `System.Reflection.PortableExecutable.PEHeaders` class that reads the PE headers from the current location in the specified stream.</summary>
  /// <param name="peStream">A stream containing the PE image starting at the stream's current position and ending at the end of the stream.</param>
  /// <exception cref="T:System.BadImageFormatException">The data read from the stream has an invalid format.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading from the stream.</exception>
  /// <exception cref="T:System.ArgumentException">The stream does not support seek operations.</exception>
  /// <exception cref="T:System.ArgumentNullException">`peStream` is `null`.</exception>
  public PEHeaders(Stream peStream);

  /// <summary>Instantiates a new instance of the `System.Reflection.PortableExecutable.PEHeaders` class that reads the PE headers from a stream that represents a PE image of a specified size.</summary>
  /// <param name="peStream">A stream containing PE image of the given size starting at its current position.</param>
  /// <param name="size">The size of the PE image.</param>
  /// <exception cref="T:System.BadImageFormatException">The data read from the stream has an invalid format.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading from the stream.</exception>
  /// <exception cref="T:System.ArgumentException">The stream does not support seek operations.</exception>
  /// <exception cref="T:System.ArgumentNullException">`peStream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is negative or extends past the end of the stream.</exception>
  public PEHeaders(Stream peStream, int size);

  /// <summary>Instantiates a new instance of the `System.Reflection.PortableExecutable.PEHeaders` class that reads the PE headers from a stream that represents a PE image of a specified size and indicates whether the PE image has been loaded into memory.</summary>
  /// <param name="peStream">The stream containing PE image of the given size starting at its current position.</param>
  /// <param name="size">The size of the PE image.</param>
  /// <param name="isLoadedImage">`true` if the PE image has been loaded into memory by the OS loader; otherwise, `false`.</param>
  /// <exception cref="T:System.BadImageFormatException">The data read from the stream has invalid format.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading from the stream.</exception>
  /// <exception cref="T:System.ArgumentException">The stream does not support seek operations.</exception>
  /// <exception cref="T:System.ArgumentNullException">`peStream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is negative or extends past the end of the stream.</exception>
  public PEHeaders(Stream peStream, int size, bool isLoadedImage);

  /// <summary>Searches sections of the PE image for the section that contains the specified Relative Virtual Address.</summary>
  /// <param name="relativeVirtualAddress">The relative virtual address to search for.</param>
  /// <returns>The index of the section that contains `relativeVirtualAddress`, or -1 if there the search is unsuccessful.</returns>
  public int GetContainingSectionIndex(int relativeVirtualAddress);

  /// <summary>Gets the offset (in bytes) from the start of the image to the given directory data.</summary>
  /// <param name="directory">The PE directory entry.</param>
  /// <param name="offset">When the method returns, contains the offset from the start of the image to the given directory data.</param>
  /// <returns>`true` if the directory data is found; `false` otherwise.</returns>
  public bool TryGetDirectoryOffset(DirectoryEntry directory, out int offset);
}
