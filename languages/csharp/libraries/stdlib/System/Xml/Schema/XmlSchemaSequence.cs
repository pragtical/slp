using System.Xml.Schema;

/// <summary>Represents the `sequence` element (compositor) from the XML Schema as specified by the World Wide Web Consortium (W3C). The `sequence` requires the elements in the group to appear in the specified sequence within the containing element.</summary>
public class XmlSchemaSequence : XmlSchemaGroupBase {

  /// <summary>The elements contained within the compositor. Collection of `System.Xml.Schema.XmlSchemaElement`, `System.Xml.Schema.XmlSchemaGroupRef`, `System.Xml.Schema.XmlSchemaChoice`, `System.Xml.Schema.XmlSchemaSequence`, or `System.Xml.Schema.XmlSchemaAny`.</summary>
  /// <returns>The elements contained within the compositor.</returns>
  public XmlSchemaObjectCollection Items { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaSequence` class.</summary>
  public XmlSchemaSequence();
}
