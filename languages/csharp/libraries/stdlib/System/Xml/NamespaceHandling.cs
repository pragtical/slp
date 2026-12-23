using System.Xml;

/// <summary>Specifies whether to remove duplicate namespace declarations in the `System.Xml.XmlWriter`.</summary>
public enum NamespaceHandling {

  /// <summary>Specifies that duplicate namespace declarations will not be removed.</summary>
  Default,

  /// <summary>Specifies that duplicate namespace declarations will be removed. For the duplicate namespace to be removed, the prefix and the namespace must match.</summary>
  OmitDuplicates,
}
