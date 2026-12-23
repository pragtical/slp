using System.Xml.Linq;

/// <summary>Represents elements in an XML tree that supports deferred streaming output.</summary>
public class XStreamingElement {

  /// <summary>Gets or sets the name of this streaming element.</summary>
  /// <returns>An `System.Xml.Linq.XName` that contains the name of this streaming element.</returns>
  public XName Name { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XElement` class from the specified `System.Xml.Linq.XName`.</summary>
  /// <param name="name">An `System.Xml.Linq.XName` that contains the name of the element.</param>
  public XStreamingElement(XName name);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XStreamingElement` class with the specified name and content.</summary>
  /// <param name="name">An `System.Xml.Linq.XName` that contains the element name.</param>
  /// <param name="content">The contents of the element.</param>
  public XStreamingElement(XName name, object content);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XStreamingElement` class with the specified name and content.</summary>
  /// <param name="name">An `System.Xml.Linq.XName` that contains the element name.</param>
  /// <param name="content">The contents of the element.</param>
  public XStreamingElement(XName name, params object[] content);

  /// <summary>Adds the specified content as children to this `System.Xml.Linq.XStreamingElement`.</summary>
  /// <param name="content">Content to be added to the streaming element.</param>
  public void Add(object content);

  /// <summary>Adds the specified content as children to this `System.Xml.Linq.XStreamingElement`.</summary>
  /// <param name="content">Content to be added to the streaming element.</param>
  public void Add(params object[] content);

  /// <summary>Outputs this `System.Xml.Linq.XStreamingElement` to the specified `System.IO.Stream`.</summary>
  /// <param name="stream">The stream to output this `System.Xml.Linq.XDocument` to.</param>
  public void Save(Stream stream);

  /// <summary>Outputs this `System.Xml.Linq.XStreamingElement` to the specified `System.IO.Stream`, optionally specifying formatting behavior.</summary>
  /// <param name="stream">The stream to output this `System.Xml.Linq.XDocument` to.</param>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` object that specifies formatting behavior.</param>
  public void Save(Stream stream, SaveOptions options);

  /// <summary>Serialize this streaming element to a `System.IO.TextWriter`.</summary>
  /// <param name="textWriter">A `System.IO.TextWriter` that the `System.Xml.Linq.XStreamingElement` will be written to.</param>
  public void Save(TextWriter textWriter);

  /// <summary>Serialize this streaming element to a `System.IO.TextWriter`, optionally disabling formatting.</summary>
  /// <param name="textWriter">The `System.IO.TextWriter` to output the XML to.</param>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` that specifies formatting behavior.</param>
  public void Save(TextWriter textWriter, SaveOptions options);

  /// <summary>Serialize this streaming element to a file.</summary>
  /// <param name="fileName">A `System.String` that contains the name of the file.</param>
  public void Save(string fileName);

  /// <summary>Serialize this streaming element to a file, optionally disabling formatting.</summary>
  /// <param name="fileName">A `System.String` that contains the name of the file.</param>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` object that specifies formatting behavior.</param>
  public void Save(string fileName, SaveOptions options);

  /// <summary>Serialize this streaming element to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">A `System.Xml.XmlWriter` that the `System.Xml.Linq.XElement` will be written to.</param>
  public void Save(XmlWriter writer);

  /// <summary>Returns the formatted (indented) XML for this streaming element.</summary>
  /// <returns>A `System.String` containing the indented XML.</returns>
  public string ToString();

  /// <summary>Returns the XML for this streaming element, optionally disabling formatting.</summary>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` that specifies formatting behavior.</param>
  /// <returns>A `System.String` containing the XML.</returns>
  public string ToString(SaveOptions options);

  /// <summary>Writes this streaming element to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` into which this method will write.</param>
  public void WriteTo(XmlWriter writer);
}
