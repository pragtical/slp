using System.Xml.Linq;

/// <summary>Represents an XML attribute.</summary>
public class XAttribute : XObject {

  /// <summary>Gets an empty collection of attributes.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XAttribute` containing an empty collection.</returns>
  public static IEnumerable<XAttribute> EmptySequence { get; }

  /// <summary>Determines if this attribute is a namespace declaration.</summary>
  /// <returns>`true` if this attribute is a namespace declaration; otherwise `false`.</returns>
  public bool IsNamespaceDeclaration { get; }

  /// <summary>Gets the expanded name of this attribute.</summary>
  /// <returns>An `System.Xml.Linq.XName` containing the name of this attribute.</returns>
  public XName Name { get; }

  /// <summary>Gets the next attribute of the parent element.</summary>
  /// <returns>An `System.Xml.Linq.XAttribute` containing the next attribute of the parent element.</returns>
  public XAttribute NextAttribute { get; }

  /// <summary>Gets the node type for this node.</summary>
  /// <returns>The node type. For `System.Xml.Linq.XAttribute` objects, this value is `System.Xml.XmlNodeType.Attribute`.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the previous attribute of the parent element.</summary>
  /// <returns>An `System.Xml.Linq.XAttribute` containing the previous attribute of the parent element.</returns>
  public XAttribute PreviousAttribute { get; }

  /// <summary>Gets or sets the value of this attribute.</summary>
  /// <exception cref="T:System.ArgumentNullException">When setting, the `value` is `null`.</exception>
  /// <returns>A `System.String` containing the value of this attribute.</returns>
  public string Value { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XAttribute` class from another `System.Xml.Linq.XAttribute` object.</summary>
  /// <param name="other">An `System.Xml.Linq.XAttribute` object to copy from.</param>
  /// <exception cref="T:System.ArgumentNullException">The `other` parameter is `null`.</exception>
  public XAttribute(XAttribute other);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XAttribute` class from the specified name and value.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` of the attribute.</param>
  /// <param name="value">An `System.Object` containing the value of the attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` or `value` parameter is `null`.</exception>
  public XAttribute(XName name, object value);

  /// <summary>Removes this attribute from its parent element.</summary>
  /// <exception cref="T:System.InvalidOperationException">The parent element is `null`.</exception>
  public void Remove();

  /// <summary>Sets the value of this attribute.</summary>
  /// <param name="value">The value to assign to this attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `value` is an `System.Xml.Linq.XObject`.</exception>
  public void SetValue(object value);

  /// <summary>Converts the current `System.Xml.Linq.XAttribute` object to a string representation.</summary>
  /// <returns>A `System.String` containing the XML text representation of an attribute and its value.</returns>
  public string ToString();
}
