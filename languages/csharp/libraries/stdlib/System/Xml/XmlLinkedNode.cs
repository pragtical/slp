using System.Xml;

/// <summary>Gets the node immediately preceding or following this node.</summary>
public class XmlLinkedNode : XmlNode {

  /// <summary>Gets the node immediately following this node.</summary>
  /// <returns>The `System.Xml.XmlNode` immediately following this node or `null` if one does not exist.</returns>
  public XmlNode NextSibling { get; }

  /// <summary>Gets the node immediately preceding this node.</summary>
  /// <returns>The preceding `System.Xml.XmlNode` or `null` if one does not exist.</returns>
  public XmlNode PreviousSibling { get; }
}
