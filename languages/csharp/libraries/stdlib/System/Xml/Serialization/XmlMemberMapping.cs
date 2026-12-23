using System.Xml.Serialization;

/// <summary>Maps a code entity in a .NET Web service method to an element in a Web Services Description Language (WSDL) message.</summary>
public class XmlMemberMapping {

  /// <summary>Gets or sets a value that indicates whether the .NET type maps to an XML element or attribute of any type.</summary>
  /// <returns>`true`, if the type maps to an XML any element or attribute; otherwise, `false`.</returns>
  public bool Any { get; }

  /// <summary>Gets a value that indicates whether the accompanying field in the .NET type has a value specified.</summary>
  /// <returns>`true`, if the accompanying field has a value specified; otherwise, `false`.</returns>
  public bool CheckSpecified { get; }

  /// <summary>Gets the unqualified name of the XML element declaration that applies to this mapping.</summary>
  /// <returns>The unqualified name of the XML element declaration that applies to this mapping.</returns>
  public string ElementName { get; }

  /// <summary>Gets the name of the Web service method member that is represented by this mapping.</summary>
  /// <returns>The name of the Web service method member represented by this mapping.</returns>
  public string MemberName { get; }

  /// <summary>Gets the XML namespace that applies to this mapping.</summary>
  /// <returns>The XML namespace that applies to this mapping.</returns>
  public string Namespace { get; }

  /// <summary>Gets the fully qualified type name of the .NET type for this mapping.</summary>
  /// <returns>The fully qualified type name of the .NET type for this mapping.</returns>
  public string TypeFullName { get; }

  /// <summary>Gets the type name of the .NET type for this mapping.</summary>
  /// <returns>The type name of the .NET type for this mapping.</returns>
  public string TypeName { get; }

  /// <summary>Gets the namespace of the .NET type for this mapping.</summary>
  /// <returns>The namespace of the .NET type for this mapping.</returns>
  public string TypeNamespace { get; }

  /// <summary>Gets the XML element name as it appears in the service description document.</summary>
  /// <returns>The XML element name.</returns>
  public string XsdElementName { get; }
}
