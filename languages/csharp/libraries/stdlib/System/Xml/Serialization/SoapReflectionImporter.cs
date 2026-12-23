using System.Xml.Serialization;

/// <summary>Generates mappings to SOAP-encoded messages from .NET types or Web service method information.</summary>
public class SoapReflectionImporter {

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapReflectionImporter` class.</summary>
  public SoapReflectionImporter();

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapReflectionImporter` class, specifying a default XML namespace for imported type mappings.</summary>
  /// <param name="defaultNamespace">The default XML namespace to use for imported type mappings.</param>
  public SoapReflectionImporter(string defaultNamespace);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapReflectionImporter` class, specifying overrides for XML serialization.</summary>
  /// <param name="attributeOverrides">A `System.Xml.Serialization.SoapAttributeOverrides` object that overrides how the `System.Xml.Serialization.XmlSerializer` class serializes mapped types using SOAP encoding.</param>
  public SoapReflectionImporter(SoapAttributeOverrides attributeOverrides);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.SoapReflectionImporter` class, specifying XML serialization overrides and a default XML namespace.</summary>
  /// <param name="attributeOverrides">A `System.Xml.Serialization.SoapAttributeOverrides` object that overrides how the `System.Xml.Serialization.XmlSerializer` class serializes mapped types using SOAP encoding.</param>
  /// <param name="defaultNamespace">The default XML namespace to use for imported type mappings.</param>
  public SoapReflectionImporter(SoapAttributeOverrides attributeOverrides, string defaultNamespace);

  /// <summary>Generates internal type mappings for information that is gathered from a Web service method.</summary>
  /// <param name="elementName">An XML element name produced from the Web service method.</param>
  /// <param name="ns">An XML element namespace produced from the Web service method.</param>
  /// <param name="members">An array of .NET code entities that belong to a Web service method.</param>
  /// <returns>Internal .NET type mappings to the element parts of a WSDL message definition.</returns>
  public XmlMembersMapping ImportMembersMapping(string elementName, string ns, XmlReflectionMember[] members);

  /// <summary>Generates internal type mappings for information that is gathered from a Web service method.</summary>
  /// <param name="elementName">An XML element name produced from the Web service method.</param>
  /// <param name="ns">An XML element namespace produced from the Web service method.</param>
  /// <param name="members">An array of .NET code entities that belong to a Web service method.</param>
  /// <param name="hasWrapperElement">`true` to indicate that elements that correspond to WSDL message parts should be enclosed in an extra wrapper element in a SOAP message; otherwise, `false`.</param>
  /// <param name="writeAccessors">`true` to indicate an RPC-style Web service binding; `false` to indicate a document-style Web service binding or a SOAP header.</param>
  /// <returns>Internal .NET type mappings to the element parts of a WSDL message definition.</returns>
  public XmlMembersMapping ImportMembersMapping(string elementName, string ns, XmlReflectionMember[] members, bool hasWrapperElement, bool writeAccessors);

  /// <summary>Generates internal type mappings for information that is gathered from a Web service method.</summary>
  /// <param name="elementName">An XML element name produced from the Web service method.</param>
  /// <param name="ns">An XML element namespace produced from the Web service method.</param>
  /// <param name="members">An array of .NET code entities that belong to a Web service method.</param>
  /// <param name="hasWrapperElement">`true` to indicate that elements that correspond to WSDL message parts should be enclosed in an extra wrapper element in a SOAP message; otherwise, `false`.</param>
  /// <param name="writeAccessors">`true` to indicate an RPC-style Web service binding; `false` to indicate a document-style Web service binding or a SOAP header.</param>
  /// <param name="validate">`true` to indicate that a generated deserializer should check for the expected qualified name of the wrapper element; otherwise, `false`. This parameter's value is relevant only if the `hasWrapperElement` parameter's value is `true`.</param>
  /// <returns>Internal .NET type mappings to the element parts of a WSDL message definition.</returns>
  public XmlMembersMapping ImportMembersMapping(string elementName, string ns, XmlReflectionMember[] members, bool hasWrapperElement, bool writeAccessors, bool validate);

  /// <summary>Generates internal type mappings for information that is gathered from a Web service method.</summary>
  /// <param name="elementName">An XML element name produced from the Web service method.</param>
  /// <param name="ns">An XML element namespace produced from the Web service method.</param>
  /// <param name="members">An array of .NET code entities that belong to a Web service method.</param>
  /// <param name="hasWrapperElement">`true` to indicate that elements that correspond to WSDL message parts should be enclosed in an extra wrapper element in a SOAP message; otherwise, `false`.</param>
  /// <param name="writeAccessors">`true` to indicate an RPC-style Web service binding; `false` to indicate a document-style Web service binding or a SOAP header.</param>
  /// <param name="validate">`true` to indicate that a generated deserializer should check for the expected qualified name of the wrapper element; otherwise, `false`. This parameter's value is relevant only if the `hasWrapperElement` parameter's value is `true`.</param>
  /// <param name="access">One of the `System.Xml.Serialization.XmlMappingAccess` values.</param>
  /// <returns>Internal .NET type mappings to the element parts of a WSDL message definition.</returns>
  public XmlMembersMapping ImportMembersMapping(string elementName, string ns, XmlReflectionMember[] members, bool hasWrapperElement, bool writeAccessors, bool validate, XmlMappingAccess access);

  /// <summary>Generates a mapping to an XML Schema element for a .NET type.</summary>
  /// <param name="type">The .NET type for which to generate a type mapping.</param>
  /// <returns>Internal .NET mapping of a type to an XML Schema element.</returns>
  public XmlTypeMapping ImportTypeMapping(Type type);

  /// <summary>Generates a mapping to an XML Schema element for a .NET type.</summary>
  /// <param name="type">The .NET type for which to generate a type mapping.</param>
  /// <param name="defaultNamespace">The default XML namespace to use.</param>
  /// <returns>Internal .NET mapping of a type to an XML Schema element.</returns>
  public XmlTypeMapping ImportTypeMapping(Type type, string defaultNamespace);

  /// <summary>Places mappings for a type in the `System.Xml.Serialization.SoapReflectionImporter` instance's context for later use when import methods are invoked.</summary>
  /// <param name="type">The .NET type for which to save type mapping information.</param>
  public void IncludeType(Type type);

  /// <summary>Places mappings for derived types in the `System.Xml.Serialization.SoapReflectionImporter` instance's context for later use when import methods are invoked.</summary>
  /// <param name="provider">An `System.Reflection.ICustomAttributeProvider` reflection object that contains custom attributes that are derived from the `System.Xml.Serialization.SoapIncludeAttribute` attribute.</param>
  public void IncludeTypes(ICustomAttributeProvider provider);
}
