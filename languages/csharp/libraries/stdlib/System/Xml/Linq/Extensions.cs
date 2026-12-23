using System.Xml.Linq;

/// <summary>Contains the LINQ to XML extension methods.</summary>
public class Extensions {

  /// <summary>Returns a collection of elements that contains every element in the source collection, and the ancestors of every element in the source collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains every element in the source collection, and the ancestors of every element in the source collection.</returns>
  public static IEnumerable<XElement> AncestorsAndSelf(IEnumerable<XElement> source);

  /// <summary>Returns a filtered collection of elements that contains every element in the source collection, and the ancestors of every element in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the source collection.</param>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains every element in the source collection, and the ancestors of every element in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public static IEnumerable<XElement> AncestorsAndSelf(IEnumerable<XElement> source, XName name);

  /// <summary>Returns a collection of elements that contains the ancestors of every node in the source collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the ancestors of every node in the source collection.</returns>
  public static IEnumerable<XElement> Ancestors<T>(IEnumerable<T> source);

  /// <summary>Returns a filtered collection of elements that contains the ancestors of every node in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` that contains the source collection.</param>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the ancestors of every node in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public static IEnumerable<XElement> Ancestors<T>(IEnumerable<T> source, XName name);

  /// <summary>Returns a collection of the attributes of every element in the source collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XAttribute` that contains the attributes of every element in the source collection.</returns>
  public static IEnumerable<XAttribute> Attributes(IEnumerable<XElement> source);

  /// <summary>Returns a filtered collection of the attributes of every element in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the source collection.</param>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XAttribute` that contains a filtered collection of the attributes of every element in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public static IEnumerable<XAttribute> Attributes(IEnumerable<XElement> source, XName name);

  /// <summary>Returns a collection of nodes that contains every element in the source collection, and the descendant nodes of every element in the source collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` that contains every element in the source collection, and the descendant nodes of every element in the source collection.</returns>
  public static IEnumerable<XNode> DescendantNodesAndSelf(IEnumerable<XElement> source);

  /// <summary>Returns a collection of the descendant nodes of every document and element in the source collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XContainer` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` of the descendant nodes of every document and element in the source collection.</returns>
  public static IEnumerable<XNode> DescendantNodes<T>(IEnumerable<T> source);

  /// <summary>Returns a collection of elements that contains every element in the source collection, and the descendent elements of every element in the source collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains every element in the source collection, and the descendent elements of every element in the source collection.</returns>
  public static IEnumerable<XElement> DescendantsAndSelf(IEnumerable<XElement> source);

  /// <summary>Returns a filtered collection of elements that contains every element in the source collection, and the descendents of every element in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the source collection.</param>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains every element in the source collection, and the descendents of every element in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public static IEnumerable<XElement> DescendantsAndSelf(IEnumerable<XElement> source, XName name);

  /// <summary>Returns a collection of elements that contains the descendant elements of every element and document in the source collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XContainer` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the descendant elements of every element and document in the source collection.</returns>
  public static IEnumerable<XElement> Descendants<T>(IEnumerable<T> source);

  /// <summary>Returns a filtered collection of elements that contains the descendant elements of every element and document in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XContainer` that contains the source collection.</param>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the descendant elements of every element and document in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public static IEnumerable<XElement> Descendants<T>(IEnumerable<T> source, XName name);

  /// <summary>Returns a collection of the child elements of every element and document in the source collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of the child elements of every element or document in the source collection.</returns>
  public static IEnumerable<XElement> Elements<T>(IEnumerable<T> source);

  /// <summary>Returns a filtered collection of the child elements of every element and document in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` that contains the source collection.</param>
  /// <param name="name">The `System.Xml.Linq.XName` to match.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XElement` of the child elements of every element and document in the source collection. Only elements that have a matching `System.Xml.Linq.XName` are included in the collection.</returns>
  public static IEnumerable<XElement> Elements<T>(IEnumerable<T> source, XName name);

  /// <summary>Returns a collection of nodes that contains all nodes in the source collection, sorted in document order.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` that contains all nodes in the source collection, sorted in document order.</returns>
  public static IEnumerable<T> InDocumentOrder<T>(IEnumerable<T> source);

  /// <summary>Returns a collection of the child nodes of every document and element in the source collection.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` that contains the source collection.</param>
  /// <returns>An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` of the child nodes of every document and element in the source collection.</returns>
  public static IEnumerable<XNode> Nodes<T>(IEnumerable<T> source);

  /// <summary>Removes every attribute in the source collection from its parent element.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XAttribute` that contains the source collection.</param>
  public static void Remove(IEnumerable<XAttribute> source);

  /// <summary>Removes every node in the source collection from its parent node.</summary>
  /// <param name="source">An `System.Collections.Generic.IEnumerable` of `System.Xml.Linq.XNode` that contains the source collection.</param>
  public static void Remove<T>(IEnumerable<T> source);
}
