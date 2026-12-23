using System.Reflection.PortableExecutable;

/// <summary>Represents the Common Object File Format (COFF) file characteristics.</summary>
public enum Characteristics {

  /// <summary>Indicates that the image doesn't contain base relocations and must therefore be loaded at its preferred base address.</summary>
  RelocsStripped,

  /// <summary>Indicates that the image file is valid and can be run.</summary>
  ExecutableImage,

  /// <summary>Indicates that COFF line numbers have been removed from the file. This flag is deprecated and should be zero.</summary>
  LineNumsStripped,

  /// <summary>Indicates that COFF symbol table entries for local symbols have been removed from the file. This flag is deprecated and should be zero.</summary>
  LocalSymsStripped,

  /// <summary>Indicates that the operating system should aggressively trim the working set for this file. This flag is deprecated and should be zero.</summary>
  AggressiveWSTrim,

  /// <summary>Indicates that this executable file can handle memory addresses greater than 2 GB.</summary>
  LargeAddressAware,

  /// <summary>Indicates that this file uses a little endian byte order. This flag is deprecated and should be zero.</summary>
  BytesReversedLo,

  /// <summary>Indicates that this file is for a 32-bit machine.</summary>
  Bit32Machine,

  /// <summary>Indicates that debugging information is removed from the image file.</summary>
  DebugStripped,

  /// <summary>Indicates that the image should be fully loaded and copied into the swap file if it's located on a removable media.</summary>
  RemovableRunFromSwap,

  /// <summary>Indicates that the image should be fully loaded and copied into the swap file if it's located on a network media.</summary>
  NetRunFromSwap,

  /// <summary>Indicates that the image file is a system file, not a user program.</summary>
  System,

  /// <summary>Indicates that the image file is a dynamic-link library (DLL).</summary>
  Dll,

  /// <summary>Indicates that the file should be run only on a uniprocessor machine.</summary>
  UpSystemOnly,

  /// <summary>Indicates that this file uses a big endian byte order. This flag is deprecated and should be zero.</summary>
  BytesReversedHi,
}
