using System.Xml.Xsl;

/// <summary>Contains a variable number of arguments which are either XSLT parameters or extension objects.</summary>
public class XsltArgumentList {

  /// <summary>Occurs when a message is specified in the style sheet by the `xsl:message` element.</summary>
  public event XsltMessageEncounteredEventHandler XsltMessageEncountered;

  /// <summary>Implements a new instance of the `System.Xml.Xsl.XsltArgumentList`.</summary>
  public XsltArgumentList();

  /// <summary>Adds a new object to the `System.Xml.Xsl.XsltArgumentList` and associates it with the namespace URI.</summary>
  /// <param name="namespaceUri">The namespace URI to associate with the object. To use the default namespace, specify an empty string.</param>
  /// <param name="extension">The object to add to the list.</param>
  /// <exception cref="T:System.ArgumentException">The `namespaceUri` is either `null` or http://www.w3.org/1999/XSL/Transform The `namespaceUri` already has an extension object associated with it.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have sufficient permissions to call this method.</exception>
  public void AddExtensionObject(string namespaceUri, object extension);

  /// <summary>Adds a parameter to the `System.Xml.Xsl.XsltArgumentList` and associates it with the namespace qualified name.</summary>
  /// <param name="name">The name to associate with the parameter.</param>
  /// <param name="namespaceUri">The namespace URI to associate with the parameter. To use the default namespace, specify an empty string.</param>
  /// <param name="parameter">The parameter value or object to add to the list.</param>
  /// <exception cref="T:System.ArgumentException">The `namespaceUri` is either `null` or http://www.w3.org/1999/XSL/Transform. The `name` is not a valid name according to the W3C XML specification. The `namespaceUri` already has a parameter associated with it.</exception>
  public void AddParam(string name, string namespaceUri, object parameter);

  /// <summary>Removes all parameters and extension objects from the `System.Xml.Xsl.XsltArgumentList`.</summary>
  public void Clear();

  /// <summary>Gets the object associated with the given namespace.</summary>
  /// <param name="namespaceUri">The namespace URI of the object.</param>
  /// <returns>The namespace URI object or `null` if one was not found.</returns>
  public object GetExtensionObject(string namespaceUri);

  /// <summary>Gets the parameter associated with the namespace qualified name.</summary>
  /// <param name="name">The name of the parameter. `System.Xml.Xsl.XsltArgumentList` does not check to ensure the name passed is a valid local name; however, the name cannot be `null`.</param>
  /// <param name="namespaceUri">The namespace URI associated with the parameter.</param>
  /// <returns>The parameter object or `null` if one was not found.</returns>
  public object GetParam(string name, string namespaceUri);

  /// <summary>Removes the object with the namespace URI from the `System.Xml.Xsl.XsltArgumentList`.</summary>
  /// <param name="namespaceUri">The namespace URI associated with the object to remove.</param>
  /// <returns>The object with the namespace URI or `null` if one was not found.</returns>
  public object RemoveExtensionObject(string namespaceUri);

  /// <summary>Removes the parameter from the `System.Xml.Xsl.XsltArgumentList`.</summary>
  /// <param name="name">The name of the parameter to remove. `System.Xml.Xsl.XsltArgumentList` does not check to ensure the name passed is a valid local name; however, the name cannot be `null`.</param>
  /// <param name="namespaceUri">The namespace URI of the parameter to remove.</param>
  /// <returns>The parameter object or `null` if one was not found.</returns>
  public object RemoveParam(string name, string namespaceUri);
}
