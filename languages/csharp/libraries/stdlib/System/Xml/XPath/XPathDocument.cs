using System.Xml.XPath;

/// <summary>Provides a fast, read-only, in-memory representation of an XML document by using the XPath data model.</summary>
public class XPathDocument {

  /// <summary>Initializes a new instance of the `System.Xml.XPath.XPathDocument` class from the XML data in the specified `System.IO.Stream` object.</summary>
  /// <param name="stream">The `System.IO.Stream` object that contains the XML data.</param>
  /// <exception cref="T:System.Xml.XmlException">An error was encountered in the XML data. The `System.Xml.XPath.XPathDocument` remains empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.IO.Stream` object passed as a parameter is `null`.</exception>
  public XPathDocument(Stream stream);

  /// <summary>Initializes a new instance of the `System.Xml.XPath.XPathDocument` class from the XML data that is contained in the specified `System.IO.TextReader` object.</summary>
  /// <param name="textReader">The `System.IO.TextReader` object that contains the XML data.</param>
  /// <exception cref="T:System.Xml.XmlException">An error was encountered in the XML data. The `System.Xml.XPath.XPathDocument` remains empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.IO.TextReader` object passed as a parameter is `null`.</exception>
  public XPathDocument(TextReader textReader);

  /// <summary>Initializes a new instance of the `System.Xml.XPath.XPathDocument` class from the XML data in the specified file.</summary>
  /// <param name="uri">The path of the file that contains the XML data.</param>
  /// <exception cref="T:System.Xml.XmlException">An error was encountered in the XML data. The `System.Xml.XPath.XPathDocument` remains empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">The file path parameter is `null`.</exception>
  public XPathDocument(string uri);

  /// <summary>Initializes a new instance of the `System.Xml.XPath.XPathDocument` class from the XML data in the file specified with the white space handling specified.</summary>
  /// <param name="uri">The path of the file that contains the XML data.</param>
  /// <param name="space">An `System.Xml.XmlSpace` object.</param>
  /// <exception cref="T:System.Xml.XmlException">An error was encountered in the XML data. The `System.Xml.XPath.XPathDocument` remains empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">The file path parameter or `System.Xml.XmlSpace` object parameter is `null`.</exception>
  public XPathDocument(string uri, XmlSpace space);

  /// <summary>Initializes a new instance of the `System.Xml.XPath.XPathDocument` class from the XML data that is contained in the specified `System.Xml.XmlReader` object.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` object that contains the XML data.</param>
  /// <exception cref="T:System.Xml.XmlException">An error was encountered in the XML data. The `System.Xml.XPath.XPathDocument` remains empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlReader` object passed as a parameter is `null`.</exception>
  public XPathDocument(XmlReader reader);

  /// <summary>Initializes a new instance of the `System.Xml.XPath.XPathDocument` class from the XML data that is contained in the specified `System.Xml.XmlReader` object with the specified white space handling.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` object that contains the XML data.</param>
  /// <param name="space">An `System.Xml.XmlSpace` object.</param>
  /// <exception cref="T:System.Xml.XmlException">An error was encountered in the XML data. The `System.Xml.XPath.XPathDocument` remains empty.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `System.Xml.XmlReader` object parameter or `System.Xml.XmlSpace` object parameter is `null`.</exception>
  public XPathDocument(XmlReader reader, XmlSpace space);

  /// <summary>Initializes a read-only `System.Xml.XPath.XPathNavigator` object for navigating through nodes in this `System.Xml.XPath.XPathDocument`.</summary>
  /// <returns>A read-only `System.Xml.XPath.XPathNavigator` object.</returns>
  public XPathNavigator CreateNavigator();
}
