using System.Formats.Tar;

/// <summary>Represents a global extended attributes tar entry of the PAX format.</summary>
public class PaxGlobalExtendedAttributesTarEntry : PosixTarEntry {

  /// <summary>Returns the global extended attributes stored in this entry.</summary>
  public IReadOnlyDictionary<string,string> GlobalExtendedAttributes { get; }

  /// <summary>Initializes a new `System.Formats.Tar.PaxGlobalExtendedAttributesTarEntry` instance with the specified global extended attributes enumeration.</summary>
  /// <param name="globalExtendedAttributes">An enumeration of string key-value pairs that represents the metadata to include as global extended attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`globalExtendedAttributes` is `null`.</exception>
  public PaxGlobalExtendedAttributesTarEntry(IEnumerable<KeyValuePair<string,string>> globalExtendedAttributes);
}
