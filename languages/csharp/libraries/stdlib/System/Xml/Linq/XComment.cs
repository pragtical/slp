using System.Xml.Linq;

/// <summary>Represents an XML comment.</summary>
public class XComment : XNode {

  /// <summary>Gets the node type for this node.</summary>
  /// <returns>The node type. For `System.Xml.Linq.XComment` objects, this value is `System.Xml.XmlNodeType.Comment`.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets or sets the string value of this comment.</summary>
  /// <exception cref="T:System.ArgumentNullException">The `value` is `null`.</exception>
  /// <returns>A `System.String` that contains the string value of this comment.</returns>
  public string Value { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XComment` class with the specified string content.</summary>
  /// <param name="value">A string that contains the contents of the new `System.Xml.Linq.XComment` object.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  public XComment(string value);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XComment` class from an existing comment node.</summary>
  /// <param name="other">The `System.Xml.Linq.XComment` node to copy from.</param>
  /// <exception cref="T:System.ArgumentNullException">The `other` parameter is `null`.</exception>
  public XComment(XComment other);

  /// <summary>Write this comment to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` into which this method will write.</param>
  public void WriteTo(XmlWriter writer);

  /// <summary>Writes this `System.Xml.Linq.XComment` to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The writer to write this `System.Xml.Linq.XComment` to.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteToAsync(XmlWriter writer, CancellationToken cancellationToken);
}
