using System.Xml.Resolvers;

/// <summary>The `System.Xml.Resolvers.XmlKnownDtds` enumeration is used by the `System.Xml.Resolvers.XmlPreloadedResolver` and defines which well-known DTDs that the `System.Xml.Resolvers.XmlPreloadedResolver` recognizes.</summary>
public enum XmlKnownDtds {

  /// <summary>Specifies that the `System.Xml.Resolvers.XmlPreloadedResolver` will not recognize any of the predefined DTDs.</summary>
  None,

  /// <summary>Specifies that the `System.Xml.Resolvers.XmlPreloadedResolver` will recognize DTDs and entities that are defined in XHTML 1.0.</summary>
  Xhtml10,

  /// <summary>Specifies that the `System.Xml.Resolvers.XmlPreloadedResolver` will recognize DTDs and entities that are defined in RSS 0.91.</summary>
  Rss091,

  /// <summary>Specifies that the `System.Xml.Resolvers.XmlPreloadedResolver` will recognize all currently supported DTDs. This is the default behavior.</summary>
  All,
}
