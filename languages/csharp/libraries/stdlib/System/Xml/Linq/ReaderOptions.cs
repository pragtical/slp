using System.Xml.Linq;

/// <summary>Specifies whether to omit duplicate namespaces when loading an `System.Xml.Linq.XDocument` with an `System.Xml.XmlReader`.</summary>
public enum ReaderOptions {

  /// <summary>No reader options specified.</summary>
  None,

  /// <summary>Omit duplicate namespaces when loading the `System.Xml.Linq.XDocument`.</summary>
  OmitDuplicateNamespaces,
}
