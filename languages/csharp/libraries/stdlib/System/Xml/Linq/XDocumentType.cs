using System.Xml.Linq;

/// <summary>Represents an XML Document Type Definition (DTD).</summary>
public class XDocumentType : XNode {

  /// <summary>Gets or sets the internal subset for this Document Type Definition (DTD).</summary>
  /// <returns>A `System.String` that contains the internal subset for this Document Type Definition (DTD).</returns>
  public string InternalSubset { get; set; }

  /// <summary>Gets or sets the name for this Document Type Definition (DTD).</summary>
  /// <returns>A `System.String` that contains the name for this Document Type Definition (DTD).</returns>
  public string Name { get; set; }

  /// <summary>Gets the node type for this node.</summary>
  /// <returns>The node type. For `System.Xml.Linq.XDocumentType` objects, this value is `System.Xml.XmlNodeType.DocumentType`.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets or sets the public identifier for this Document Type Definition (DTD).</summary>
  /// <returns>A `System.String` that contains the public identifier for this Document Type Definition (DTD).</returns>
  public string PublicId { get; set; }

  /// <summary>Gets or sets the system identifier for this Document Type Definition (DTD).</summary>
  /// <returns>A `System.String` that contains the system identifier for this Document Type Definition (DTD).</returns>
  public string SystemId { get; set; }

  /// <summary>Initializes an instance of the `System.Xml.Linq.XDocumentType` class.</summary>
  /// <param name="name">A `System.String` that contains the qualified name of the DTD, which is the same as the qualified name of the root element of the XML document.</param>
  /// <param name="publicId">A `System.String` that contains the public identifier of an external public DTD.</param>
  /// <param name="systemId">A `System.String` that contains the system identifier of an external private DTD.</param>
  /// <param name="internalSubset">A `System.String` that contains the internal subset for an internal DTD.</param>
  public XDocumentType(string name, string publicId, string systemId, string internalSubset);

  /// <summary>Initializes an instance of the `System.Xml.Linq.XDocumentType` class from another `System.Xml.Linq.XDocumentType` object.</summary>
  /// <param name="other">An `System.Xml.Linq.XDocumentType` object to copy from.</param>
  public XDocumentType(XDocumentType other);

  /// <summary>Write this `System.Xml.Linq.XDocumentType` to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` into which this method will write.</param>
  public void WriteTo(XmlWriter writer);

  /// <summary>Writes this `System.Xml.Linq.XDocumentType` to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The writer to write this `System.Xml.Linq.XDocumentType` to.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous write operation.</returns>
  public Task WriteToAsync(XmlWriter writer, CancellationToken cancellationToken);
}
