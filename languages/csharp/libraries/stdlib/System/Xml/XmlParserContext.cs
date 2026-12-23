using System.Xml;

/// <summary>Provides all the context information required by the `System.Xml.XmlReader` to parse an XML fragment.</summary>
public class XmlParserContext {

  /// <summary>Gets or sets the base URI.</summary>
  /// <returns>The base URI to use to resolve the DTD file.</returns>
  public string BaseURI { get; set; }

  /// <summary>Gets or sets the name of the document type declaration.</summary>
  /// <returns>The name of the document type declaration.</returns>
  public string DocTypeName { get; set; }

  /// <summary>Gets or sets the encoding type.</summary>
  /// <returns>An `System.Text.Encoding` object indicating the encoding type.</returns>
  public Encoding Encoding { get; set; }

  /// <summary>Gets or sets the internal DTD subset.</summary>
  /// <returns>The internal DTD subset. For example, this property returns everything between the square brackets `&lt;!DOCTYPE doc [...]&gt;`.</returns>
  public string InternalSubset { get; set; }

  /// <summary>Gets or sets the `System.Xml.XmlNamespaceManager`.</summary>
  /// <returns>The `XmlNamespaceManager`.</returns>
  public XmlNamespaceManager NamespaceManager { get; set; }

  /// <summary>Gets the `System.Xml.XmlNameTable` used to atomize strings. For more information on atomized strings, see `System.Xml.XmlNameTable`.</summary>
  /// <returns>The `XmlNameTable`.</returns>
  public XmlNameTable NameTable { get; set; }

  /// <summary>Gets or sets the public identifier.</summary>
  /// <returns>The public identifier.</returns>
  public string PublicId { get; set; }

  /// <summary>Gets or sets the system identifier.</summary>
  /// <returns>The system identifier.</returns>
  public string SystemId { get; set; }

  /// <summary>Gets or sets the current `xml:lang` scope.</summary>
  /// <returns>The current `xml:lang` scope. If there is no `xml:lang` in scope, `String.Empty` is returned.</returns>
  public string XmlLang { get; set; }

  /// <summary>Gets or sets the current `xml:space` scope.</summary>
  /// <returns>An `System.Xml.XmlSpace` value indicating the `xml:space` scope.</returns>
  public XmlSpace XmlSpace { get; set; }

  /// <summary>Initializes a new instance of the `XmlParserContext` class with the specified `System.Xml.XmlNameTable`, `System.Xml.XmlNamespaceManager`, base URI, `xml:lang`, `xml:space`, and document type values.</summary>
  /// <param name="nt">The `System.Xml.XmlNameTable` to use to atomize strings. If this is `null`, the name table used to construct the `nsMgr` is used instead. For more information about atomized strings, see `System.Xml.XmlNameTable`.</param>
  /// <param name="nsMgr">The `System.Xml.XmlNamespaceManager` to use for looking up namespace information, or `null`.</param>
  /// <param name="docTypeName">The name of the document type declaration.</param>
  /// <param name="pubId">The public identifier.</param>
  /// <param name="sysId">The system identifier.</param>
  /// <param name="internalSubset">The internal DTD subset. The DTD subset is used for entity resolution, not for document validation.</param>
  /// <param name="baseURI">The base URI for the XML fragment (the location from which the fragment was loaded).</param>
  /// <param name="xmlLang">The `xml:lang` scope.</param>
  /// <param name="xmlSpace">An `System.Xml.XmlSpace` value indicating the `xml:space` scope.</param>
  /// <exception cref="T:System.Xml.XmlException">`nt` is not the same `XmlNameTable` used to construct `nsMgr`.</exception>
  public XmlParserContext(XmlNameTable nt, XmlNamespaceManager nsMgr, string docTypeName, string pubId, string sysId, string internalSubset, string baseURI, string xmlLang, XmlSpace xmlSpace);

  /// <summary>Initializes a new instance of the `XmlParserContext` class with the specified `System.Xml.XmlNameTable`, `System.Xml.XmlNamespaceManager`, base URI, `xml:lang`, `xml:space`, encoding, and document type values.</summary>
  /// <param name="nt">The `System.Xml.XmlNameTable` to use to atomize strings. If this is `null`, the name table used to construct the `nsMgr` is used instead. For more information about atomized strings, see `System.Xml.XmlNameTable`.</param>
  /// <param name="nsMgr">The `System.Xml.XmlNamespaceManager` to use for looking up namespace information, or `null`.</param>
  /// <param name="docTypeName">The name of the document type declaration.</param>
  /// <param name="pubId">The public identifier.</param>
  /// <param name="sysId">The system identifier.</param>
  /// <param name="internalSubset">The internal DTD subset. The DTD is used for entity resolution, not for document validation.</param>
  /// <param name="baseURI">The base URI for the XML fragment (the location from which the fragment was loaded).</param>
  /// <param name="xmlLang">The `xml:lang` scope.</param>
  /// <param name="xmlSpace">An `System.Xml.XmlSpace` value indicating the `xml:space` scope.</param>
  /// <param name="enc">An `System.Text.Encoding` object indicating the encoding setting.</param>
  /// <exception cref="T:System.Xml.XmlException">`nt` is not the same `XmlNameTable` used to construct `nsMgr`.</exception>
  public XmlParserContext(XmlNameTable nt, XmlNamespaceManager nsMgr, string docTypeName, string pubId, string sysId, string internalSubset, string baseURI, string xmlLang, XmlSpace xmlSpace, Encoding enc);

  /// <summary>Initializes a new instance of the `XmlParserContext` class with the specified `System.Xml.XmlNameTable`, `System.Xml.XmlNamespaceManager`, `xml:lang`, and `xml:space` values.</summary>
  /// <param name="nt">The `System.Xml.XmlNameTable` to use to atomize strings. If this is `null`, the name table used to construct the `nsMgr` is used instead. For more information about atomized strings, see `System.Xml.XmlNameTable`.</param>
  /// <param name="nsMgr">The `System.Xml.XmlNamespaceManager` to use for looking up namespace information, or `null`.</param>
  /// <param name="xmlLang">The `xml:lang` scope.</param>
  /// <param name="xmlSpace">An `System.Xml.XmlSpace` value indicating the `xml:space` scope.</param>
  /// <exception cref="T:System.Xml.XmlException">`nt` is not the same `XmlNameTable` used to construct `nsMgr`.</exception>
  public XmlParserContext(XmlNameTable nt, XmlNamespaceManager nsMgr, string xmlLang, XmlSpace xmlSpace);

  /// <summary>Initializes a new instance of the `XmlParserContext` class with the specified `System.Xml.XmlNameTable`, `System.Xml.XmlNamespaceManager`, `xml:lang`, `xml:space`, and encoding.</summary>
  /// <param name="nt">The `System.Xml.XmlNameTable` to use to atomize strings. If this is `null`, the name table used to construct the `nsMgr` is used instead. For more information on atomized strings, see `System.Xml.XmlNameTable`.</param>
  /// <param name="nsMgr">The `System.Xml.XmlNamespaceManager` to use for looking up namespace information, or `null`.</param>
  /// <param name="xmlLang">The `xml:lang` scope.</param>
  /// <param name="xmlSpace">An `System.Xml.XmlSpace` value indicating the `xml:space` scope.</param>
  /// <param name="enc">An `System.Text.Encoding` object indicating the encoding setting.</param>
  /// <exception cref="T:System.Xml.XmlException">`nt` is not the same `XmlNameTable` used to construct `nsMgr`.</exception>
  public XmlParserContext(XmlNameTable nt, XmlNamespaceManager nsMgr, string xmlLang, XmlSpace xmlSpace, Encoding enc);
}
