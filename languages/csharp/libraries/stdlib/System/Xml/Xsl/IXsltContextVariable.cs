using System.Xml.Xsl;

/// <summary>Provides an interface to a given variable that is defined in the style sheet during runtime execution.</summary>
public interface IXsltContextVariable {

  /// <summary>Gets a value indicating whether the variable is local.</summary>
  /// <returns>`true` if the variable is a local variable in the current context; otherwise, `false`.</returns>
  public bool IsLocal { get; }

  /// <summary>Gets a value indicating whether the variable is an Extensible Stylesheet Language Transformations (XSLT) parameter. This can be a parameter to a style sheet or a template.</summary>
  /// <returns>`true` if the variable is an XSLT parameter; otherwise, `false`.</returns>
  public bool IsParam { get; }

  /// <summary>Gets the `System.Xml.XPath.XPathResultType` representing the XML Path Language (XPath) type of the variable.</summary>
  /// <returns>The `System.Xml.XPath.XPathResultType` representing the XPath type of the variable.</returns>
  public XPathResultType VariableType { get; }

  /// <summary>Evaluates the variable at runtime and returns an object that represents the value of the variable.</summary>
  /// <param name="xsltContext">An `System.Xml.Xsl.XsltContext` representing the execution context of the variable.</param>
  /// <returns>An `System.Object` representing the value of the variable. Possible return types include number, string, Boolean, document fragment, or node set.</returns>
  public object Evaluate(XsltContext xsltContext);
}
