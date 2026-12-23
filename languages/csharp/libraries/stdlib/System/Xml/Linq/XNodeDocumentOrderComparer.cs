using System.Xml.Linq;

/// <summary>Contains functionality to compare nodes for their document order. This class cannot be inherited.</summary>
public class XNodeDocumentOrderComparer {

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XNodeDocumentOrderComparer` class.</summary>
  public XNodeDocumentOrderComparer();

  /// <summary>Compares two nodes to determine their relative document order.</summary>
  /// <param name="x">The first `System.Xml.Linq.XNode` to compare.</param>
  /// <param name="y">The second `System.Xml.Linq.XNode` to compare.</param>
  /// <exception cref="T:System.InvalidOperationException">The two nodes do not share a common ancestor.</exception>
  /// <returns>An `System.Int32` that contains 0 if the nodes are equal; -1 if `x` is before `y`; 1 if `x` is after `y`.</returns>
  public int Compare(XNode x, XNode y);
}
