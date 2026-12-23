using System.Formats.Tar;

/// <summary>Represents a tar entry in the GNU format.</summary>
public class GnuTarEntry : PosixTarEntry {

  /// <summary>A timestamp that represents the last time the file represented by this entry was accessed.</summary>
  public DateTimeOffset AccessTime { get; set; }

  /// <summary>A timestamp that represents the last time the metadata of the file represented by this entry was changed.</summary>
  public DateTimeOffset ChangeTime { get; set; }

  /// <summary>Initializes a new `System.Formats.Tar.GnuTarEntry` instance by converting the specified `other` entry into the GNU format.</summary>
  /// <param name="other">The `System.Formats.Tar.TarEntry` instance to convert to the GNU format.</param>
  /// <exception cref="T:System.ArgumentException">`other` is a `System.Formats.Tar.PaxGlobalExtendedAttributesTarEntry` instance. -or- The entry type of `other` is not supported in the GNU format.</exception>
  public GnuTarEntry(TarEntry other);

  /// <summary>Initializes a new `System.Formats.Tar.GnuTarEntry` instance with the specified entry type and entry name.</summary>
  /// <param name="entryType">The type of the entry.</param>
  /// <param name="entryName">A string with the path and file name of this entry.</param>
  /// <exception cref="T:System.ArgumentNullException">`entryName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`entryName` is empty. -or- The entry type is not supported for creating an entry in the GNU format.</exception>
  public GnuTarEntry(TarEntryType entryType, string entryName);
}
