using System.Xml;

/// <summary>Allows structured data to be stored, retrieved, and manipulated through a relational `System.Data.DataSet`.</summary>
public class XmlDataDocument : XmlDocument {

  /// <summary>Gets a `System.Data.DataSet` that provides a relational representation of the data in the `XmlDataDocument`.</summary>
  /// <returns>A `DataSet` that can be used to access the data in the `XmlDataDocument` using a relational model.</returns>
  public DataSet DataSet { get; }

  /// <summary>Initializes a new instance of the `System.Xml.XmlDataDocument` class.</summary>
  public XmlDataDocument();

  /// <summary>Initializes a new instance of the `System.Xml.XmlDataDocument` class with the specified `System.Data.DataSet`.</summary>
  /// <param name="dataset">The `DataSet` to load into `XmlDataDocument`.</param>
  public XmlDataDocument(DataSet dataset);

  /// <summary>Creates a duplicate of the current node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself.</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Creates an element with the specified `System.Xml.XmlNode.Prefix`, `System.Xml.XmlDocument.LocalName` , and `System.Xml.XmlNode.NamespaceURI`.</summary>
  /// <param name="prefix">The prefix of the new element. If String.Empty or `null`, there is no prefix.</param>
  /// <param name="localName">The local name of the new element.</param>
  /// <param name="namespaceURI">The namespace Uniform Resource Identifier (URI) of the new element. If String.Empty or `null`, there is no namespaceURI.</param>
  /// <returns>A new `System.Xml.XmlElement`.</returns>
  public XmlElement CreateElement(string prefix, string localName, string namespaceURI);

  /// <summary>Creates an `System.Xml.XmlEntityReference` with the specified name.</summary>
  /// <param name="name">The name of the entity reference.</param>
  /// <exception cref="T:System.NotSupportedException">Calling this method.</exception>
  /// <returns>An `System.Xml.XmlEntityReference` with the specified name.</returns>
  public XmlEntityReference CreateEntityReference(string name);

  /// <summary>Gets the `System.Xml.XmlElement` with the specified ID. This method is not supported by the `System.Xml.XmlDataDocument` class. Calling this method throws an exception.</summary>
  /// <param name="elemId">The attribute ID to match.</param>
  /// <exception cref="T:System.NotSupportedException">Calling this method.</exception>
  /// <returns>An `System.Xml.XmlElement` with the specified ID.</returns>
  public XmlElement GetElementById(string elemId);

  /// <summary>Retrieves the `System.Xml.XmlElement` associated with the specified `System.Data.DataRow`.</summary>
  /// <param name="r">The `DataRow` whose associated `XmlElement` you want to retrieve.</param>
  /// <returns>The `XmlElement` containing a representation of the specified `DataRow`.</returns>
  public XmlElement GetElementFromRow(DataRow r);

  /// <summary>Returns an `System.Xml.XmlNodeList` containing a list of all descendant elements that match the specified `System.Xml.XmlDocument.Name`.</summary>
  /// <param name="name">The qualified name to match. It is matched against the `System.Xml.XmlDocument.Name` property of the matching node. The special value "*" matches all tags.</param>
  /// <returns>An `System.Xml.XmlNodeList` containing a list of all matching nodes.</returns>
  public XmlNodeList GetElementsByTagName(string name);

  /// <summary>Retrieves the `System.Data.DataRow` associated with the specified `System.Xml.XmlElement`.</summary>
  /// <param name="e">The `XmlElement` whose associated `DataRow` you want to retrieve.</param>
  /// <returns>The `DataRow` containing a representation of the `XmlElement`; `null` if there is no `DataRow` associated with the `XmlElement`.</returns>
  public DataRow GetRowFromElement(XmlElement e);

  /// <summary>Loads the `XmlDataDocument` from the specified stream.</summary>
  /// <param name="inStream">The stream containing the XML document to load.</param>
  public void Load(Stream inStream);

  /// <summary>Loads the `XmlDataDocument` from the specified `System.IO.TextReader`.</summary>
  /// <param name="txtReader">The `TextReader` used to feed the XML data into the document.</param>
  public void Load(TextReader txtReader);

  /// <summary>Loads the `XmlDataDocument` using the specified URL.</summary>
  /// <param name="filename">The URL of the file containing the XML document to load.</param>
  public void Load(string filename);

  /// <summary>Loads the `XmlDataDocument` from the specified `System.Xml.XmlReader`.</summary>
  /// <param name="reader">The `XmlReader` containing the XML document to load.</param>
  /// <exception cref="T:System.NotSupportedException">The XML being loaded contains entity references, and the reader cannot resolve entities.</exception>
  public void Load(XmlReader reader);
}
