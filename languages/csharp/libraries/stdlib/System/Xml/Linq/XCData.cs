using System.Xml.Linq;

/// <summary>Represents a text node that contains CDATA.</summary>
public class XCData : XText {

  /// <summary>Gets the node type for this node.</summary>
  /// <returns>The node type. For `System.Xml.Linq.XCData` objects, this value is `System.Xml.XmlNodeType.CDATA`.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XCData` class.</summary>
  /// <param name="value">A string that contains the value of the `System.Xml.Linq.XCData` node.</param>
  public XCData(string value);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XCData` class.</summary>
  /// <param name="other">The `System.Xml.Linq.XCData` node to copy from.</param>
  public XCData(XCData other);

  /// <summary>Writes this CDATA object to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` into which this method will write.</param>
  public void WriteTo(XmlWriter writer);

  /// <summary>Writes this `System.Xml.Linq.XCData` to the given `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The writer to write this `System.Xml.Linq.XCData` to.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous write operation.</returns>
  public Task WriteToAsync(XmlWriter writer, CancellationToken cancellationToken);
}
