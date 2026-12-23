using System.Xml.Serialization;

/// <summary>Provides mappings between .NET Web service methods and Web Services Description Language (WSDL) messages that are defined for SOAP Web services.</summary>
public class XmlMembersMapping : XmlMapping {

  /// <summary>Gets the number of .NET code entities that belong to a Web service method to which a SOAP message is being mapped.</summary>
  /// <returns>The number of mappings in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets an item that contains internal type mapping information for a .NET code entity that belongs to a Web service method being mapped to a SOAP message.</summary>
  /// <param name="index">The index of the mapping to return.</param>
  /// <returns>The requested `System.Xml.Serialization.XmlMemberMapping`.</returns>
  public XmlMemberMapping Item { get; }

  /// <summary>Gets the name of the .NET type being mapped to the data type of an XML Schema element that represents a SOAP message.</summary>
  /// <returns>The name of the .NET type.</returns>
  public string TypeName { get; }

  /// <summary>Gets the namespace of the .NET type being mapped to the data type of an XML Schema element that represents a SOAP message.</summary>
  /// <returns>The .NET namespace of the mapping.</returns>
  public string TypeNamespace { get; }
}
