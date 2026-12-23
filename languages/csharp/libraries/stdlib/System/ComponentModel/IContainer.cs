using System.ComponentModel;

/// <summary>Provides functionality for containers. Containers are objects that logically contain zero or more components.</summary>
public interface IContainer {

  /// <summary>Gets all the components in the `System.ComponentModel.IContainer`.</summary>
  /// <returns>A collection of `System.ComponentModel.IComponent` objects that represents all the components in the `System.ComponentModel.IContainer`.</returns>
  public ComponentCollection Components { get; }

  /// <summary>Adds the specified `System.ComponentModel.IComponent` to the `System.ComponentModel.IContainer` at the end of the list.</summary>
  /// <param name="component">The `System.ComponentModel.IComponent` to add.</param>
  public void Add(IComponent component);

  /// <summary>Adds the specified `System.ComponentModel.IComponent` to the `System.ComponentModel.IContainer` at the end of the list, and assigns a name to the component.</summary>
  /// <param name="component">The `System.ComponentModel.IComponent` to add.</param>
  /// <param name="name">The unique, case-insensitive name to assign to the component. -or- `null` that leaves the component unnamed.</param>
  public void Add(IComponent component, string name);

  /// <summary>Removes a component from the `System.ComponentModel.IContainer`.</summary>
  /// <param name="component">The `System.ComponentModel.IComponent` to remove.</param>
  public void Remove(IComponent component);
}
