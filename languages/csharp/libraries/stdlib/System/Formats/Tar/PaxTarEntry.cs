using System.Formats.Tar;

/// <summary>Represents a tar entry in the PAX format.</summary>
public class PaxTarEntry : PosixTarEntry {

  /// <summary>Returns the extended attributes for this entry.</summary>
  public IReadOnlyDictionary<string,string> ExtendedAttributes { get; }

  /// <summary>Initializes a new `System.Formats.Tar.PaxTarEntry` instance by converting the specified `other` entry into the PAX format.</summary>
  /// <param name="other">The `System.Formats.Tar.TarEntry` instance to convert to the PAX format.</param>
  /// <exception cref="T:System.ArgumentException">`other` is a `System.Formats.Tar.PaxGlobalExtendedAttributesTarEntry` instance. -or- The entry type of `other` is not supported in the PAX format.</exception>
  public PaxTarEntry(TarEntry other);

  /// <summary>Initializes a new `System.Formats.Tar.PaxTarEntry` instance with the specified entry type and entry name, and the default extended attributes.</summary>
  /// <param name="entryType">The type of the entry.</param>
  /// <param name="entryName">A string with the path and file name of this entry.</param>
  /// <exception cref="T:System.ArgumentNullException">`entryName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`entryName` is empty. -or- The entry type is not supported for creating an entry in the PAX format.</exception>
  public PaxTarEntry(TarEntryType entryType, string entryName);

  /// <summary>Initializes a new `System.Formats.Tar.PaxTarEntry` instance with the specified entry type, entry name, and extended attributes enumeration.</summary>
  /// <param name="entryType">The type of the entry.</param>
  /// <param name="entryName">A string with the path and file name of this entry.</param>
  /// <param name="extendedAttributes">An enumeration of string key-value pairs that represents the metadata to include in the extended attributes entry that precedes the current entry.</param>
  /// <exception cref="T:System.ArgumentNullException">`extendedAttributes` or `entryName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`entryName` is empty. -or- The entry type is not supported for creating an entry in the PAX format.</exception>
  public PaxTarEntry(TarEntryType entryType, string entryName, IEnumerable<KeyValuePair<string,string>> extendedAttributes);
}
