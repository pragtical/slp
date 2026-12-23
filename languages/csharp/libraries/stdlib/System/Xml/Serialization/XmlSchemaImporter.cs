using System.Xml.Serialization;

/// <summary>Generates internal mappings to .NET types for XML schema element declarations, including literal XSD message parts in a WSDL document.</summary>
public class XmlSchemaImporter : SchemaImporter {

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSchemaImporter` class, taking a collection of `System.Xml.Schema.XmlSchema` objects representing the XML schemas used by SOAP literal messages defined in a WSDL document.</summary>
  /// <param name="schemas">A collection of `System.Xml.Schema.XmlSchema` objects.</param>
  public XmlSchemaImporter(XmlSchemas schemas);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSchemaImporter` class, taking a collection of `System.Xml.Schema.XmlSchema` objects that represents the XML schemas used by SOAP literal messages, plus classes being generated for bindings defined in a Web Services Description Language (WSDL) document.</summary>
  /// <param name="schemas">An `System.Xml.Serialization.XmlSchemas` object.</param>
  /// <param name="typeIdentifiers">A `System.Xml.Serialization.CodeIdentifiers` object that specifies a collection of classes being generated for bindings defined in a WSDL document.</param>
  public XmlSchemaImporter(XmlSchemas schemas, CodeIdentifiers typeIdentifiers);

  /// <summary>Generates internal type mapping information for a single, (SOAP) literal element part defined in a WSDL document.</summary>
  /// <param name="typeName">An `System.Xml.XmlQualifiedName` that specifies the name of an element's type for which a .NET type is generated.</param>
  /// <param name="elementName">The name of the part element in the WSDL document.</param>
  /// <returns>An `System.Xml.Serialization.XmlMembersMapping` representing the .NET type mapping for a single element part of a WSDL message definition.</returns>
  public XmlMembersMapping ImportAnyType(XmlQualifiedName typeName, string elementName);

  /// <summary>Generates internal type mapping information for an element defined in an XML schema document.</summary>
  /// <param name="name">An `System.Xml.XmlQualifiedName` that specifies the name of an element defined in an XML schema document.</param>
  /// <param name="baseType">A base type for the .NET type that is generated to correspond to an XSD element's type.</param>
  /// <returns>An `System.Xml.Serialization.XmlTypeMapping` representing the.NET type mapping information for an XML schema element.</returns>
  public XmlTypeMapping ImportDerivedTypeMapping(XmlQualifiedName name, Type baseType);

  /// <summary>Generates internal type mapping information for an element defined in an XML schema document or as a part in a WSDL document.</summary>
  /// <param name="name">An `System.Xml.XmlQualifiedName` that specifies the name of an element defined in an XML schema document.</param>
  /// <param name="baseType">A base type for the .NET type that is generated to correspond to an XSD element's type.</param>
  /// <param name="baseTypeCanBeIndirect">`true` to indicate that the type corresponding to an XSD element can indirectly inherit from the base type; otherwise, `false`.</param>
  /// <returns>The .NET type mapping information for an XML schema element.</returns>
  public XmlTypeMapping ImportDerivedTypeMapping(XmlQualifiedName name, Type baseType, bool baseTypeCanBeIndirect);

  /// <summary>Generates internal type mapping information for the element parts of a literal-use SOAP message defined in a WSDL document.</summary>
  /// <param name="name">The name of the element for which to generate a mapping.</param>
  /// <param name="ns">The namespace of the element for which to generate a mapping.</param>
  /// <param name="members">An array of `System.Xml.Serialization.SoapSchemaMember` instances that specifies the members of the element for which to generate a mapping.</param>
  /// <returns>A `System.Xml.Serialization.XmlMembersMapping` that contains type mapping information.</returns>
  public XmlMembersMapping ImportMembersMapping(string name, string ns, SoapSchemaMember[] members);

  /// <summary>Generates internal type mapping information for a single element part of a literal-use SOAP message defined in a WSDL document.</summary>
  /// <param name="name">An `System.Xml.XmlQualifiedName` that specifies the name of the message part.</param>
  /// <returns>The .NET type mapping for a WSDL message definition containing a single element part.</returns>
  public XmlMembersMapping ImportMembersMapping(XmlQualifiedName name);

  /// <summary>Generates internal type mapping information for the element parts of a literal-use SOAP message defined in a WSDL document.</summary>
  /// <param name="names">An array of type `System.Xml.XmlQualifiedName` that specifies the names of the message parts.</param>
  /// <returns>An `System.Xml.Serialization.XmlMembersMapping` that represents the .NET type mappings for the element parts of a WSDL message definition.</returns>
  public XmlMembersMapping ImportMembersMapping(XmlQualifiedName[] names);

  /// <summary>Generates internal type mapping information for the element parts of a literal-use SOAP message defined in a WSDL document.</summary>
  /// <param name="names">An array of type `System.Xml.XmlQualifiedName` that specifies the names of the message parts.</param>
  /// <param name="baseType">A base type for all .NET types that are generated to correspond to message parts.</param>
  /// <param name="baseTypeCanBeIndirect">`true` to indicate that the types corresponding to message parts can indirectly inherit from the base type; otherwise, `false`.</param>
  /// <returns>The .NET type mappings for the element parts of a WSDL message definition.</returns>
  public XmlMembersMapping ImportMembersMapping(XmlQualifiedName[] names, Type baseType, bool baseTypeCanBeIndirect);

  /// <summary>Generates internal type mapping information for an element defined in an XML schema document.</summary>
  /// <param name="typeName">A `System.Xml.XmlQualifiedName` that specifies an XML element.</param>
  /// <returns>A `System.Xml.Serialization.XmlTypeMapping` object that describes a type mapping.</returns>
  public XmlTypeMapping ImportSchemaType(XmlQualifiedName typeName);

  /// <summary>Generates internal type mapping information for an element defined in an XML schema document.</summary>
  /// <param name="typeName">A `System.Xml.XmlQualifiedName` that specifies an XML element.</param>
  /// <param name="baseType">A `System.Type` object that specifies a base type.</param>
  /// <returns>A `System.Xml.Serialization.XmlTypeMapping` object that describes a type mapping.</returns>
  public XmlTypeMapping ImportSchemaType(XmlQualifiedName typeName, Type baseType);

  /// <summary>Generates internal type mapping information for an element defined in an XML schema document.</summary>
  /// <param name="typeName">A `System.Xml.XmlQualifiedName` that specifies an XML element.</param>
  /// <param name="baseType">A `System.Type` object that specifies a base type.</param>
  /// <param name="baseTypeCanBeIndirect">A `System.Boolean` value that specifies whether the generated type can indirectly inherit the `baseType`.</param>
  /// <returns>A `System.Xml.Serialization.XmlTypeMapping` object that describes a type mapping.</returns>
  public XmlTypeMapping ImportSchemaType(XmlQualifiedName typeName, Type baseType, bool baseTypeCanBeIndirect);

  /// <summary>Generates internal type mapping information for an element defined in an XML schema document.</summary>
  /// <param name="name">An `System.Xml.XmlQualifiedName` that specifies the name of an element defined in an XML schema document.</param>
  /// <returns>The .NET type mapping information for an XML schema element.</returns>
  public XmlTypeMapping ImportTypeMapping(XmlQualifiedName name);
}
