using System.Reflection.PortableExecutable;

/// <summary>Defines the header for a portable executable (PE) file.</summary>
public class PEHeaderBuilder {

  /// <summary>Returns the dynamic linker library characteristics.</summary>
  /// <returns>An object that describes the dynamic linker library characteristics.</returns>
  public DllCharacteristics DllCharacteristics { get; }

  /// <summary>The alignment factor (in bytes) that is used to align the raw data of sections in the image file. The value should be a power of 2 between 512 and 64K, inclusive. The default is 512. If the section alignment is less than the architecture's page size, then file alignment must match the section alignment.</summary>
  public int FileAlignment { get; }

  /// <summary>The preferred address of the first byte of image when loaded into memory; must be a multiple of 64K.</summary>
  /// <returns>A number representing the preferred address of the first byte of image when loaded into memory.</returns>
  public ulong ImageBase { get; }

  /// <summary>Returns the image characteristics.</summary>
  /// <returns>An object representing the image characteristics.</returns>
  public Characteristics ImageCharacteristics { get; }

  /// <summary>The target machine's CPU architecture.</summary>
  /// <returns>One of the enumeration values representing the different CPU architectures.</returns>
  public Machine Machine { get; }

  /// <summary>The major version number of the image.</summary>
  /// <returns>A number the size of a `System.UInt16` representing the major version number of the image.</returns>
  public ushort MajorImageVersion { get; }

  /// <summary>The linker major version number.</summary>
  /// <returns>A number the size of a `System.Byte` representing the linker major version number.</returns>
  public byte MajorLinkerVersion { get; }

  /// <summary>The major version number of the required operating system.</summary>
  /// <returns>A number the size of a `System.UInt16` representing the major version number of the required operating system.</returns>
  public ushort MajorOperatingSystemVersion { get; }

  /// <summary>The major version number of the subsystem.</summary>
  /// <returns>A number the size of a `System.UInt16` representing the major version number of the subsystem.</returns>
  public ushort MajorSubsystemVersion { get; }

  /// <summary>The minor version number of the image.</summary>
  /// <returns>A number the size of a `System.UInt16` representing the minor version number of the image.</returns>
  public ushort MinorImageVersion { get; }

  /// <summary>The linker minor version number.</summary>
  /// <returns>A number the size of a `System.Byte` representing the linker minor version number.</returns>
  public byte MinorLinkerVersion { get; }

  /// <summary>The minor version number of the required operating system.</summary>
  /// <returns>A number the size of a `System.UInt16` representing the minor version number of the required operating system.</returns>
  public ushort MinorOperatingSystemVersion { get; }

  /// <summary>The minor version number of the subsystem.</summary>
  /// <returns>A number the size of a `System.UInt16` representing the minor version number of the subsystem.</returns>
  public ushort MinorSubsystemVersion { get; }

  /// <summary>The alignment (in bytes) of sections when they are loaded into memory.</summary>
  /// <returns>A number representing the alignment (in bytes) of sections when they are loaded into memory. It must be greater than or equal to the file alignment. The default is the page size for the architecture.</returns>
  public int SectionAlignment { get; }

  /// <summary>The size of the local heap space to commit.</summary>
  /// <returns>A number representing the size of the local heap space to commit.</returns>
  public ulong SizeOfHeapCommit { get; }

  /// <summary>The size of the local heap space to reserve. Only `System.Reflection.PortableExecutable.PEHeaderBuilder.SizeOfHeapCommit` is committed; the rest is made available one page at a time until the reserve size is reached.</summary>
  /// <returns>A number representing the size of the local heap space to reserve.</returns>
  public ulong SizeOfHeapReserve { get; }

  /// <summary>The size of the stack to commit.</summary>
  /// <returns>A number representing the size of the stack to commit.</returns>
  public ulong SizeOfStackCommit { get; }

  /// <summary>The size of the stack to reserve. Only `System.Reflection.PortableExecutable.PEHeaderBuilder.SizeOfStackCommit` is committed; the rest is made available one page at a time until the reserve size is reached.</summary>
  /// <returns>A number representing the size of the stack to reserve.</returns>
  public ulong SizeOfStackReserve { get; }

  /// <summary>The subsystem that is required to run this image.</summary>
  /// <returns>A `System.Reflection.PortableExecutable.Subsystem` instance.</returns>
  public Subsystem Subsystem { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.PortableExecutable.PEHeader` class.</summary>
  /// <param name="machine">The target machine's CPU architecture.</param>
  /// <param name="sectionAlignment">The alignment (in bytes) of sections when they are loaded into memory. It must be greater than or equal to `fileAlignment`. The default is the page size for the architecture.</param>
  /// <param name="fileAlignment">The alignment factor (in bytes) that is used to align the raw data of sections in the image file. The value should be a power of 2 between 512 and 64K, inclusive. The default is 512. If the `sectionAlignment` is less than the architecture's page size, then `fileAlignment` must match `sectionAlignment`.</param>
  /// <param name="imageBase">The preferred address of the first byte of image when loaded into memory; must be a multiple of 64K.</param>
  /// <param name="majorLinkerVersion">The linker major version number.</param>
  /// <param name="minorLinkerVersion">The linker minor version number.</param>
  /// <param name="majorOperatingSystemVersion">The major version number of the required operating system.</param>
  /// <param name="minorOperatingSystemVersion">The minor version number of the required operating system.</param>
  /// <param name="majorImageVersion">The major version number of the image.</param>
  /// <param name="minorImageVersion">The minor version number of the image.</param>
  /// <param name="majorSubsystemVersion">The major version number of the subsystem.</param>
  /// <param name="minorSubsystemVersion">The minor version number of the subsystem.</param>
  /// <param name="subsystem">The subsystem required to run the image.</param>
  /// <param name="dllCharacteristics">An object describing the characteristics of the dynamic link library.</param>
  /// <param name="imageCharacteristics">An object describing the characteristics of the image.</param>
  /// <param name="sizeOfStackReserve">The size of the stack to reserve. Only `sizeOfStackCommit` is committed; the rest is made available one page at a time until the reserve size is reached.</param>
  /// <param name="sizeOfStackCommit">The size of the stack to commit.</param>
  /// <param name="sizeOfHeapReserve">The size of the local heap space to reserve. Only `sizeOfHeapCommit` is committed; the rest is made available one page at a time until the reserve size is reached.</param>
  /// <param name="sizeOfHeapCommit">The size of the local heap space to commit.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fileAlignment` is not power of 2 between 512 and 64K. -or- `sectionAlignment` not power of 2. -or- `sectionAlignment` is less than `fileAlignment`.</exception>
  public PEHeaderBuilder(Machine machine = 0, int sectionAlignment = 8192, int fileAlignment = 512, ulong imageBase = 4194304, byte majorLinkerVersion = 48, byte minorLinkerVersion = 0, ushort majorOperatingSystemVersion = 4, ushort minorOperatingSystemVersion = 0, ushort majorImageVersion = 0, ushort minorImageVersion = 0, ushort majorSubsystemVersion = 4, ushort minorSubsystemVersion = 0, Subsystem subsystem = 3, DllCharacteristics dllCharacteristics = 34112, Characteristics imageCharacteristics = 8192, ulong sizeOfStackReserve = 1048576, ulong sizeOfStackCommit = 4096, ulong sizeOfHeapReserve = 1048576, ulong sizeOfHeapCommit = 4096);

  /// <summary>Creates an executable header.</summary>
  /// <returns>A `System.Reflection.PortableExecutable.PEHeaderBuilder` instance representing the executable header.</returns>
  public static PEHeaderBuilder CreateExecutableHeader();

  /// <summary>Creates a library header.</summary>
  /// <returns>A `System.Reflection.PortableExecutable.PEHeaderBuilder` instance representing the library header.</returns>
  public static PEHeaderBuilder CreateLibraryHeader();
}
