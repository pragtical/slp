using System.Xml.Serialization;

/// <summary>Contains the XML namespaces and prefixes that the `System.Xml.Serialization.XmlSerializer` uses to generate qualified names in an XML-document instance.</summary>
public class XmlSerializerNamespaces {

  /// <summary>Gets the number of prefix and namespace pairs in the collection.</summary>
  /// <returns>The number of prefix and namespace pairs in the collection.</returns>
  public int Count { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializerNamespaces` class.</summary>
  public XmlSerializerNamespaces();

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializerNamespaces` class, using the specified instance of `XmlSerializerNamespaces` containing the collection of prefix and namespace pairs.</summary>
  /// <param name="namespaces">An instance of the `System.Xml.Serialization.XmlSerializerNamespaces` containing the namespace and prefix pairs.</param>
  public XmlSerializerNamespaces(XmlSerializerNamespaces namespaces);

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlSerializerNamespaces` class.</summary>
  /// <param name="namespaces">An array of `System.Xml.XmlQualifiedName` objects.</param>
  public XmlSerializerNamespaces(XmlQualifiedName[] namespaces);

  /// <summary>Adds a prefix and namespace pair to an `System.Xml.Serialization.XmlSerializerNamespaces` object.</summary>
  /// <param name="prefix">The prefix associated with an XML namespace.</param>
  /// <param name="ns">An XML namespace.</param>
  public void Add(string prefix, string ns);

  /// <summary>Gets the array of prefix and namespace pairs in an `System.Xml.Serialization.XmlSerializerNamespaces` object.</summary>
  /// <returns>An array of `System.Xml.XmlQualifiedName` objects that are used as qualified names in an XML document.</returns>
  public XmlQualifiedName[] ToArray();
}
