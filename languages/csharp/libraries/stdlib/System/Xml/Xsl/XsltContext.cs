using System.Xml.Xsl;

/// <summary>Encapsulates the current execution context of the Extensible Stylesheet Language for Transformations (XSLT) processor allowing XML Path Language (XPath) to resolve functions, parameters, and namespaces within XPath expressions.</summary>
public class XsltContext : XmlNamespaceManager {

  /// <summary>When overridden in a derived class, gets a value indicating whether to include white space nodes in the output.</summary>
  /// <returns>`true` to check white space nodes in the source document for inclusion in the output; `false` to not evaluate white space nodes. The default is `true`.</returns>
  public bool Whitespace { get; }

  /// <summary>When overridden in a derived class, compares the base Uniform Resource Identifiers (URIs) of two documents based upon the order the documents were loaded by the XSLT processor (that is, the `System.Xml.Xsl.XslTransform` class).</summary>
  /// <param name="baseUri">The base URI of the first document to compare.</param>
  /// <param name="nextbaseUri">The base URI of the second document to compare.</param>
  /// <returns>An integer value describing the relative order of the two base URIs: -1 if `baseUri` occurs before `nextbaseUri`; 0 if the two base URIs are identical; and 1 if `baseUri` occurs after `nextbaseUri`.</returns>
  public int CompareDocument(string baseUri, string nextbaseUri);

  /// <summary>When overridden in a derived class, evaluates whether to preserve white space nodes or strip them for the given context.</summary>
  /// <param name="node">The white space node that is to be preserved or stripped in the current context.</param>
  /// <returns>`true` if the white space is to be preserved; `false` if the white space is to be stripped.</returns>
  public bool PreserveWhitespace(XPathNavigator node);

  /// <summary>When overridden in a derived class, resolves a function reference and returns an `System.Xml.Xsl.IXsltContextFunction` representing the function. The `System.Xml.Xsl.IXsltContextFunction` is used at execution time to get the return value of the function.</summary>
  /// <param name="prefix">The prefix of the function as it appears in the XPath expression.</param>
  /// <param name="name">The name of the function.</param>
  /// <param name="ArgTypes">An array of argument types for the function being resolved. This allows you to select between methods with the same name (for example, overloaded methods).</param>
  /// <returns>An `System.Xml.Xsl.IXsltContextFunction` representing the function.</returns>
  public IXsltContextFunction ResolveFunction(string prefix, string name, XPathResultType[] ArgTypes);

  /// <summary>When overridden in a derived class, resolves a variable reference and returns an `System.Xml.Xsl.IXsltContextVariable` representing the variable.</summary>
  /// <param name="prefix">The prefix of the variable as it appears in the XPath expression.</param>
  /// <param name="name">The name of the variable.</param>
  /// <returns>An `System.Xml.Xsl.IXsltContextVariable` representing the variable at runtime.</returns>
  public IXsltContextVariable ResolveVariable(string prefix, string name);
}
