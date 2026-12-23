using System.Xml.Xsl;

/// <summary>Provides an interface to a given function defined in the Extensible Stylesheet Language for Transformations (XSLT) style sheet during runtime execution.</summary>
public interface IXsltContextFunction {

  /// <summary>Gets the supplied XML Path Language (XPath) types for the function's argument list. This information can be used to discover the signature of the function which allows you to differentiate between overloaded functions.</summary>
  /// <returns>An array of `System.Xml.XPath.XPathResultType` representing the types for the function's argument list.</returns>
  public XPathResultType[] ArgTypes { get; }

  /// <summary>Gets the maximum number of arguments for the function. This enables the user to differentiate between overloaded functions.</summary>
  /// <returns>The maximum number of arguments for the function.</returns>
  public int Maxargs { get; }

  /// <summary>Gets the minimum number of arguments for the function. This enables the user to differentiate between overloaded functions.</summary>
  /// <returns>The minimum number of arguments for the function.</returns>
  public int Minargs { get; }

  /// <summary>Gets the `System.Xml.XPath.XPathResultType` representing the XPath type returned by the function.</summary>
  /// <returns>An `System.Xml.XPath.XPathResultType` representing the XPath type returned by the function.</returns>
  public XPathResultType ReturnType { get; }

  /// <summary>Provides the method to invoke the function with the given arguments in the given context.</summary>
  /// <param name="xsltContext">The XSLT context for the function call.</param>
  /// <param name="args">The arguments of the function call. Each argument is an element in the array.</param>
  /// <param name="docContext">The context node for the function call.</param>
  /// <returns>An `System.Object` representing the return value of the function.</returns>
  public object Invoke(XsltContext xsltContext, object[] args, XPathNavigator docContext);
}
