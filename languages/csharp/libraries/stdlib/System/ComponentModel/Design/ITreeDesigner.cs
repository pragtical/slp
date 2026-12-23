using System.ComponentModel.Design;

/// <summary>Provides support for building a set of related custom designers.</summary>
public interface ITreeDesigner {

  /// <summary>Gets a collection of child designers.</summary>
  /// <returns>An `System.Collections.ICollection`, containing the collection of `System.ComponentModel.Design.IDesigner` child objects of the current designer.</returns>
  public ICollection Children { get; }

  /// <summary>Gets the parent designer.</summary>
  /// <returns>An `System.ComponentModel.Design.IDesigner` representing the parent designer, or `null` if there is no parent.</returns>
  public IDesigner Parent { get; }
}
