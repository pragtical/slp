using System.Reflection.PortableExecutable;

/// <summary>Provides a reader for Portable Executable format (PE) files.</summary>
public class PEReader {

  /// <summary>Gets a value that indicates if the PE image contains CLI metadata.</summary>
  /// <exception cref="T:System.BadImageFormatException">The PE headers contain invalid data.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading from the underlying stream.</exception>
  /// <returns>`true` if the PE image contains CLI metadata; otherwise, `false`.</returns>
  public bool HasMetadata { get; }

  /// <summary>Gets a value that indicates if the reader can access the entire PE image.</summary>
  /// <returns>`true` if the reader can access the entire PE image; otherwise, `false`.</returns>
  public bool IsEntireImageAvailable { get; }

  /// <summary>Gets a value that indicates if the PE image has been loaded into memory by the OS loader.</summary>
  /// <returns>`true` if the PE image has been loaded into memory by the OS loader; otherwise, `false`.</returns>
  public bool IsLoadedImage { get; }

  /// <summary>Gets the PE headers.</summary>
  /// <exception cref="T:System.BadImageFormatException">The headers contain invalid data.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading from the stream.</exception>
  /// <returns>The PE headers for this PE image.</returns>
  public PEHeaders PEHeaders { get; }

  /// <summary>Creates a Portable Executable reader over a PE image stored in memory.</summary>
  /// <param name="peImage">A pointer to the start of the PE image.</param>
  /// <param name="size">The size of the PE image.</param>
  /// <exception cref="T:System.ArgumentNullException">`peImage` is `System.IntPtr.Zero`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is negative.</exception>
  public PEReader(byte* peImage, int size);

  /// <summary>Creates a Portable Executable reader over a PE image stored in memory. A flag indicates whether the image has already been loaded into memory.</summary>
  /// <param name="peImage">A pointer to the start of the PE image.</param>
  /// <param name="size">The size of the PE image.</param>
  /// <param name="isLoadedImage">`true` if the PE image has been loaded into memory by the OS loader; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`peImage` is `System.IntPtr.Zero`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is negative.</exception>
  public PEReader(byte* peImage, int size, bool isLoadedImage);

  /// <summary>Creates a Portable Executable reader over a PE image stored in a byte array.</summary>
  /// <param name="peImage">An immutable array of bytes representing the PE image.</param>
  /// <exception cref="T:System.ArgumentNullException">`peImage` is `null`.</exception>
  public PEReader(ImmutableArray<byte> peImage);

  /// <summary>Creates a Portable Executable reader over a PE image stored in a stream.</summary>
  /// <param name="peStream">PE image stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`peStream` is `null`.</exception>
  public PEReader(Stream peStream);

  /// <summary>Creates a Portable Executable reader over a PE image stored in a stream beginning at its current position and ending at the end of the stream.</summary>
  /// <param name="peStream">A PE image stream.</param>
  /// <param name="options">Options specifying how sections of the PE image are read from the stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`peStream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` has an invalid value.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading from the stream (only when prefetching data).</exception>
  /// <exception cref="T:System.BadImageFormatException">`System.Reflection.PortableExecutable.PEStreamOptions.PrefetchMetadata` is specified, and the PE headers of the image are invalid.</exception>
  public PEReader(Stream peStream, PEStreamOptions options);

  /// <summary>Creates a Portable Executable reader over a PE image of the given size beginning at the stream's current position.</summary>
  /// <param name="peStream">A PE image stream.</param>
  /// <param name="options">Options specifying how sections of the PE image are read from the stream.</param>
  /// <param name="size">The PE image size.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`size` is negative or extends past the end of the stream.</exception>
  /// <exception cref="T:System.IO.IOException">Error reading from the stream (only when prefetching data).</exception>
  /// <exception cref="T:System.BadImageFormatException">`System.Reflection.PortableExecutable.PEStreamOptions.PrefetchMetadata` is specified, and the PE headers of the image are invalid.</exception>
  public PEReader(Stream peStream, PEStreamOptions options, int size);

  /// <summary>Disposes all memory allocated by the reader.</summary>
  public void Dispose();

  /// <summary>Gets a `System.Reflection.PortableExecutable.PEMemoryBlock` object containing the entire PE image.</summary>
  /// <exception cref="T:System.InvalidOperationException">The entire PE image is not available.</exception>
  /// <returns>A memory block that contains the entire PE image.</returns>
  public PEMemoryBlock GetEntireImage();

  /// <summary>Loads a PE section that contains CLI metadata.</summary>
  /// <exception cref="T:System.InvalidOperationException">The PE image doesn't contain metadata (`System.Reflection.PortableExecutable.PEReader.HasMetadata` returns `false`).</exception>
  /// <exception cref="T:System.BadImageFormatException">The PE headers contain invalid data.</exception>
  /// <exception cref="T:System.IO.IOException">IO error while reading from the underlying stream.</exception>
  /// <returns>A memory block that contains the CLI metadata.</returns>
  public PEMemoryBlock GetMetadata();

  /// <summary>Loads the PE section that contains the specified relative virtual address into memory and returns a memory block that starts at that address and ends at the end of the containing section.</summary>
  /// <param name="relativeVirtualAddress">The Relative Virtual Address of the data to read.</param>
  /// <exception cref="T:System.BadImageFormatException">The PE headers contain invalid data.</exception>
  /// <exception cref="T:System.IO.IOException">An IO error occurred while reading from the underlying stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">The PE image is not available.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`relativeVirtualAddress` is negative.</exception>
  /// <returns>A memory block that starts at `relativeVirtualAddress` and ends at the end of the containing section, or an empty block if `relativeVirtualAddress` doesn't represent a location in any of the PE sections of this PE image.</returns>
  public PEMemoryBlock GetSectionData(int relativeVirtualAddress);

  /// <summary>Loads the PE section with the specified name into memory and returns a memory block that spans the section.</summary>
  /// <param name="sectionName">The name of the section.</param>
  /// <exception cref="T:System.ArgumentNullException">`sectionName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The PE image is not available.</exception>
  /// <returns>A memory block that spans the section, or an empty block if no section of the given `sectionName` exists in this PE image.</returns>
  public PEMemoryBlock GetSectionData(string sectionName);

  /// <summary>Reads the data pointed to by the specified Debug Directory entry and interprets it as CodeView.</summary>
  /// <param name="entry">A Debug Directory entry instance.</param>
  /// <exception cref="T:System.ArgumentException">`entry` is not a CodeView entry.</exception>
  /// <exception cref="T:System.BadImageFormatException">Bad format of the data.</exception>
  /// <exception cref="T:System.IO.IOException">IO error while reading from the underlying stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">The PE image is not available.</exception>
  /// <returns>A code view debug directory data instance.</returns>
  public CodeViewDebugDirectoryData ReadCodeViewDebugDirectoryData(DebugDirectoryEntry entry);

  /// <summary>Reads all Debug Directory table entries.</summary>
  /// <exception cref="T:System.BadImageFormatException">Bad format of the entry.</exception>
  /// <exception cref="T:System.IO.IOException">IO error while reading from the underlying stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">The PE image is not available.</exception>
  /// <returns>An array of Debug Directory table entries.</returns>
  public ImmutableArray<DebugDirectoryEntry> ReadDebugDirectory();

  /// <summary>Reads the data pointed to by the specified Debug Directory entry and interprets it as an Embedded Portable PDB blob.</summary>
  /// <param name="entry">The Debug Directory entry whose data is to be read.</param>
  /// <exception cref="T:System.ArgumentException">`entry` is not a `System.Reflection.PortableExecutable.DebugDirectoryEntryType.EmbeddedPortablePdb` entry.</exception>
  /// <exception cref="T:System.BadImageFormatException">Bad format of the data.</exception>
  /// <exception cref="T:System.InvalidOperationException">PE image not available.</exception>
  /// <returns>The provider of a metadata reader for reading a Portable PDB image.</returns>
  public MetadataReaderProvider ReadEmbeddedPortablePdbDebugDirectoryData(DebugDirectoryEntry entry);

  /// <summary>Reads the data pointed to by the specified Debug Directory entry and interprets it as a PDB Checksum entry.</summary>
  /// <param name="entry">The Debug Directory entry whose data is to be read.</param>
  /// <exception cref="T:System.ArgumentException">`entry` is not a PDB Checksum entry.</exception>
  /// <exception cref="T:System.BadImageFormatException">Bad format of the data.</exception>
  /// <exception cref="T:System.IO.IOException">IO error while reading from the underlying stream.</exception>
  /// <exception cref="T:System.InvalidOperationException">The PE image is not available.</exception>
  /// <returns>The PDB Checksum entry.</returns>
  public PdbChecksumDebugDirectoryData ReadPdbChecksumDebugDirectoryData(DebugDirectoryEntry entry);

  /// <summary>Opens a Portable PDB associated with this PE image.</summary>
  /// <param name="peImagePath">The path to the PE image. The path is used to locate the PDB file located in the directory containing the PE file.</param>
  /// <param name="pdbFileStreamProvider">If specified, called to open a `System.IO.Stream` for a given file path. The provider is expected to either return a readable and seekable `System.IO.Stream`, or `null` if the target file doesn't exist or should be ignored for some reason. The provider should throw `System.IO.IOException` if it fails to open the file due to an unexpected IO error.</param>
  /// <param name="pdbReaderProvider">If successful, a new instance of `System.Reflection.Metadata.MetadataReaderProvider` to be used to read the Portable PDB.</param>
  /// <param name="pdbPath">If successful and the PDB is found in a file, the path to the file, or `null` if the PDB is embedded in the PE image itself.</param>
  /// <exception cref="T:System.ArgumentNullException">`peImagePath` or `pdbFileStreamProvider` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream returned from `pdbFileStreamProvider` doesn't support read and seek operations.</exception>
  /// <exception cref="T:System.BadImageFormatException">No matching PDB file was found due to an error: The PE image or the PDB is invalid.</exception>
  /// <exception cref="T:System.IO.IOException">No matching PDB file was found due to an error: An IO error occurred while reading the PE image or the PDB.</exception>
  /// <returns>`true` if the PE image has a PDB associated with it and the PDB has been successfully opened; otherwise, `false`.</returns>
  public bool TryOpenAssociatedPortablePdb(string peImagePath, Func<string,Stream> pdbFileStreamProvider, out MetadataReaderProvider pdbReaderProvider, out string pdbPath);
}
