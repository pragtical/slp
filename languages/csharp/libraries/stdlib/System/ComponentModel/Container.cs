using System.ComponentModel;

/// <summary>Encapsulates zero or more components.</summary>
public class Container {

  /// <summary>Gets all the components in the `System.ComponentModel.Container`.</summary>
  /// <returns>A collection that contains the components in the `System.ComponentModel.Container`.</returns>
  public ComponentCollection Components { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Container` class.</summary>
  public Container();

  /// <summary>Adds the specified `System.ComponentModel.Component` to the `System.ComponentModel.Container`. The component is unnamed.</summary>
  /// <param name="component">The component to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  public void Add(IComponent component);

  /// <summary>Adds the specified `System.ComponentModel.Component` to the `System.ComponentModel.Container` and assigns it a name.</summary>
  /// <param name="component">The component to add.</param>
  /// <param name="name">The unique, case-insensitive name to assign to the component. -or- `null`, which leaves the component unnamed.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is not unique.</exception>
  public void Add(IComponent component, string name);

  /// <summary>Releases all resources used by the `System.ComponentModel.Container`.</summary>
  public void Dispose();

  /// <summary>Removes a component from the `System.ComponentModel.Container`.</summary>
  /// <param name="component">The component to remove.</param>
  public void Remove(IComponent component);
}
