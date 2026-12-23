using System.Security;

/// <summary>Represents the XML object model for encoding security objects. This class cannot be inherited.</summary>
public class SecurityElement {

  /// <summary>Gets or sets the attributes of an XML element as name/value pairs.</summary>
  /// <exception cref="T:System.InvalidCastException">The name or value of the `System.Collections.Hashtable` object is invalid.</exception>
  /// <exception cref="T:System.ArgumentException">The name is not a valid XML attribute name.</exception>
  /// <returns>The `System.Collections.Hashtable` object for the attribute values of the XML element.</returns>
  public Hashtable Attributes { get; set; }

  /// <summary>Gets or sets the array of child elements of the XML element.</summary>
  /// <exception cref="T:System.ArgumentException">A child of the XML parent node is `null`.</exception>
  /// <returns>The ordered child elements of the XML element as security elements.</returns>
  public ArrayList Children { get; set; }

  /// <summary>Gets or sets the tag name of an XML element.</summary>
  /// <exception cref="T:System.ArgumentNullException">The tag is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The tag is not valid in XML.</exception>
  /// <returns>The tag name of an XML element.</returns>
  public string Tag { get; set; }

  /// <summary>Gets or sets the text within an XML element.</summary>
  /// <exception cref="T:System.ArgumentException">The text is not valid in XML.</exception>
  /// <returns>The value of the text within an XML element.</returns>
  public string Text { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.SecurityElement` class with the specified tag.</summary>
  /// <param name="tag">The tag name of an XML element.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tag` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tag` parameter is invalid in XML.</exception>
  public SecurityElement(string tag);

  /// <summary>Initializes a new instance of the `System.Security.SecurityElement` class with the specified tag and text.</summary>
  /// <param name="tag">The tag name of the XML element.</param>
  /// <param name="text">The text content within the element.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tag` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tag` parameter or `text` parameter is invalid in XML.</exception>
  public SecurityElement(string tag, string text);

  /// <summary>Adds a name/value attribute to an XML element.</summary>
  /// <param name="name">The name of the attribute.</param>
  /// <param name="value">The value of the attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter or `value` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `name` parameter or `value` parameter is invalid in XML. -or- An attribute with the name specified by the `name` parameter already exists.</exception>
  public void AddAttribute(string name, string value);

  /// <summary>Adds a child element to the XML element.</summary>
  /// <param name="child">The child element to add.</param>
  /// <exception cref="T:System.ArgumentNullException">The `child` parameter is `null`.</exception>
  public void AddChild(SecurityElement child);

  /// <summary>Finds an attribute by name in an XML element.</summary>
  /// <param name="name">The name of the attribute for which to search.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <returns>The value associated with the named attribute, or `null` if no attribute with `name` exists.</returns>
  public string Attribute(string name);

  /// <summary>Creates and returns an identical copy of the current `System.Security.SecurityElement` object.</summary>
  /// <returns>A copy of the current `System.Security.SecurityElement` object.</returns>
  public SecurityElement Copy();

  /// <summary>Compares two XML element objects for equality.</summary>
  /// <param name="other">An XML element object to which to compare the current XML element object.</param>
  /// <returns>`true` if the tag, attribute names and values, child elements, and text fields in the current XML element are identical to their counterparts in the `other` parameter; otherwise, `false`.</returns>
  public bool Equal(SecurityElement other);

  /// <summary>Replaces invalid XML characters in a string with their valid XML equivalent.</summary>
  /// <param name="str">The string within which to escape invalid characters.</param>
  /// <returns>The input string with invalid characters replaced.</returns>
  public static string Escape(string str);

  /// <summary>Creates a security element from an XML-encoded string.</summary>
  /// <param name="xml">The XML-encoded string from which to create the security element.</param>
  /// <exception cref="T:System.Security.XmlSyntaxException">`xml` contains one or more single quotation mark characters.</exception>
  /// <exception cref="T:System.ArgumentNullException">`xml` is `null`.</exception>
  /// <returns>A `System.Security.SecurityElement` created from the XML.</returns>
  public static SecurityElement FromString(string xml);

  /// <summary>Determines whether a string is a valid attribute name.</summary>
  /// <param name="name">The attribute name to test for validity.</param>
  /// <returns>`true` if the `name` parameter is a valid XML attribute name; otherwise, `false`.</returns>
  public static bool IsValidAttributeName(string name);

  /// <summary>Determines whether a string is a valid attribute value.</summary>
  /// <param name="value">The attribute value to test for validity.</param>
  /// <returns>`true` if the `value` parameter is a valid XML attribute value; otherwise, `false`.</returns>
  public static bool IsValidAttributeValue(string value);

  /// <summary>Determines whether a string is a valid tag.</summary>
  /// <param name="tag">The tag to test for validity.</param>
  /// <returns>`true` if the `tag` parameter is a valid XML tag; otherwise, `false`.</returns>
  public static bool IsValidTag(string tag);

  /// <summary>Determines whether a string is valid as text within an XML element.</summary>
  /// <param name="text">The text to test for validity.</param>
  /// <returns>`true` if the `text` parameter is a valid XML text element; otherwise, `false`.</returns>
  public static bool IsValidText(string text);

  /// <summary>Finds a child by its tag name.</summary>
  /// <param name="tag">The tag for which to search in child elements.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tag` parameter is `null`.</exception>
  /// <returns>The first child XML element with the specified tag value, or `null` if no child element with `tag` exists.</returns>
  public SecurityElement SearchForChildByTag(string tag);

  /// <summary>Finds a child by its tag name and returns the contained text.</summary>
  /// <param name="tag">The tag for which to search in child elements.</param>
  /// <exception cref="T:System.ArgumentNullException">`tag` is `null`.</exception>
  /// <returns>The text contents of the first child element with the specified tag value.</returns>
  public string SearchForTextOfTag(string tag);

  /// <summary>Produces a string representation of an XML element and its constituent attributes, child elements, and text.</summary>
  /// <returns>The XML element and its contents.</returns>
  public string ToString();
}
