using System.Xml.Linq;

/// <summary>Represents a text node.</summary>
public class XText : XNode {

  /// <summary>Gets the node type for this node.</summary>
  /// <returns>The node type. For `System.Xml.Linq.XText` objects, this value is `System.Xml.XmlNodeType.Text`.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets or sets the value of this node.</summary>
  /// <returns>A `System.String` that contains the value of this node.</returns>
  public string Value { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XText` class.</summary>
  /// <param name="value">The `System.String` that contains the value of the `System.Xml.Linq.XText` node.</param>
  public XText(string value);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XText` class from another `System.Xml.Linq.XText` object.</summary>
  /// <param name="other">The `System.Xml.Linq.XText` node to copy from.</param>
  public XText(XText other);

  /// <summary>Writes this node to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` into which this method will write.</param>
  public void WriteTo(XmlWriter writer);

  /// <summary>Asynchronously writes this `System.Xml.Linq.XText` to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The writer to write this `System.Xml.Linq.XText` to.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous write operation.</returns>
  public Task WriteToAsync(XmlWriter writer, CancellationToken cancellationToken);
}
