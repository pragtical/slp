using System.Xml.Schema;

/// <summary>This class represents the `keyref` element from XMLSchema as specified by the World Wide Web Consortium (W3C).</summary>
public class XmlSchemaKeyref : XmlSchemaIdentityConstraint {

  /// <summary>Gets or sets the name of the key that this constraint refers to in another simple or complex type.</summary>
  /// <returns>The QName of the key that this constraint refers to.</returns>
  public XmlQualifiedName Refer { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaKeyref` class.</summary>
  public XmlSchemaKeyref();
}
