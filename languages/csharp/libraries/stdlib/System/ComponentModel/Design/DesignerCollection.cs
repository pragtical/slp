using System.ComponentModel.Design;

/// <summary>Represents a collection of designers.</summary>
public class DesignerCollection {

  /// <summary>Gets the number of designers in the collection.</summary>
  /// <returns>The number of designers in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets the designer at the specified index.</summary>
  /// <param name="index">The index of the designer to return.</param>
  /// <returns>The designer at the specified index.</returns>
  public IDesignerHost Item { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.DesignerCollection` class that contains the specified set of designers.</summary>
  /// <param name="designers">A list that contains the collection of designers to add.</param>
  public DesignerCollection(IList designers);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.DesignerCollection` class that contains the specified designers.</summary>
  /// <param name="designers">An array of `System.ComponentModel.Design.IDesignerHost` objects to store.</param>
  public DesignerCollection(IDesignerHost[] designers);

  /// <summary>Gets a new enumerator for this collection.</summary>
  /// <returns>An `System.Collections.IEnumerator` that enumerates the collection.</returns>
  public IEnumerator GetEnumerator();
}
