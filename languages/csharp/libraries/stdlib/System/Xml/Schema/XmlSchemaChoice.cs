using System.Xml.Schema;

/// <summary>Represents the `choice` element (compositor) from the XML Schema as specified by the World Wide Web Consortium (W3C). The `choice` allows only one of its children to appear in an instance.</summary>
public class XmlSchemaChoice : XmlSchemaGroupBase {

  /// <summary>Gets the collection of the elements contained with the compositor (`choice`): `XmlSchemaElement`, `XmlSchemaGroupRef`, `XmlSchemaChoice`, `XmlSchemaSequence`, or `XmlSchemaAny`.</summary>
  /// <returns>The collection of elements contained within `XmlSchemaChoice`.</returns>
  public XmlSchemaObjectCollection Items { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaChoice` class.</summary>
  public XmlSchemaChoice();
}
