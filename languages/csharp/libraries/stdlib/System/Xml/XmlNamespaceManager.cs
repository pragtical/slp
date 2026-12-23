using System.Xml;

/// <summary>Resolves, adds, and removes namespaces to a collection and provides scope management for these namespaces.</summary>
public class XmlNamespaceManager {

  /// <summary>Gets the namespace URI for the default namespace.</summary>
  /// <returns>The namespace URI for the default namespace, or an empty string if there is no default namespace.</returns>
  public string DefaultNamespace { get; }

  /// <summary>Gets the `System.Xml.XmlNameTable` associated with this object.</summary>
  /// <returns>The `System.Xml.XmlNameTable` used by this object.</returns>
  public XmlNameTable NameTable { get; }

  /// <summary>Initializes a new instance of the `System.Xml.XmlNamespaceManager` class with the specified `System.Xml.XmlNameTable`.</summary>
  /// <param name="nameTable">The `System.Xml.XmlNameTable` to use.</param>
  /// <exception cref="T:System.NullReferenceException">`null` is passed to the constructor.</exception>
  public XmlNamespaceManager(XmlNameTable nameTable);

  /// <summary>Adds the given namespace to the collection.</summary>
  /// <param name="prefix">The prefix to associate with the namespace being added. Use String.Empty to add a default namespace. Note If the `System.Xml.XmlNamespaceManager` will be used for resolving namespaces in an XML Path Language (XPath) expression, a prefix must be specified. If an XPath expression does not include a prefix, it is assumed that the namespace Uniform Resource Identifier (URI) is the empty namespace. For more information about XPath expressions and the `System.Xml.XmlNamespaceManager`, refer to the `System.Xml.XmlNode.SelectNodes(System.String)` and `System.Xml.XPath.XPathExpression.SetContext(System.Xml.XmlNamespaceManager)` methods.</param>
  /// <param name="uri">The namespace to add.</param>
  /// <exception cref="T:System.ArgumentException">The value for `prefix` is "xml" or "xmlns".</exception>
  /// <exception cref="T:System.ArgumentNullException">The value for `prefix` or `uri` is `null`.</exception>
  public void AddNamespace(string prefix, string uri);

  /// <summary>Returns an enumerator to use to iterate through the namespaces in the `System.Xml.XmlNamespaceManager`.</summary>
  /// <returns>An `System.Collections.IEnumerator` containing the prefixes stored by the `System.Xml.XmlNamespaceManager`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Gets a collection of namespace names keyed by prefix, which can be used to enumerate the namespaces currently in scope.</summary>
  /// <param name="scope">An enumeration value that specifies the type of namespace nodes to return.</param>
  /// <returns>A collection of namespace and prefix pairs currently in scope.</returns>
  public IDictionary<string,string> GetNamespacesInScope(XmlNamespaceScope scope);

  /// <summary>Gets a value indicating whether the supplied prefix has a namespace defined for the current pushed scope.</summary>
  /// <param name="prefix">The prefix of the namespace you want to find.</param>
  /// <returns>`true` if there is a namespace defined; otherwise, `false`.</returns>
  public bool HasNamespace(string prefix);

  /// <summary>Gets the namespace URI for the specified prefix.</summary>
  /// <param name="prefix">The prefix whose namespace URI you want to resolve. To match the default namespace, pass String.Empty.</param>
  /// <returns>The namespace URI for `prefix` or `null` if there is no mapped namespace. The returned string is atomized. For more information on atomized strings, see the `System.Xml.XmlNameTable` class.</returns>
  public string LookupNamespace(string prefix);

  /// <summary>Finds the prefix declared for the given namespace URI.</summary>
  /// <param name="uri">The namespace to resolve for the prefix.</param>
  /// <returns>The matching prefix. If there is no mapped prefix, the method returns String.Empty. If a null value is supplied, then `null` is returned.</returns>
  public string LookupPrefix(string uri);

  /// <summary>Pops a namespace scope off the stack.</summary>
  /// <returns>`true` if there are namespace scopes left on the stack; `false` if there are no more namespaces to pop.</returns>
  public bool PopScope();

  /// <summary>Pushes a namespace scope onto the stack.</summary>
  public void PushScope();

  /// <summary>Removes the given namespace for the given prefix.</summary>
  /// <param name="prefix">The prefix for the namespace.</param>
  /// <param name="uri">The namespace to remove for the given prefix. The namespace removed is from the current namespace scope. Namespaces outside the current scope are ignored.</param>
  /// <exception cref="T:System.ArgumentNullException">The value of `prefix` or `uri` is `null`.</exception>
  public void RemoveNamespace(string prefix, string uri);
}
