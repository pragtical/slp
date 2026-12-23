using System.Xml.Linq;

/// <summary>Represents a node that can contain other nodes.</summary>
public class XContainer : XNode {

  /// <summary>Gets the first child node of this node.</summary>
  /// <returns>An `System.Xml.Linq.XNode` containing the first child node of the `System.Xml.Linq.XContainer`.</returns>
  public XNode FirstNode { get; }

  /// <summary>Gets the last child node of this node.</summary>
  /// <returns>An `System.Xml.Linq.XNode` containing the last child node of the `System.Xml.Linq.XContainer`.</returns>
  public XNode LastNode { get; }

  /// <summary>Adds the specified content as children of this `System.Xml.Linq.XContainer`.</summary>
  /// <param name="content">A content object containing simple content or a collection of content objects to be added.</param>
  public void Add(object content);

  /// <summary>Adds the specified content as children of this `System.Xml.Linq.XContainer`.</summary>
  /// <param name="content">A parameter list of content objects.</param>
  public void Add(params object[] content);

  /// <summary>Adds the specified content as the first children of this document or element.</summary>
  /// <param name="content">A content object containing simple content or a collection of content objects to be added.</param>
  public void AddFirst(object content);

  /// <summary>Adds the specified content as the first children of this document or element.</summary>
  /// <param name="content">A parameter list of content objects.</param>
  /// <exception cref="T:System.InvalidOperationException">The parent is `null`.</exception>
  public void AddFirst(params object[] content);

  /// <summary>Creates an `System.Xml.XmlWriter` that can be used to add nodes to the `System.Xml.Linq.XContainer`.</summary>
  /// <returns>An `System.Xml.XmlWriter` that is ready to have content written to it.</returns>
  public XmlWriter CreateWriter();

  /// <summary>Returns a collection of the descendant nodes for this document or element, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` containing the descendant nodes of the `System.Xml.Linq.XContainer`, in document order.</returns>
  public IEnumerable<XNode> DescendantNodes();

  /// <summary>Returns a collection of the descendant elements for this document or element, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` containing the descendant elements of the `System.Xml.Linq.XContainer`.</returns>
  public IEnumerable<XElement> Descendants();

  /// <summary>Returns a filtered collection of the descendant elements for this document or element, in document order. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` containing the descendant elements of the `System.Xml.Linq.XContainer` that match the specified `System.Xml.Linq.XName`.</returns>
  public IEnumerable<XElement> Descendants(XName name);

  /// <summary>Gets the first (in document order) child element with the specified `System.Xml.Linq.XName`.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>A `System.Xml.Linq.XElement` that matches the specified `System.Xml.Linq.XName`, or `null`.</returns>
  public XElement Element(XName name);

  /// <summary>Returns a collection of the child elements of this element or document, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` containing the child elements of this `System.Xml.Linq.XContainer`, in document order.</returns>
  public IEnumerable<XElement> Elements();

  /// <summary>Returns a filtered collection of the child elements of this element or document, in document order. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` containing the children of the `System.Xml.Linq.XContainer` that have a matching `System.Xml.Linq.XName`, in document order.</returns>
  public IEnumerable<XElement> Elements(XName name);

  /// <summary>Returns a collection of the child nodes of this element or document, in document order.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` containing the contents of this `System.Xml.Linq.XContainer`, in document order.</returns>
  public IEnumerable<XNode> Nodes();

  /// <summary>Removes the child nodes from this document or element.</summary>
  public void RemoveNodes();

  /// <summary>Replaces the children nodes of this document or element with the specified content.</summary>
  /// <param name="content">A content object containing simple content or a collection of content objects that replace the children nodes.</param>
  public void ReplaceNodes(object content);

  /// <summary>Replaces the children nodes of this document or element with the specified content.</summary>
  /// <param name="content">A parameter list of content objects.</param>
  public void ReplaceNodes(params object[] content);
}
