using System.Xml.Linq;

/// <summary>Represents the abstract concept of a node (element, comment, document type, processing instruction, or text node) in the XML tree.</summary>
public class XNode : XObject {

  /// <summary>Gets a comparer that can compare the relative position of two nodes.</summary>
  /// <returns>An `System.Xml.Linq.XNodeDocumentOrderComparer` that can compare the relative position of two nodes.</returns>
  public static XNodeDocumentOrderComparer DocumentOrderComparer { get; }

  /// <summary>Gets a comparer that can compare two nodes for value equality.</summary>
  /// <returns>A `System.Xml.Linq.XNodeEqualityComparer` that can compare two nodes for value equality.</returns>
  public static XNodeEqualityComparer EqualityComparer { get; }

  /// <summary>Gets the next sibling node of this node.</summary>
  /// <returns>The `System.Xml.Linq.XNode` that contains the next sibling node.</returns>
  public XNode NextNode { get; }

  /// <summary>Gets the previous sibling node of this node.</summary>
  /// <returns>The `System.Xml.Linq.XNode` that contains the previous sibling node.</returns>
  public XNode PreviousNode { get; }

  /// <summary>Adds the specified content immediately after this node.</summary>
  /// <param name="content">A content object that contains simple content or a collection of content objects to be added after this node.</param>
  /// <exception cref="T:System.InvalidOperationException">The parent is `null`.</exception>
  public void AddAfterSelf(object content);

  /// <summary>Adds the specified content immediately after this node.</summary>
  /// <param name="content">A parameter list of content objects.</param>
  /// <exception cref="T:System.InvalidOperationException">The parent is `null`.</exception>
  public void AddAfterSelf(params object[] content);

  /// <summary>Adds the specified content immediately before this node.</summary>
  /// <param name="content">A content object that contains simple content or a collection of content objects to be added before this node.</param>
  /// <exception cref="T:System.InvalidOperationException">The parent is `null`.</exception>
  public void AddBeforeSelf(object content);

  /// <summary>Adds the specified content immediately before this node.</summary>
  /// <param name="content">A parameter list of content objects.</param>
  /// <exception cref="T:System.InvalidOperationException">The parent is `null`.</exception>
  public void AddBeforeSelf(params object[] content);

  /// <summary>Returns a collection of the ancestor elements of this node.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of the ancestor elements of this node.</returns>
  public IEnumerable<XElement> Ancestors();

  /// <summary>Returns a filtered collection of the ancestor elements of this node. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of the ancestor elements of this node. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection. The nodes in the returned collection are in reverse document order. This method uses deferred execution.</returns>
  public IEnumerable<XElement> Ancestors(XName name);

  /// <summary>Compares two nodes to determine their relative XML document order.</summary>
  /// <param name="n1">First `System.Xml.Linq.XNode` to compare.</param>
  /// <param name="n2">Second `System.Xml.Linq.XNode` to compare.</param>
  /// <exception cref="T:System.InvalidOperationException">The two nodes do not share a common ancestor.</exception>
  /// <returns>An `int` containing 0 if the nodes are equal; -1 if `n1` is before `n2`; 1 if `n1` is after `n2`.</returns>
  public static int CompareDocumentOrder(XNode n1, XNode n2);

  /// <summary>Creates an `System.Xml.XmlReader` for this node.</summary>
  /// <returns>An `System.Xml.XmlReader` that can be used to read this node and its descendants.</returns>
  public XmlReader CreateReader();

  /// <summary>Creates an `System.Xml.XmlReader` with the options specified by the `readerOptions` parameter.</summary>
  /// <param name="readerOptions">A `System.Xml.Linq.ReaderOptions` object that specifies whether to omit duplicate namespaces.</param>
  /// <returns>An `System.Xml.XmlReader` object.</returns>
  public XmlReader CreateReader(ReaderOptions readerOptions);

  /// <summary>Compares the values of two nodes, including the values of all descendant nodes.</summary>
  /// <param name="n1">The first `System.Xml.Linq.XNode` to compare.</param>
  /// <param name="n2">The second `System.Xml.Linq.XNode` to compare.</param>
  /// <returns>`true` if the nodes are equal; otherwise `false`.</returns>
  public static bool DeepEquals(XNode n1, XNode n2);

  /// <summary>Returns a collection of the sibling elements after this node, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of the sibling elements after this node, in document order.</returns>
  public IEnumerable<XElement> ElementsAfterSelf();

  /// <summary>Returns a filtered collection of the sibling elements after this node, in document order. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of the sibling elements after this node, in document order. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public IEnumerable<XElement> ElementsAfterSelf(XName name);

  /// <summary>Returns a collection of the sibling elements before this node, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of the sibling elements before this node, in document order.</returns>
  public IEnumerable<XElement> ElementsBeforeSelf();

  /// <summary>Returns a filtered collection of the sibling elements before this node, in document order. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of the sibling elements before this node, in document order. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public IEnumerable<XElement> ElementsBeforeSelf(XName name);

  /// <summary>Determines if the current node appears after a specified node in terms of document order.</summary>
  /// <param name="node">The `System.Xml.Linq.XNode` to compare for document order.</param>
  /// <returns>`true` if this node appears after the specified node; otherwise `false`.</returns>
  public bool IsAfter(XNode node);

  /// <summary>Determines if the current node appears before a specified node in terms of document order.</summary>
  /// <param name="node">The `System.Xml.Linq.XNode` to compare for document order.</param>
  /// <returns>`true` if this node appears before the specified node; otherwise `false`.</returns>
  public bool IsBefore(XNode node);

  /// <summary>Returns a collection of the sibling nodes after this node, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` of the sibling nodes after this node, in document order.</returns>
  public IEnumerable<XNode> NodesAfterSelf();

  /// <summary>Returns a collection of the sibling nodes before this node, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` of the sibling nodes before this node, in document order.</returns>
  public IEnumerable<XNode> NodesBeforeSelf();

  /// <summary>Creates an `System.Xml.Linq.XNode` from an `System.Xml.XmlReader`.</summary>
  /// <param name="reader">An `System.Xml.XmlReader` positioned at the node to read into this `System.Xml.Linq.XNode`.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on a recognized node type.</exception>
  /// <exception cref="T:System.Xml.XmlException">The underlying `System.Xml.XmlReader` throws an exception.</exception>
  /// <returns>An `System.Xml.Linq.XNode` that contains the node and its descendant nodes that were read from the reader. The runtime type of the node is determined by the node type (`System.Xml.Linq.XObject.NodeType`) of the first node encountered in the reader.</returns>
  public static XNode ReadFrom(XmlReader reader);

  /// <summary>Creates an `System.Xml.Linq.XNode` from an `System.Xml.XmlReader`. The runtime type of the node is determined by the `System.Xml.Linq.XObject.NodeType` of the first node encountered in the reader.</summary>
  /// <param name="reader">A reader positioned at the node to read into this `System.Xml.Linq.XNode`.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.Xml.XmlReader` is not positioned on a recognized node type.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An XNode that contains the nodes read from the reader.</returns>
  public static Task<XNode> ReadFromAsync(XmlReader reader, CancellationToken cancellationToken);

  /// <summary>Removes this node from its parent.</summary>
  /// <exception cref="T:System.InvalidOperationException">The parent is `null`.</exception>
  public void Remove();

  /// <summary>Replaces this node with the specified content.</summary>
  /// <param name="content">Content that replaces this node.</param>
  public void ReplaceWith(object content);

  /// <summary>Replaces this node with the specified content.</summary>
  /// <param name="content">A parameter list of the new content.</param>
  public void ReplaceWith(params object[] content);

  /// <summary>Returns the indented XML for this node.</summary>
  /// <returns>A `System.String` containing the indented XML.</returns>
  public string ToString();

  /// <summary>Returns the XML for this node, optionally disabling formatting.</summary>
  /// <param name="options">A `System.Xml.Linq.SaveOptions` that specifies formatting behavior.</param>
  /// <returns>A `System.String` containing the XML.</returns>
  public string ToString(SaveOptions options);

  /// <summary>Writes this node to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` into which this method will write.</param>
  public void WriteTo(XmlWriter writer);

  /// <summary>Writes the current node to an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The writer to write the current node into.</param>
  /// <param name="cancellationToken">A token that can be used to request cancellation of the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task representing the asynchronous write operation.</returns>
  public Task WriteToAsync(XmlWriter writer, CancellationToken cancellationToken);
}
