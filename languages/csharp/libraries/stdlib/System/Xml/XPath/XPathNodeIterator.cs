using System.Xml.XPath;

/// <summary>Provides an iterator over a selected set of nodes.</summary>
public class XPathNodeIterator {

  /// <summary>Gets the index of the last node in the selected set of nodes.</summary>
  /// <returns>The index of the last node in the selected set of nodes, or 0 if there are no selected nodes.</returns>
  public int Count { get; }

  /// <summary>When overridden in a derived class, gets the `System.Xml.XPath.XPathNavigator` object for this `System.Xml.XPath.XPathNodeIterator`, positioned on the current context node.</summary>
  /// <returns>An `System.Xml.XPath.XPathNavigator` object positioned on the context node from which the node set was selected. The `System.Xml.XPath.XPathNodeIterator.MoveNext` method must be called to move the `System.Xml.XPath.XPathNodeIterator` to the first node in the selected set.</returns>
  public XPathNavigator Current { get; }

  /// <summary>When overridden in a derived class, gets the index of the current position in the selected set of nodes.</summary>
  /// <returns>The index of the current position.</returns>
  public int CurrentPosition { get; }

  /// <summary>When overridden in a derived class, returns a clone of this `System.Xml.XPath.XPathNodeIterator` object.</summary>
  /// <returns>A new `System.Xml.XPath.XPathNodeIterator` object clone of this `System.Xml.XPath.XPathNodeIterator` object.</returns>
  public XPathNodeIterator Clone();

  /// <summary>Returns an `System.Collections.IEnumerator` object to iterate through the selected node set.</summary>
  /// <returns>An `System.Collections.IEnumerator` object to iterate through the selected node set.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>When overridden in a derived class, moves the `System.Xml.XPath.XPathNavigator` object returned by the `System.Xml.XPath.XPathNodeIterator.Current` property to the next node in the selected node set.</summary>
  /// <returns>`true` if the `System.Xml.XPath.XPathNavigator` object moved to the next node; `false` if there are no more selected nodes.</returns>
  public bool MoveNext();
}
