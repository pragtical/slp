using System.Xml.Linq;

/// <summary>Specifies serialization options.</summary>
public enum SaveOptions {

  /// <summary>Format (indent) the XML while serializing.</summary>
  None,

  /// <summary>Preserve all insignificant white space while serializing.</summary>
  DisableFormatting,

  /// <summary>Remove the duplicate namespace declarations while serializing.</summary>
  OmitDuplicateNamespaces,
}
