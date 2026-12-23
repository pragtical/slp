using System.Xml.Serialization;

/// <summary>Supports mappings between .NET types and XML Schema data types.</summary>
public class XmlMapping {

  /// <summary>Gets the name of the mapped element.</summary>
  /// <returns>The name of the mapped element.</returns>
  public string ElementName { get; }

  /// <summary>Gets the namespace of the mapped element.</summary>
  /// <returns>The namespace of the mapped element.</returns>
  public string Namespace { get; }

  /// <summary>Gets the name of the XSD element of the mapping.</summary>
  /// <returns>The XSD element name.</returns>
  public string XsdElementName { get; }

  /// <summary>Sets the key used to look up the mapping.</summary>
  /// <param name="key">The lookup key.</param>
  public void SetKey(string key);
}
