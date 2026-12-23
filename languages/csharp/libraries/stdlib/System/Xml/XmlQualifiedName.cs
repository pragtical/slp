using System.Xml;

/// <summary>Represents an XML qualified name.</summary>
public class XmlQualifiedName {

  /// <summary>Provides an empty `System.Xml.XmlQualifiedName`.</summary>
  public static XmlQualifiedName Empty;

  /// <summary>Gets a value indicating whether the `System.Xml.XmlQualifiedName` is empty.</summary>
  /// <returns>`true` if name and namespace are empty strings; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Gets a string representation of the qualified name of the `System.Xml.XmlQualifiedName`.</summary>
  /// <returns>A string representation of the qualified name or String.Empty if a name is not defined for the object.</returns>
  public string Name { get; }

  /// <summary>Gets a string representation of the namespace of the `System.Xml.XmlQualifiedName`.</summary>
  /// <returns>A string representation of the namespace or String.Empty if a namespace is not defined for the object.</returns>
  public string Namespace { get; }

  /// <summary>Initializes a new instance of the `System.Xml.XmlQualifiedName` class.</summary>
  public XmlQualifiedName();

  /// <summary>Initializes a new instance of the `System.Xml.XmlQualifiedName` class with the specified name.</summary>
  /// <param name="name">The local name to use as the name of the `System.Xml.XmlQualifiedName` object.</param>
  public XmlQualifiedName(string name);

  /// <summary>Initializes a new instance of the `System.Xml.XmlQualifiedName` class with the specified name and namespace.</summary>
  /// <param name="name">The local name to use as the name of the `System.Xml.XmlQualifiedName` object.</param>
  /// <param name="ns">The namespace for the `System.Xml.XmlQualifiedName` object.</param>
  public XmlQualifiedName(string name, string ns);

  /// <summary>Determines whether the specified `System.Xml.XmlQualifiedName` object is equal to the current `System.Xml.XmlQualifiedName` object.</summary>
  /// <param name="other">The `System.Xml.XmlQualifiedName` to compare.</param>
  /// <returns>`true` if the two are the same instance object; otherwise, `false`.</returns>
  public bool Equals(object other);

  /// <summary>Returns the hash code for the `System.Xml.XmlQualifiedName`.</summary>
  /// <returns>A hash code for this object.</returns>
  public int GetHashCode();

  /// <summary>Returns the string value of the `System.Xml.XmlQualifiedName`.</summary>
  /// <returns>The string value of the `System.Xml.XmlQualifiedName` in the format of `namespace:localname`. If the object does not have a namespace defined, this method returns just the local name.</returns>
  public string ToString();

  /// <summary>Returns the string value of the `System.Xml.XmlQualifiedName`.</summary>
  /// <param name="name">The name of the object.</param>
  /// <param name="ns">The namespace of the object.</param>
  /// <returns>The string value of the `System.Xml.XmlQualifiedName` in the format of `namespace:localname`. If the object does not have a namespace defined, this method returns just the local name.</returns>
  public static string ToString(string name, string ns);
}
