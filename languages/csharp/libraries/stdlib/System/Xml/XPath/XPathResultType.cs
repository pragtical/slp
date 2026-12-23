using System.Xml.XPath;

/// <summary>Specifies the return type of the XPath expression.</summary>
public enum XPathResultType {

  /// <summary>A numeric value.</summary>
  Number,

  /// <summary>A tree fragment.</summary>
  Navigator,

  /// <summary>A `System.String` value.</summary>
  String,

  /// <summary>A `System.Boolean``true` or `false` value.</summary>
  Boolean,

  /// <summary>A node collection.</summary>
  NodeSet,

  /// <summary>Any of the XPath node types.</summary>
  Any,

  /// <summary>The expression does not evaluate to the correct XPath type.</summary>
  Error,
}
