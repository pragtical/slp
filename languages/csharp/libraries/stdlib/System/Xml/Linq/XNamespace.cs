using System.Xml.Linq;

/// <summary>Represents an XML namespace. This class cannot be inherited.</summary>
public class XNamespace {

  /// <summary>Gets the Uniform Resource Identifier (URI) of this namespace.</summary>
  /// <returns>A `System.String` that contains the URI of the namespace.</returns>
  public string NamespaceName { get; }

  /// <summary>Gets the `System.Xml.Linq.XNamespace` object that corresponds to no namespace.</summary>
  /// <returns>The `System.Xml.Linq.XNamespace` that corresponds to no namespace.</returns>
  public static XNamespace None { get; }

  /// <summary>Gets the `System.Xml.Linq.XNamespace` object that corresponds to the XML URI (`http://www.w3.org/XML/1998/namespace`).</summary>
  /// <returns>The `System.Xml.Linq.XNamespace` that corresponds to the XML URI (`http://www.w3.org/XML/1998/namespace`).</returns>
  public static XNamespace Xml { get; }

  /// <summary>Gets the `System.Xml.Linq.XNamespace` object that corresponds to the xmlns URI (`http://www.w3.org/2000/xmlns/`).</summary>
  /// <returns>The `System.Xml.Linq.XNamespace` that corresponds to the xmlns URI (`http://www.w3.org/2000/xmlns/`).</returns>
  public static XNamespace Xmlns { get; }

  /// <summary>Determines whether the specified `System.Xml.Linq.XNamespace` is equal to the current `System.Xml.Linq.XNamespace`.</summary>
  /// <param name="obj">The `System.Xml.Linq.XNamespace` to compare to the current `System.Xml.Linq.XNamespace`.</param>
  /// <returns>A `System.Boolean` that indicates whether the specified `System.Xml.Linq.XNamespace` is equal to the current `System.Xml.Linq.XNamespace`.</returns>
  public bool Equals(object obj);

  /// <summary>Gets an `System.Xml.Linq.XNamespace` for the specified Uniform Resource Identifier (URI).</summary>
  /// <param name="namespaceName">A `System.String` that contains a namespace URI.</param>
  /// <returns>An `System.Xml.Linq.XNamespace` created from the specified URI.</returns>
  public static XNamespace Get(string namespaceName);

  /// <summary>Gets a hash code for this `System.Xml.Linq.XNamespace`.</summary>
  /// <returns>An `System.Int32` that contains the hash code for the `System.Xml.Linq.XNamespace`.</returns>
  public int GetHashCode();

  /// <summary>Returns an `System.Xml.Linq.XName` object created from this `System.Xml.Linq.XNamespace` and the specified local name.</summary>
  /// <param name="localName">A `System.String` that contains a local name.</param>
  /// <returns>An `System.Xml.Linq.XName` created from this `System.Xml.Linq.XNamespace` and the specified local name.</returns>
  public XName GetName(string localName);

  /// <summary>Returns the URI of this `System.Xml.Linq.XNamespace`.</summary>
  /// <returns>The URI of this `System.Xml.Linq.XNamespace`.</returns>
  public string ToString();
}
