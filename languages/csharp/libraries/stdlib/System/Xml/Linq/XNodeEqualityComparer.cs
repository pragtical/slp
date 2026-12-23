using System.Xml.Linq;

/// <summary>Compares nodes to determine whether they are equal. This class cannot be inherited.</summary>
public class XNodeEqualityComparer {

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XNodeEqualityComparer` class.</summary>
  public XNodeEqualityComparer();

  /// <summary>Compares the values of two nodes.</summary>
  /// <param name="x">The first `System.Xml.Linq.XNode` to compare.</param>
  /// <param name="y">The second `System.Xml.Linq.XNode` to compare.</param>
  /// <returns>A `System.Boolean` indicating if the nodes are equal.</returns>
  public bool Equals(XNode x, XNode y);

  /// <summary>Returns a hash code based on an `System.Xml.Linq.XNode`.</summary>
  /// <param name="obj">The `System.Xml.Linq.XNode` to hash.</param>
  /// <returns>A `System.Int32` that contains a value-based hash code for the node.</returns>
  public int GetHashCode(XNode obj);
}
