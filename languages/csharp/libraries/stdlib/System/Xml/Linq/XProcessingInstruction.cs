using System.Xml.Linq;

/// <summary>Represents an XML processing instruction.</summary>
public class XProcessingInstruction : XNode {

  /// <summary>Gets or sets the string value of this processing instruction.</summary>
  /// <exception cref="T:System.ArgumentNullException">The string `value` is `null`.</exception>
  /// <returns>The string value of this processing instruction.</returns>
  public string Data { get; set; }

  /// <summary>Gets the node type for this node.</summary>
  /// <returns>The node type. For `System.Xml.Linq.XProcessingInstruction` objects, this value is `System.Xml.XmlNodeType.ProcessingInstruction`.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets or sets the target application for this processing instruction.</summary>
  /// <exception cref="T:System.ArgumentNullException">The string `value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The target does not follow the constraints of an XML name.</exception>
  /// <returns>The target application for this processing instruction.</returns>
  public string Target { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XProcessingInstruction` class.</summary>
  /// <param name="target">A `System.String` containing the target application for this `System.Xml.Linq.XProcessingInstruction`.</param>
  /// <param name="data">The string data for this `System.Xml.Linq.XProcessingInstruction`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `target` or `data` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `target` does not follow the constraints of an XML name.</exception>
  public XProcessingInstruction(string target, string data);

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XProcessingInstruction` class.</summary>
  /// <param name="other">The `System.Xml.Linq.XProcessingInstruction` node to copy from.</param>
  public XProcessingInstruction(XProcessingInstruction other);

  /// <summary>Writes this processing instruction to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` to write this processing instruction to.</param>
  public void WriteTo(XmlWriter writer);

  /// <summary>Writes this `System.Xml.Linq.XProcessingInstruction` to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The writer to write this `System.Xml.Linq.XProcessingInstruction` to.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous write operation.</returns>
  public Task WriteToAsync(XmlWriter writer, CancellationToken cancellationToken);
}
