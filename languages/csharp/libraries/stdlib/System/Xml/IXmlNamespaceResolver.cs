using System.Xml;

/// <summary>Provides read-only access to a set of prefix and namespace mappings.</summary>
public interface IXmlNamespaceResolver {

  /// <summary>Gets a collection of defined prefix-namespace mappings that are currently in scope.</summary>
  /// <param name="scope">An `System.Xml.XmlNamespaceScope` value that specifies the type of namespace nodes to return.</param>
  /// <returns>An `System.Collections.IDictionary` that contains the current in-scope namespaces.</returns>
  public IDictionary<string,string> GetNamespacesInScope(XmlNamespaceScope scope);

  /// <summary>Gets the namespace URI mapped to the specified prefix.</summary>
  /// <param name="prefix">The prefix whose namespace URI you wish to find.</param>
  /// <returns>The namespace URI that is mapped to the prefix; `null` if the prefix is not mapped to a namespace URI.</returns>
  public string LookupNamespace(string prefix);

  /// <summary>Gets the prefix that is mapped to the specified namespace URI.</summary>
  /// <param name="namespaceName">The namespace URI whose prefix you wish to find.</param>
  /// <returns>The prefix that is mapped to the namespace URI; `null` if the namespace URI is not mapped to a prefix.</returns>
  public string LookupPrefix(string namespaceName);
}
