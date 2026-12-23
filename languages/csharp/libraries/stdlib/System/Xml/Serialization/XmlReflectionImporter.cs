using System.Xml.Serialization;

/// <summary>Generates mappings to XML schema element declarations, including literal XML Schema Definition (XSD) message parts in a Web Services Description Language (WSDL) document, for .NET types or Web service method information.</summary>
public class XmlReflectionImporter {

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlReflectionImporter` class.</summary>
  public XmlReflectionImporter();

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlReflectionImporter` class using the specified default XML namespace.</summary>
  /// <param name="defaultNamespace">The default XML namespace to use for imported type mappings.</param>
  public XmlReflectionImporter(string defaultNamespace);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlReflectionImporter` class using the specified XML serialization overrides.</summary>
  /// <param name="attributeOverrides">An object that overrides how the `System.Xml.Serialization.XmlSerializer` class serializes mapped types.</param>
  public XmlReflectionImporter(XmlAttributeOverrides attributeOverrides);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlReflectionImporter` class using the specified XML serialization overrides and default XML namespace.</summary>
  /// <param name="attributeOverrides">An object that overrides how the `System.Xml.Serialization.XmlSerializer` class serializes mapped types.</param>
  /// <param name="defaultNamespace">The default XML namespace to use for imported type mappings.</param>
  public XmlReflectionImporter(XmlAttributeOverrides attributeOverrides, string defaultNamespace);

  /// <summary>Generates internal type mappings for information from a Web service method.</summary>
  /// <param name="elementName">An XML element name produced from the Web service method.</param>
  /// <param name="ns">An XML element namespace produced from the Web service method.</param>
  /// <param name="members">An array of `System.Xml.Serialization.XmlReflectionMember` objects that contain .NET Framework code entities that belong to a Web service method.</param>
  /// <param name="hasWrapperElement">`true` if elements that correspond to Web Services Description Language (WSDL) message parts should be enclosed in an extra wrapper element in a SOAP message; otherwise, `false`.</param>
  /// <returns>An `System.Xml.Serialization.XmlMembersMapping` with mappings to the element parts of a WSDL message definition.</returns>
  public XmlMembersMapping ImportMembersMapping(string elementName, string ns, XmlReflectionMember[] members, bool hasWrapperElement);

  /// <summary>Returns internal type mappings using information from a Web service method, and allows you to specify an XML element name, XML namespace, and other options.</summary>
  /// <param name="elementName">An XML element name produced from the Web service method.</param>
  /// <param name="ns">An XML element namespace produced from the Web service method.</param>
  /// <param name="members">An array of `System.Xml.Serialization.XmlReflectionMember` objects that contain .NET Framework code entities that belong to a Web service method.</param>
  /// <param name="hasWrapperElement">`true` if elements that correspond to Web Services Description Language (WSDL) message parts should be enclosed in an extra wrapper element in a SOAP message; otherwise, `false`.</param>
  /// <param name="rpc">`true` if the method is a remote procedure call; otherwise, `false`.</param>
  /// <returns>An `System.Xml.Serialization.XmlMembersMapping` that contains the mappings.</returns>
  public XmlMembersMapping ImportMembersMapping(string elementName, string ns, XmlReflectionMember[] members, bool hasWrapperElement, bool rpc);

  /// <summary>Returns internal type mappings using information from a Web service method, and allows you to specify an XML element name, XML namespace, and other options.</summary>
  /// <param name="elementName">An XML element name produced from the Web service method.</param>
  /// <param name="ns">An XML element namespace produced from the Web service method.</param>
  /// <param name="members">An array of `System.Xml.Serialization.XmlReflectionMember` objects that contain .NET Framework code entities that belong to a Web service method.</param>
  /// <param name="hasWrapperElement">`true` if elements that correspond to Web Services Description Language (WSDL) message parts should be enclosed in an extra wrapper element in a SOAP message; otherwise, `false`.</param>
  /// <param name="rpc">`true` if the method is a remote procedure call; otherwise, `false`.</param>
  /// <param name="openModel">`true` to specify that the generated schema type will be marked with the `&lt;xs:anyAttribute&gt;` element; otherwise, `false`.</param>
  /// <returns>An `System.Xml.Serialization.XmlMembersMapping` that contains the mappings.</returns>
  public XmlMembersMapping ImportMembersMapping(string elementName, string ns, XmlReflectionMember[] members, bool hasWrapperElement, bool rpc, bool openModel);

  /// <summary>Generates internal type mappings for information from a Web service method.</summary>
  /// <param name="elementName">An XML element name produced from the Web service method.</param>
  /// <param name="ns">An XML element namespace produced from the Web service method.</param>
  /// <param name="members">An array of `System.Xml.Serialization.XmlReflectionMember` objects that contain .NET Framework code entities that belong to a Web service method.</param>
  /// <param name="hasWrapperElement">`true` if elements that correspond to Web Services Description Language (WSDL) message parts should be enclosed in an extra wrapper element in a SOAP message; otherwise, `false`.</param>
  /// <param name="rpc">`true` if the method is a remote procedure call; otherwise, `false`.</param>
  /// <param name="openModel">`true` to specify that the generated schema type will be marked with the `&lt;xs:anyAttribute&gt;` element; otherwise, `false`.</param>
  /// <param name="access">One of the `System.Xml.Serialization.XmlMappingAccess` values. The default is `None`.</param>
  /// <returns>An `System.Xml.Serialization.XmlMembersMapping` that contains the mappings.</returns>
  public XmlMembersMapping ImportMembersMapping(string elementName, string ns, XmlReflectionMember[] members, bool hasWrapperElement, bool rpc, bool openModel, XmlMappingAccess access);

  /// <summary>Generates a mapping to an XML Schema element for a specified .NET type.</summary>
  /// <param name="type">The .NET type for which to generate a type mapping.</param>
  /// <returns>Internal .NET mapping of a type to an XML Schema element.</returns>
  public XmlTypeMapping ImportTypeMapping(Type type);

  /// <summary>Generates a mapping to an XML Schema element for a .NET type, using the specified type and namespace.</summary>
  /// <param name="type">The .NET type for which to generate a type mapping.</param>
  /// <param name="defaultNamespace">The default XML namespace to use.</param>
  /// <returns>Internal .NET mapping of a type to an XML Schema element.</returns>
  public XmlTypeMapping ImportTypeMapping(Type type, string defaultNamespace);

  /// <summary>Generates a mapping to an XML Schema element for a .NET type, using the specified type and attribute.</summary>
  /// <param name="type">The .NET type for which to generate a type mapping.</param>
  /// <param name="root">An `System.Xml.Serialization.XmlRootAttribute` attribute that is applied to the type.</param>
  /// <returns>An `System.Xml.Serialization.XmlTypeMapping` that represents a mapping of a .NET type to an XML Schema element.</returns>
  public XmlTypeMapping ImportTypeMapping(Type type, XmlRootAttribute root);

  /// <summary>Generates a mapping to an XML Schema element for a .NET type, using the specified type, attribute, and namespace.</summary>
  /// <param name="type">The .NET type for which to generate a type mapping.</param>
  /// <param name="root">An `System.Xml.Serialization.XmlRootAttribute` attribute that is applied to the type.</param>
  /// <param name="defaultNamespace">The default XML namespace to use.</param>
  /// <returns>An `System.Xml.Serialization.XmlTypeMapping` that contains the internal .NET mapping of a type to an XML Schema element.</returns>
  public XmlTypeMapping ImportTypeMapping(Type type, XmlRootAttribute root, string defaultNamespace);

  /// <summary>Includes mappings for a type for later use when import methods are invoked.</summary>
  /// <param name="type">The .NET type for which to save type mapping information.</param>
  public void IncludeType(Type type);

  /// <summary>Includes mappings for derived types for later use when import methods are invoked.</summary>
  /// <param name="provider">An instance of the `System.Reflection.ICustomAttributeProvider` class that contains custom attributes derived from the `System.Xml.Serialization.XmlIncludeAttribute` attribute.</param>
  public void IncludeTypes(ICustomAttributeProvider provider);
}
