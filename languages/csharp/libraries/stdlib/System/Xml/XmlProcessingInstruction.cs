using System.Xml;

/// <summary>Represents a processing instruction, which XML defines to keep processor-specific information in the text of the document.</summary>
public class XmlProcessingInstruction : XmlLinkedNode {

  /// <summary>Gets or sets the content of the processing instruction, excluding the target.</summary>
  /// <returns>The content of the processing instruction, excluding the target.</returns>
  public string Data { get; set; }

  /// <summary>Gets or sets the concatenated values of the node and all its children.</summary>
  /// <returns>The concatenated values of the node and all its children.</returns>
  public string InnerText { get; set; }

  /// <summary>Gets the local name of the node.</summary>
  /// <returns>For processing instruction nodes, this property returns the target of the processing instruction.</returns>
  public string LocalName { get; }

  /// <summary>Gets the qualified name of the node.</summary>
  /// <returns>For processing instruction nodes, this property returns the target of the processing instruction.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the current node.</summary>
  /// <returns>For `XmlProcessingInstruction` nodes, this value is XmlNodeType.ProcessingInstruction.</returns>
  public XmlNodeType NodeType { get; }

  /// <summary>Gets the target of the processing instruction.</summary>
  /// <returns>The target of the processing instruction.</returns>
  public string Target { get; }

  /// <summary>Gets or sets the value of the node.</summary>
  /// <exception cref="T:System.ArgumentException">Node is read-only.</exception>
  /// <returns>The entire content of the processing instruction, excluding the target.</returns>
  public string Value { get; set; }

  /// <summary>Creates a duplicate of this node.</summary>
  /// <param name="deep">`true` to recursively clone the subtree under the specified node; `false` to clone only the node itself.</param>
  /// <returns>The duplicate node.</returns>
  public XmlNode CloneNode(bool deep);

  /// <summary>Saves all the children of the node to the specified `System.Xml.XmlWriter`. Because ProcessingInstruction nodes do not have children, this method has no effect.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteContentTo(XmlWriter w);

  /// <summary>Saves the node to the specified `System.Xml.XmlWriter`.</summary>
  /// <param name="w">The `XmlWriter` to which you want to save.</param>
  public void WriteTo(XmlWriter w);
}
