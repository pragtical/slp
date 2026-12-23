using System.Formats.Tar;

/// <summary>Represents a tar entry from an archive of the Ustar format.</summary>
public class UstarTarEntry : PosixTarEntry {

  /// <summary>Initializes a new `System.Formats.Tar.UstarTarEntry` instance by converting the specified `other` entry into the Ustar format.</summary>
  /// <param name="other">The `System.Formats.Tar.TarEntry` instance to convert to the Ustar format.</param>
  /// <exception cref="T:System.ArgumentException">`other` is a `System.Formats.Tar.PaxGlobalExtendedAttributesTarEntry` instance. -or- The entry type of `other` is not supported in the Ustar format.</exception>
  public UstarTarEntry(TarEntry other);

  /// <summary>Initializes a new `System.Formats.Tar.UstarTarEntry` instance with the specified entry type and entry name.</summary>
  /// <param name="entryType">The type of the entry.</param>
  /// <param name="entryName">A string with the path and file name of this entry.</param>
  /// <exception cref="T:System.ArgumentNullException">`entryName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`entryName` is empty. -or- The entry type is not supported for creating an entry in the Ustar format.</exception>
  public UstarTarEntry(TarEntryType entryType, string entryName);
}
