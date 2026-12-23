using System.Xml.XPath;

/// <summary>Provides a typed class that represents a compiled XPath expression.</summary>
public class XPathExpression {

  /// <summary>When overridden in a derived class, gets a `string` representation of the `System.Xml.XPath.XPathExpression`.</summary>
  /// <returns>A `string` representation of the `System.Xml.XPath.XPathExpression`.</returns>
  public string Expression { get; }

  /// <summary>When overridden in a derived class, gets the result type of the XPath expression.</summary>
  /// <returns>An `System.Xml.XPath.XPathResultType` value representing the result type of the XPath expression.</returns>
  public XPathResultType ReturnType { get; }

  /// <summary>When overridden in a derived class, sorts the nodes selected by the XPath expression according to the specified `System.Collections.IComparer` object.</summary>
  /// <param name="expr">An object representing the sort key. This can be the `string` value of the node or an `System.Xml.XPath.XPathExpression` object with a compiled XPath expression.</param>
  /// <param name="comparer">An `System.Collections.IComparer` object that provides the specific data type comparisons for comparing two objects for equivalence.</param>
  /// <exception cref="T:System.Xml.XPath.XPathException">The `System.Xml.XPath.XPathExpression` or sort key includes a prefix and either an `System.Xml.XmlNamespaceManager` is not provided, or the prefix cannot be found in the supplied `System.Xml.XmlNamespaceManager`.</exception>
  public void AddSort(object expr, IComparer comparer);

  /// <summary>When overridden in a derived class, sorts the nodes selected by the XPath expression according to the supplied parameters.</summary>
  /// <param name="expr">An object representing the sort key. This can be the `string` value of the node or an `System.Xml.XPath.XPathExpression` object with a compiled XPath expression.</param>
  /// <param name="order">An `System.Xml.XPath.XmlSortOrder` value indicating the sort order.</param>
  /// <param name="caseOrder">An `System.Xml.XPath.XmlCaseOrder` value indicating how to sort uppercase and lowercase letters.</param>
  /// <param name="lang">The language to use for comparison. Uses the `System.Globalization.CultureInfo` class that can be passed to the `erload:System.String.Compare` method for the language types, for example, "us-en" for U.S. English. If an empty string is specified, the system environment is used to determine the `System.Globalization.CultureInfo`.</param>
  /// <param name="dataType">An `System.Xml.XPath.XmlDataType` value indicating the sort order for the data type.</param>
  /// <exception cref="T:System.Xml.XPath.XPathException">The `System.Xml.XPath.XPathExpression` or sort key includes a prefix and either an `System.Xml.XmlNamespaceManager` is not provided, or the prefix cannot be found in the supplied `System.Xml.XmlNamespaceManager`.</exception>
  public void AddSort(object expr, XmlSortOrder order, XmlCaseOrder caseOrder, string lang, XmlDataType dataType);

  /// <summary>When overridden in a derived class, returns a clone of this `System.Xml.XPath.XPathExpression`.</summary>
  /// <returns>A new `System.Xml.XPath.XPathExpression` object.</returns>
  public XPathExpression Clone();

  /// <summary>Compiles the XPath expression specified and returns an `System.Xml.XPath.XPathExpression` object representing the XPath expression.</summary>
  /// <param name="xpath">An XPath expression.</param>
  /// <exception cref="T:System.ArgumentException">The XPath expression parameter is not a valid XPath expression.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>An `System.Xml.XPath.XPathExpression` object.</returns>
  public static XPathExpression Compile(string xpath);

  /// <summary>Compiles the specified XPath expression, with the `System.Xml.IXmlNamespaceResolver` object specified for namespace resolution, and returns an `System.Xml.XPath.XPathExpression` object that represents the XPath expression.</summary>
  /// <param name="xpath">An XPath expression.</param>
  /// <param name="nsResolver">An object that implements the `System.Xml.IXmlNamespaceResolver` interface for namespace resolution.</param>
  /// <exception cref="T:System.ArgumentException">The XPath expression parameter is not a valid XPath expression.</exception>
  /// <exception cref="T:System.Xml.XPath.XPathException">The XPath expression is not valid.</exception>
  /// <returns>An `System.Xml.XPath.XPathExpression` object.</returns>
  public static XPathExpression Compile(string xpath, IXmlNamespaceResolver nsResolver);

  /// <summary>When overridden in a derived class, specifies the `System.Xml.IXmlNamespaceResolver` object to use for namespace resolution.</summary>
  /// <param name="nsResolver">An object that implements the `System.Xml.IXmlNamespaceResolver` interface to use for namespace resolution.</param>
  /// <exception cref="T:System.Xml.XPath.XPathException">The `System.Xml.IXmlNamespaceResolver` object parameter is not derived from `System.Xml.IXmlNamespaceResolver`.</exception>
  public void SetContext(IXmlNamespaceResolver nsResolver);

  /// <summary>When overridden in a derived class, specifies the `System.Xml.XmlNamespaceManager` object to use for namespace resolution.</summary>
  /// <param name="nsManager">An `System.Xml.XmlNamespaceManager` object to use for namespace resolution.</param>
  /// <exception cref="T:System.Xml.XPath.XPathException">The `System.Xml.XmlNamespaceManager` object parameter is not derived from the `System.Xml.XmlNamespaceManager` class.</exception>
  public void SetContext(XmlNamespaceManager nsManager);
}
