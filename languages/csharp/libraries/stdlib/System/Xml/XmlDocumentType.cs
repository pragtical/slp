using System.Xml;

/// <summary>Represents the document type declaration.</summary>
public class XmlDocumentType : XmlLinkedNode {

  /// <summary>Gets the collection of `System.Xml.XmlEntity` nodes declared in the document type declaration.</summary>
  /// <returns>An `System.Xml.XmlNamedNodeMap` containing the `XmlEntity` nodes. The returned `XmlNamedNodeMap` is read-only.</returns>
  public XmlNamedNodeMap Entities { get; }

  /// <summary>Gets the value of the document type definition (DTD) internal subset on the DOCTYPE declaration.</summary>
  /// <returns>The DTD internal subset on the DOCTYPE. If there is no DTD internal subset, String.Empty is returned.</returns>
  public string InternalSubset { get; }

  /// <summary>Gets a value indicating whether the node is read-only.</summary>
  /// <returns>`true` if the node is read-only; otherwise, `false`. Because DocumentType nodes are read-only, this property always returns `true`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For DocumentType nodes, this property returns the name of the document type.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>For DocumentType nodes, this property returns the name of the document type.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>For DocumentType nodes, this value is XmlNodeType.DocumentType.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the collection of `System.Xml.XmlNotation` nodes present in the document type declaration.</summary>
  /// <returns>An `System.Xml.XmlNamedNodeMap` containing the `XmlNotation` nodes. The returned `XmlNamedNodeMap` is read-only.</returns>
  public XmlNamedNodeMap Notations { get; }

  /// <summary>Gets the value of the public identifier on the DOCTYPE declaration.</summary>
  /// <returns>The public identifier on the DOCTYPE. If there is no public identifier, `null` is returned.</returns>
  public string PublicId { get; }

  /// <summary>Gets the value of the system identifier on the DOCTYPE declaration.</summary>
  /// <returns>The system identifier on the DOCTYPE. If there is no system identifier, `null` is returned.</returns>
  public string SystemId { get; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself. For document type nodes, the cloned node always includes the subtree, regardless of the parameter setting.</param>
  /// <returns>The cloned node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`. For `XmlDocumentType` nodes, this method has no effect.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
