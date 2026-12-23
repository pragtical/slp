using System.Formats.Tar;

/// <summary>Represents a tar entry from an archive of the V7 format.</summary>
public class V7TarEntry : TarEntry {

  /// <summary>Initializes a new `System.Formats.Tar.V7TarEntry` instance by converting the specified `other` entry into the V7 format.</summary>
  /// <param name="other">The `System.Formats.Tar.TarEntry` instance to convert to the V7 format.</param>
  /// <exception cref="T:System.ArgumentException">`other` is a `System.Formats.Tar.PaxGlobalExtendedAttributesTarEntry` and cannot be converted. -or- The entry type of `other` is not supported in the V7 format.</exception>
  public V7TarEntry(TarEntry other);

  /// <summary>Initializes a new `System.Formats.Tar.V7TarEntry` instance with the specified entry type and entry name.</summary>
  /// <param name="entryType">The type of the entry.</param>
  /// <param name="entryName">A string with the path and file name of this entry.</param>
  /// <exception cref="T:System.ArgumentNullException">`entryName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`entryName` is empty. -or- The entry type is not supported for creating an entry in the V7 format.</exception>
  public V7TarEntry(TarEntryType entryType, string entryName);
}
