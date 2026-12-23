using System.Xml.Xsl;

/// <summary>Transforms XML data using an Extensible Stylesheet Language for Transformations (XSLT) style sheet.</summary>
public class XslTransform {

  /// <summary>Sets the `System.Xml.XmlResolver` used to resolve external resources when the `erload:System.Xml.Xsl.XslTransform.Transform` method is called.</summary>
  /// <returns>The `System.Xml.XmlResolver` to use during transformation. If set to `null`, the XSLT `document()` function is not resolved.</returns>
  public XmlResolver XmlResolver { set; }

  /// <summary>Initializes a new instance of the `System.Xml.Xsl.XslTransform` class.</summary>
  public XslTransform();

  /// <summary>Loads the XSLT style sheet specified by a URL.</summary>
  /// <param name="url">The URL that specifies the XSLT style sheet to load.</param>
  /// <exception cref="T:System.Xml.Xsl.XsltCompileException">The loaded resource is not a valid style sheet.</exception>
  /// <exception cref="T:System.Security.SecurityException">The style sheet contains embedded script, and the caller does not have `UnmanagedCode` permission.</exception>
  public void Load(string url);

  /// <summary>Loads the XSLT style sheet specified by a URL.</summary>
  /// <param name="url">The URL that specifies the XSLT style sheet to load.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` to use to load the style sheet and any style sheet(s) referenced in `xsl:import` and `xsl:include` elements. If this is `null`, a default `System.Xml.XmlUrlResolver` with no user credentials is used to open the style sheet. The default `System.Xml.XmlUrlResolver` is not used to resolve any external resources in the style sheet, so `xsl:import` and `xsl:include` elements are not resolved. The `System.Xml.XmlResolver` is not cached after the `System.Xml.Xsl.XslTransform.Load(System.String,System.Xml.XmlResolver)` method completes.</param>
  /// <exception cref="T:System.Xml.Xsl.XsltCompileException">The loaded resource is not a valid style sheet.</exception>
  /// <exception cref="T:System.Security.SecurityException">The style sheet contains embedded script, and the caller does not have `UnmanagedCode` permission.</exception>
  public void Load(string url, XmlResolver resolver);

  /// <summary>Loads the XSLT style sheet contained in the `System.Xml.XmlReader`.</summary>
  /// <param name="stylesheet">An `System.Xml.XmlReader` object that contains the XSLT style sheet.</param>
  /// <exception cref="T:System.Xml.Xsl.XsltCompileException">The current node does not conform to a valid style sheet.</exception>
  /// <exception cref="T:System.Security.SecurityException">The style sheet contains embedded scripts, and the caller does not have `UnmanagedCode` permission.</exception>
  public void Load(XmlReader stylesheet);

  /// <summary>Loads the XSLT style sheet contained in the `System.Xml.XmlReader`.</summary>
  /// <param name="stylesheet">An `System.Xml.XmlReader` object that contains the XSLT style sheet.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to load any style sheets referenced in `xsl:import` and `xsl:include` elements. If this is `null`, external resources are not resolved. The `System.Xml.XmlResolver` is not cached after the `System.Xml.Xsl.XslTransform.Load(System.Xml.XmlReader,System.Xml.XmlResolver)` method completes.</param>
  /// <exception cref="T:System.Xml.Xsl.XsltCompileException">The current node does not conform to a valid style sheet.</exception>
  /// <exception cref="T:System.Security.SecurityException">The style sheet contains embedded scripts, and the caller does not have `UnmanagedCode` permission.</exception>
  public void Load(XmlReader stylesheet, XmlResolver resolver);

  /// <summary>Loads the XSLT style sheet contained in the `System.Xml.XPath.IXPathNavigable`.</summary>
  /// <param name="stylesheet">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the XSLT style sheet.</param>
  /// <exception cref="T:System.Xml.Xsl.XsltCompileException">The loaded resource is not a valid style sheet.</exception>
  /// <exception cref="T:System.Security.SecurityException">The style sheet contains embedded scripts, and the caller does not have `UnmanagedCode` permission.</exception>
  public void Load(IXPathNavigable stylesheet);

  /// <summary>Loads the XSLT style sheet contained in the `System.Xml.XPath.IXPathNavigable`.</summary>
  /// <param name="stylesheet">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the XSLT style sheet.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to load any style sheets referenced in `xsl:import` and `xsl:include` elements. If this is `null`, external resources are not resolved. The `System.Xml.XmlResolver` is not cached after the `erload:System.Xml.Xsl.XslTransform.Load` method completes.</param>
  /// <exception cref="T:System.Xml.Xsl.XsltCompileException">The loaded resource is not a valid style sheet.</exception>
  /// <exception cref="T:System.Security.SecurityException">The style sheet contains embedded scripts, and the caller does not have `UnmanagedCode` permission.</exception>
  public void Load(IXPathNavigable stylesheet, XmlResolver resolver);

  /// <summary>Loads the XSLT style sheet contained in the `System.Xml.XPath.XPathNavigator`.</summary>
  /// <param name="stylesheet">An `System.Xml.XPath.XPathNavigator` object that contains the XSLT style sheet.</param>
  /// <exception cref="T:System.Xml.Xsl.XsltCompileException">The current node does not conform to a valid style sheet.</exception>
  /// <exception cref="T:System.Security.SecurityException">The style sheet contains embedded scripts, and the caller does not have `UnmanagedCode` permission.</exception>
  public void Load(XPathNavigator stylesheet);

  /// <summary>Loads the XSLT style sheet contained in the `System.Xml.XPath.XPathNavigator`.</summary>
  /// <param name="stylesheet">An `System.Xml.XPath.XPathNavigator` object that contains the XSLT style sheet.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to load any style sheets referenced in `xsl:import` and `xsl:include` elements. If this is `null`, external resources are not resolved. The `System.Xml.XmlResolver` is not cached after the `erload:System.Xml.Xsl.XslTransform.Load` method completes.</param>
  /// <exception cref="T:System.Xml.Xsl.XsltCompileException">The current node does not conform to a valid style sheet.</exception>
  /// <exception cref="T:System.Security.SecurityException">The style sheet contains embedded scripts, and the caller does not have `UnmanagedCode` permission.</exception>
  public void Load(XPathNavigator stylesheet, XmlResolver resolver);

  /// <summary>Transforms the XML data in the input file and outputs the result to an output file.</summary>
  /// <param name="inputfile">The URL of the source document to be transformed.</param>
  /// <param name="outputfile">The URL of the output file.</param>
  public void Transform(string inputfile, string outputfile);

  /// <summary>Transforms the XML data in the input file and outputs the result to an output file.</summary>
  /// <param name="inputfile">The URL of the source document to be transformed.</param>
  /// <param name="outputfile">The URL of the output file.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve the XSLT `document()` function. If this is `null`, the `document()` function is not resolved. The `System.Xml.XmlResolver` is not cached after the `erload:System.Xml.Xsl.XslTransform.Transform` method completes.</param>
  public void Transform(string inputfile, string outputfile, XmlResolver resolver);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.IXPathNavigable` using the specified `args` and outputs the result to an `System.Xml.XmlReader`.</summary>
  /// <param name="input">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <returns>An `System.Xml.XmlReader` containing the results of the transformation.</returns>
  public XmlReader Transform(IXPathNavigable input, XsltArgumentList args);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.IXPathNavigable` using the specified `args` and outputs the result to a `System.IO.Stream`.</summary>
  /// <param name="input">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The stream to which you want to output.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation..</exception>
  public void Transform(IXPathNavigable input, XsltArgumentList args, Stream output);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.IXPathNavigable` using the specified `args` and outputs the result to a `System.IO.Stream`.</summary>
  /// <param name="input">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The stream to which you want to output.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve the XSLT `document()` function. If this is `null`, the `document()` function is not resolved. The `System.Xml.XmlResolver` is not cached after the `erload:System.Xml.Xsl.XslTransform.Transform` method completes.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation.</exception>
  public void Transform(IXPathNavigable input, XsltArgumentList args, Stream output, XmlResolver resolver);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.IXPathNavigable` using the specified `args` and outputs the result to a `System.IO.TextWriter`.</summary>
  /// <param name="input">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The `System.IO.TextWriter` to which you want to output.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation.</exception>
  public void Transform(IXPathNavigable input, XsltArgumentList args, TextWriter output);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.IXPathNavigable` using the specified `args` and outputs the result to a `System.IO.TextWriter`.</summary>
  /// <param name="input">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The `System.IO.TextWriter` to which you want to output.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve the XSLT `document()` function. If this is `null`, the `document()` function is not resolved. The `System.Xml.XmlResolver` is not cached after the `System.Xml.Xsl.XslTransform.Transform(System.Xml.XPath.IXPathNavigable,System.Xml.Xsl.XsltArgumentList,System.IO.TextWriter,System.Xml.XmlResolver)` method completes.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation.</exception>
  public void Transform(IXPathNavigable input, XsltArgumentList args, TextWriter output, XmlResolver resolver);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.IXPathNavigable` using the specified `args` and outputs the result to an `System.Xml.XmlReader`.</summary>
  /// <param name="input">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve the XSLT `document()` function. If this is `null`, the `document()` function is not resolved. The `System.Xml.XmlResolver` is not cached after the `System.Xml.Xsl.XslTransform.Transform(System.Xml.XPath.IXPathNavigable,System.Xml.Xsl.XsltArgumentList,System.Xml.XmlResolver)` method completes.</param>
  /// <returns>An `System.Xml.XmlReader` containing the results of the transformation.</returns>
  public XmlReader Transform(IXPathNavigable input, XsltArgumentList args, XmlResolver resolver);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.IXPathNavigable` using the specified `args` and outputs the result to an `System.Xml.XmlWriter`.</summary>
  /// <param name="input">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The `System.Xml.XmlWriter` to which you want to output.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation.</exception>
  public void Transform(IXPathNavigable input, XsltArgumentList args, XmlWriter output);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.IXPathNavigable` using the specified `args` and outputs the result to an `System.Xml.XmlWriter`.</summary>
  /// <param name="input">An object implementing the `System.Xml.XPath.IXPathNavigable` interface. In the .NET Framework, this can be either an `System.Xml.XmlNode` (typically an `System.Xml.XmlDocument`), or an `System.Xml.XPath.XPathDocument` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The `System.Xml.XmlWriter` to which you want to output.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve the XSLT `document()` function. If this is `null`, the `document()` function is not resolved. The `System.Xml.XmlResolver` is not cached after the `System.Xml.Xsl.XslTransform.Transform(System.Xml.XPath.IXPathNavigable,System.Xml.Xsl.XsltArgumentList,System.Xml.XmlWriter,System.Xml.XmlResolver)` method completes.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation.</exception>
  public void Transform(IXPathNavigable input, XsltArgumentList args, XmlWriter output, XmlResolver resolver);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.XPathNavigator` using the specified `args` and outputs the result to an `System.Xml.XmlReader`.</summary>
  /// <param name="input">An `System.Xml.XPath.XPathNavigator` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation..</exception>
  /// <returns>An `System.Xml.XmlReader` containing the results of the transformation.</returns>
  public XmlReader Transform(XPathNavigator input, XsltArgumentList args);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.XPathNavigator` using the specified `args` and outputs the result to a `System.IO.Stream`.</summary>
  /// <param name="input">An `System.Xml.XPath.XPathNavigator` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The stream to which you want to output.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation..</exception>
  public void Transform(XPathNavigator input, XsltArgumentList args, Stream output);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.XPathNavigator` using the specified `args` and outputs the result to a `System.IO.Stream`.</summary>
  /// <param name="input">An `System.Xml.XPath.XPathNavigator` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The stream to which you want to output.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve the XSLT `document()` function. If this is `null`, the `document()` function is not resolved. The `System.Xml.XmlResolver` is not cached after the `System.Xml.Xsl.XslTransform.Transform(System.Xml.XPath.XPathNavigator,System.Xml.Xsl.XsltArgumentList,System.IO.Stream,System.Xml.XmlResolver)` method completes.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation.</exception>
  public void Transform(XPathNavigator input, XsltArgumentList args, Stream output, XmlResolver resolver);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.XPathNavigator` using the specified `args` and outputs the result to a `System.IO.TextWriter`.</summary>
  /// <param name="input">An `System.Xml.XPath.XPathNavigator` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The `System.IO.TextWriter` to which you want to output.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation..</exception>
  public void Transform(XPathNavigator input, XsltArgumentList args, TextWriter output);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.XPathNavigator` using the specified `args` and outputs the result to a `System.IO.TextWriter`.</summary>
  /// <param name="input">An `System.Xml.XPath.XPathNavigator` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The `System.IO.TextWriter` to which you want to output.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve the XSLT `document()` function. If this is `null`, the `document()` function is not resolved. The `System.Xml.XmlResolver` is not cached after the `System.Xml.Xsl.XslTransform.Transform(System.Xml.XPath.XPathNavigator,System.Xml.Xsl.XsltArgumentList,System.IO.TextWriter,System.Xml.XmlResolver)` method completes.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation..</exception>
  public void Transform(XPathNavigator input, XsltArgumentList args, TextWriter output, XmlResolver resolver);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.XPathNavigator` using the specified `args` and outputs the result to an `System.Xml.XmlReader`.</summary>
  /// <param name="input">An `System.Xml.XPath.XPathNavigator` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve the XSLT `document()` function. If this is `null`, the `document()` function is not resolved. The `System.Xml.XmlResolver` is not cached after the `System.Xml.Xsl.XslTransform.Transform(System.Xml.XPath.XPathNavigator,System.Xml.Xsl.XsltArgumentList,System.Xml.XmlResolver)` method completes.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation..</exception>
  /// <returns>An `System.Xml.XmlReader` containing the results of the transformation.</returns>
  public XmlReader Transform(XPathNavigator input, XsltArgumentList args, XmlResolver resolver);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.XPathNavigator` using the specified args and outputs the result to an `System.Xml.XmlWriter`.</summary>
  /// <param name="input">An `System.Xml.XPath.XPathNavigator` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The `System.Xml.XmlWriter` to which you want to output.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation..</exception>
  public void Transform(XPathNavigator input, XsltArgumentList args, XmlWriter output);

  /// <summary>Transforms the XML data in the `System.Xml.XPath.XPathNavigator` using the specified args and outputs the result to an `System.Xml.XmlWriter`.</summary>
  /// <param name="input">An `System.Xml.XPath.XPathNavigator` containing the data to be transformed.</param>
  /// <param name="args">An `System.Xml.Xsl.XsltArgumentList` containing the namespace-qualified arguments used as input to the transformation.</param>
  /// <param name="output">The `System.Xml.XmlWriter` to which you want to output.</param>
  /// <param name="resolver">The `System.Xml.XmlResolver` used to resolve the XSLT `document()` function. If this is `null`, the `document()` function is not resolved. The `System.Xml.XmlResolver` is not cached after the `System.Xml.Xsl.XslTransform.Transform(System.Xml.XPath.XPathNavigator,System.Xml.Xsl.XsltArgumentList,System.Xml.XmlWriter,System.Xml.XmlResolver)` method completes.</param>
  /// <exception cref="T:System.InvalidOperationException">There was an error processing the XSLT transformation..</exception>
  public void Transform(XPathNavigator input, XsltArgumentList args, XmlWriter output, XmlResolver resolver);
}
