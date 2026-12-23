using System.ComponentModel;

/// <summary>Provides a read-only container for a collection of `System.ComponentModel.IComponent` objects.</summary>
public class ComponentCollection : ReadOnlyCollectionBase {

  /// <summary>Gets the `System.ComponentModel.Component` in the collection at the specified collection index.</summary>
  /// <param name="index">The collection index of the `System.ComponentModel.Component` to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">If the specified index is not within the index range of the collection.</exception>
  /// <returns>The `System.ComponentModel.IComponent` at the specified index.</returns>
  public IComponent Item { get; }

  /// <summary>Gets any component in the collection matching the specified name.</summary>
  /// <param name="name">The name of the `System.ComponentModel.IComponent` to get.</param>
  /// <returns>A component with a name matching the name specified by the `name` parameter, or `null` if the named component cannot be found in the collection.</returns>
  public IComponent Item { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ComponentCollection` class using the specified array of components.</summary>
  /// <param name="components">An array of `System.ComponentModel.IComponent` objects to initialize the collection with.</param>
  public ComponentCollection(IComponent[] components);

  /// <summary>Copies the entire collection to an array, starting writing at the specified array index.</summary>
  /// <param name="array">An `System.ComponentModel.IComponent` array to copy the objects in the collection to.</param>
  /// <param name="index">The index of the `array` at which copying to should begin.</param>
  public void CopyTo(IComponent[] array, int index);
}
