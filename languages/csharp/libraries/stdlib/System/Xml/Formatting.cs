using System.Xml;

/// <summary>Specifies formatting options for the `System.Xml.XmlTextWriter`.</summary>
public enum Formatting {

  /// <summary>No special formatting is applied. This is the default.</summary>
  None,

  /// <summary>Causes child elements to be indented according to the `System.Xml.XmlTextWriter.Indentation` and `System.Xml.XmlTextWriter.IndentChar` settings. This option indents element content only; mixed content is not affected. For the XML 1.0 definitions of these terms, see the World Wide Web Consortium (W3C) documentation Element Content and Mixed Content.</summary>
  Indented,
}
