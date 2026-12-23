using System.Xml.Serialization;

/// <summary>Contains a mapping of one type to another.</summary>
public class XmlTypeMapping : XmlMapping {

  /// <summary>The fully qualified type name that includes the namespace (or namespaces) and type.</summary>
  /// <returns>The fully qualified type name.</returns>
  public string TypeFullName { get; }

  /// <summary>Gets the type name of the mapped object.</summary>
  /// <returns>The type name of the mapped object.</returns>
  public string TypeName { get; }

  /// <summary>Gets the XML element name of the mapped object.</summary>
  /// <returns>The XML element name of the mapped object. The default is the class name of the object.</returns>
  public string XsdTypeName { get; }

  /// <summary>Gets the XML namespace of the mapped object.</summary>
  /// <returns>The XML namespace of the mapped object. The default is an empty string ("").</returns>
  public string XsdTypeNamespace { get; }
}
