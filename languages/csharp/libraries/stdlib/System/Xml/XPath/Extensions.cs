using System.Xml.XPath;

/// <summary>This class contains the LINQ to XML extension methods that enable you to evaluate XPath expressions.</summary>
public class Extensions {

  /// <summary>Creates an `System.Xml.XPath.XPathNavigator` for an `System.Xml.Linq.XNode`.</summary>
  /// <param name="node">An `System.Xml.Linq.XNode` that can process XPath queries.</param>
  /// <returns>An `System.Xml.XPath.XPathNavigator` that can process XPath queries.</returns>
  public static XPathNavigator CreateNavigator(XNode node);

  /// <summary>Creates an `System.Xml.XPath.XPathNavigator` for an `System.Xml.Linq.XNode`. The `System.Xml.XmlNameTable` enables more efficient XPath expression processing.</summary>
  /// <param name="node">An `System.Xml.Linq.XNode` that can process an XPath query.</param>
  /// <param name="nameTable">A `System.Xml.XmlNameTable` to be used by `System.Xml.XPath.XPathNavigator`.</param>
  /// <returns>An `System.Xml.XPath.XPathNavigator` that can process XPath queries.</returns>
  public static XPathNavigator CreateNavigator(XNode node, XmlNameTable nameTable);

  /// <summary>Evaluates an XPath expression.</summary>
  /// <param name="node">The `System.Xml.Linq.XNode` on which to evaluate the XPath expression.</param>
  /// <param name="expression">A `System.String` that contains an XPath expression.</param>
  /// <returns>An object that can contain a `bool`, a `double`, a `string`, or an `System.Collections.Generic.IEnumerable`.</returns>
  public static object XPathEvaluate(XNode node, string expression);

  /// <summary>Evaluates an XPath expression, resolving namespace prefixes using the specified `System.Xml.IXmlNamespaceResolver`.</summary>
  /// <param name="node">The `System.Xml.Linq.XNode` on which to evaluate the XPath expression.</param>
  /// <param name="expression">A `System.String` that contains an XPath expression.</param>
  /// <param name="resolver">A `System.Xml.IXmlNamespaceResolver` for the namespace prefixes in the XPath expression.</param>
  /// <returns>An object that contains the result of evaluating the expression. The object can be a `bool`, a `double`, a `string`, or an `System.Collections.Generic.IEnumerable`.</returns>
  public static object XPathEvaluate(XNode node, string expression, IXmlNamespaceResolver resolver);

  /// <summary>Selects an `System.Xml.Linq.XElement` using a XPath expression.</summary>
  /// <param name="node">The `System.Xml.Linq.XNode` on which to evaluate the XPath expression.</param>
  /// <param name="expression">A `System.String` that contains an XPath expression.</param>
  /// <returns>An `System.Xml.Linq.XElement`, or null.</returns>
  public static XElement XPathSelectElement(XNode node, string expression);

  /// <summary>Selects an `System.Xml.Linq.XElement` using a XPath expression, resolving namespace prefixes using the specified `System.Xml.IXmlNamespaceResolver`.</summary>
  /// <param name="node">The `System.Xml.Linq.XNode` on which to evaluate the XPath expression.</param>
  /// <param name="expression">A `System.String` that contains an XPath expression.</param>
  /// <param name="resolver">An `System.Xml.IXmlNamespaceResolver` for the namespace prefixes in the XPath expression.</param>
  /// <returns>An `System.Xml.Linq.XElement`, or null.</returns>
  public static XElement XPathSelectElement(XNode node, string expression, IXmlNamespaceResolver resolver);

  /// <summary>Selects a collection of elements using an XPath expression.</summary>
  /// <param name="node">The `System.Xml.Linq.XNode` on which to evaluate the XPath expression.</param>
  /// <param name="expression">A `System.String` that contains an XPath expression.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the selected elements.</returns>
  public static IEnumerable<XElement> XPathSelectElements(XNode node, string expression);

  /// <summary>Selects a collection of elements using an XPath expression, resolving namespace prefixes using the specified `System.Xml.IXmlNamespaceResolver`.</summary>
  /// <param name="node">The `System.Xml.Linq.XNode` on which to evaluate the XPath expression.</param>
  /// <param name="expression">A `System.String` that contains an XPath expression.</param>
  /// <param name="resolver">A `System.Xml.IXmlNamespaceResolver` for the namespace prefixes in the XPath expression.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the selected elements.</returns>
  public static IEnumerable<XElement> XPathSelectElements(XNode node, string expression, IXmlNamespaceResolver resolver);
}
