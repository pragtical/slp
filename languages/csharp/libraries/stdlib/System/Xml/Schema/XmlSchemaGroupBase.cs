using System.Xml.Schema;

/// <summary>An abstract class for `System.Xml.Schema.XmlSchemaAll`, `System.Xml.Schema.XmlSchemaChoice`, or `System.Xml.Schema.XmlSchemaSequence`.</summary>
public class XmlSchemaGroupBase : XmlSchemaParticle {

  /// <summary>This collection is used to add new elements to the compositor.</summary>
  /// <returns>An `XmlSchemaObjectCollection`.</returns>
  public XmlSchemaObjectCollection Items { get; }
}
