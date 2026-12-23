using System.Xml.Serialization;

/// <summary>Populates `System.Xml.Schema.XmlSchema` objects with XML schema element declarations that are found in type mapping objects.</summary>
public class XmlSchemaExporter {

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSchemaExporter` class.</summary>
  /// <param name="schemas">A collection of `System.Xml.Schema.XmlSchema` objects to which element declarations obtained from type mappings are added.</param>
  public XmlSchemaExporter(XmlSchemas schemas);

  /// <summary>Exports an `&lt;any&gt;` element to the `System.Xml.Schema.XmlSchema` object that is identified by the specified namespace.</summary>
  /// <param name="ns">The namespace of the XML schema document to which to add an `&lt;any&gt;` element.</param>
  /// <returns>An arbitrary name assigned to the `&lt;any&gt;` element declaration.</returns>
  public string ExportAnyType(string ns);

  /// <summary>Adds an element declaration for an object or type to a SOAP message or to an `System.Xml.Schema.XmlSchema` object.</summary>
  /// <param name="members">An `System.Xml.Serialization.XmlMembersMapping` that contains mappings to export.</param>
  /// <returns>The string "any" with an appended integer.</returns>
  public string ExportAnyType(XmlMembersMapping members);

  /// <summary>Adds an element declaration to the applicable `System.Xml.Schema.XmlSchema` for each of the element parts of a literal SOAP message definition.</summary>
  /// <param name="xmlMembersMapping">The internal .NET type mappings for the element parts of a Web Services Description Language (WSDL) message definition.</param>
  public void ExportMembersMapping(XmlMembersMapping xmlMembersMapping);

  /// <summary>Adds an element declaration to the applicable `System.Xml.Schema.XmlSchema` for each of the element parts of a literal SOAP message definition, and specifies whether enclosing elements are included.</summary>
  /// <param name="xmlMembersMapping">The internal mapping between a .NET type and an XML schema element.</param>
  /// <param name="exportEnclosingType">`true` if the schema elements that enclose the schema are to be included; otherwise, `false`.</param>
  public void ExportMembersMapping(XmlMembersMapping xmlMembersMapping, bool exportEnclosingType);

  /// <summary>Adds an element declaration to the applicable `System.Xml.Schema.XmlSchema` object for a single element part of a literal SOAP message definition.</summary>
  /// <param name="xmlMembersMapping">Internal .NET type mappings for the element parts of a Web Services Description Language (WSDL) message definition.</param>
  /// <returns>An `System.Xml.XmlQualifiedName` that represents the qualified XML name of the exported element declaration.</returns>
  public XmlQualifiedName ExportTypeMapping(XmlMembersMapping xmlMembersMapping);

  /// <summary>Adds an element declaration for a .NET type to the applicable `System.Xml.Schema.XmlSchema` object.</summary>
  /// <param name="xmlTypeMapping">The internal mapping between a .NET type and an XML schema element.</param>
  public void ExportTypeMapping(XmlTypeMapping xmlTypeMapping);
}
