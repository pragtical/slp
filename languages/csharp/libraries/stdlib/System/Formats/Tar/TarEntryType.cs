using System.Formats.Tar;

/// <summary>Specifies the tar entry types.</summary>
public enum TarEntryType {

  /// <summary>V7 Regular file. This entry type is specific to the `System.Formats.Tar.TarEntryFormat.V7` format.</summary>
  V7RegularFile,

  /// <summary>Regular file. This entry type is specific to the `System.Formats.Tar.TarEntryFormat.Ustar`, `System.Formats.Tar.TarEntryFormat.Pax` and `System.Formats.Tar.TarEntryFormat.Gnu` formats.</summary>
  RegularFile,

  /// <summary>Hard link.</summary>
  HardLink,

  /// <summary>Symbolic link.</summary>
  SymbolicLink,

  /// <summary>Character device special file. This entry type is supported only in the Unix platforms for writing.</summary>
  CharacterDevice,

  /// <summary>Block device special file. This entry type is supported only in the Unix platforms for writing.</summary>
  BlockDevice,

  /// <summary>Directory.</summary>
  Directory,

  /// <summary>FIFO special file. This entry type is supported only in the Unix platforms for writing.</summary>
  Fifo,

  /// <summary>GNU contiguous file. This entry type is specific to the `System.Formats.Tar.TarEntryFormat.Gnu` format, and is treated as a `System.Formats.Tar.TarEntryType.RegularFile` entry type.</summary>
  ContiguousFile,

  /// <summary>GNU directory with a list of entries. This entry type is specific to the `System.Formats.Tar.TarEntryFormat.Gnu` format, and is treated as a `System.Formats.Tar.TarEntryType.Directory` entry type that contains a data section.</summary>
  DirectoryList,

  /// <summary>GNU long link. Metadata entry type.</summary>
  LongLink,

  /// <summary>GNU long path. Metadata entry type.</summary>
  LongPath,

  /// <summary>GNU multi-volume file. This entry type is specific to the `System.Formats.Tar.TarEntryFormat.Gnu` format and is not supported for writing.</summary>
  MultiVolume,

  /// <summary>GNU file to be renamed/symlinked. This entry type is specific to the `System.Formats.Tar.TarEntryFormat.Gnu` format. It is considered unsafe and is ignored by other tools.</summary>
  RenamedOrSymlinked,

  /// <summary>GNU sparse file. This entry type is specific to the `System.Formats.Tar.TarEntryFormat.Gnu` format and is not supported for writing.</summary>
  SparseFile,

  /// <summary>GNU tape volume. This entry type is specific to the `System.Formats.Tar.TarEntryFormat.Gnu` format and is not supported for writing.</summary>
  TapeVolume,

  /// <summary>PAX Global Extended Attributes entry. Metadata entry type.</summary>
  GlobalExtendedAttributes,

  /// <summary>PAX Extended Attributes entry. Metadata entry type.</summary>
  ExtendedAttributes,
}
