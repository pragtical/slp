using System.Xml.Linq;

/// <summary>Represents a name of an XML element or attribute.</summary>
public class XName {

  /// <summary>Gets the local (unqualified) part of the name.</summary>
  /// <returns>A `System.String` that contains the local (unqualified) part of the name.</returns>
  public string LocalName { get; }

  /// <summary>Gets the namespace part of the fully qualified name.</summary>
  /// <returns>An `System.Xml.Linq.XNamespace` that contains the namespace part of the name.</returns>
  public XNamespace Namespace { get; }

  /// <summary>Returns the URI of the `System.Xml.Linq.XNamespace` for this `System.Xml.Linq.XName`.</summary>
  /// <returns>The URI of the `System.Xml.Linq.XNamespace` for this `System.Xml.Linq.XName`.</returns>
  public string NamespaceName { get; }

  /// <summary>Determines whether the specified `System.Xml.Linq.XName` is equal to this `System.Xml.Linq.XName`.</summary>
  /// <param name="obj">The `System.Xml.Linq.XName` to compare to the current `System.Xml.Linq.XName`.</param>
  /// <returns>`true` if the specified `System.Xml.Linq.XName` is equal to the current `System.Xml.Linq.XName`; otherwise `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Gets an `System.Xml.Linq.XName` object from an expanded name.</summary>
  /// <param name="expandedName">A `System.String` that contains an expanded XML name in the format `{namespace}localname`.</param>
  /// <returns>An `System.Xml.Linq.XName` object constructed from the expanded name.</returns>
  public static XName Get(string expandedName);

  /// <summary>Gets an `System.Xml.Linq.XName` object from a local name and a namespace.</summary>
  /// <param name="localName">A local (unqualified) name.</param>
  /// <param name="namespaceName">An XML namespace.</param>
  /// <returns>An `System.Xml.Linq.XName` object created from the specified local name and namespace.</returns>
  public static XName Get(string localName, string namespaceName);

  /// <summary>Gets a hash code for this `System.Xml.Linq.XName`.</summary>
  /// <returns>An `System.Int32` that contains the hash code for the `System.Xml.Linq.XName`.</returns>
  public int GetHashCode();

  /// <summary>Returns the expanded XML name in the format `{namespace}localname`.</summary>
  /// <returns>A `System.String` that contains the expanded XML name in the format `{namespace}localname`.</returns>
  public string ToString();
}
