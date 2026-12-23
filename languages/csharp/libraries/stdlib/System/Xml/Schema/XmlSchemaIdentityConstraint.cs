using System.Xml.Schema;

/// <summary>Class for the identity constraints: `key`, `keyref`, and `unique` elements.</summary>
public class XmlSchemaIdentityConstraint : XmlSchemaAnnotated {

  /// <summary>Gets the collection of fields that apply as children for the XML Path Language (XPath) expression selector.</summary>
  /// <returns>The collection of fields.</returns>
  public XmlSchemaObjectCollection Fields { get; }

  /// <summary>Gets or sets the name of the identity constraint.</summary>
  /// <returns>The name of the identity constraint.</returns>
  public string Name { get; set; }

  /// <summary>Gets the qualified name of the identity constraint, which holds the post-compilation value of the `QualifiedName` property.</summary>
  /// <returns>The post-compilation value of the `QualifiedName` property.</returns>
  public XmlQualifiedName QualifiedName { get; }

  /// <summary>Gets or sets the XPath expression `selector` element.</summary>
  /// <returns>The XPath expression `selector` element.</returns>
  public XmlSchemaXPath Selector { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Schema.XmlSchemaIdentityConstraint` class.</summary>
  public XmlSchemaIdentityConstraint();
}
