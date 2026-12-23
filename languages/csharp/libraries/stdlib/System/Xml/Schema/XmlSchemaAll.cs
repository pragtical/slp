using System.Xml.Schema;

/// <summary>Represents the World Wide Web Consortium (W3C) `all` element (compositor).</summary>
public class XmlSchemaAll : XmlSchemaGroupBase {

  /// <summary>Gets the collection of `XmlSchemaElement` elements contained within the `all` compositor.</summary>
  /// <returns>The collection of elements contained in `XmlSchemaAll`.</returns>
  public XmlSchemaObjectCollection Items { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaAll` class.</summary>
  public XmlSchemaAll();
}
