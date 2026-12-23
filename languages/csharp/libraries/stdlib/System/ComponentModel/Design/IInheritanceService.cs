using System.ComponentModel.Design;

/// <summary>Provides methods for identifying the components of a component.</summary>
public interface IInheritanceService {

  /// <summary>Searches the specified component for fields that implement the `System.ComponentModel.IComponent` interface and adds each to the specified container, storing the inheritance level of each which can be retrieved using the `System.ComponentModel.Design.IInheritanceService.GetInheritanceAttribute(System.ComponentModel.IComponent)` method.</summary>
  /// <param name="component">The `System.ComponentModel.IComponent` to search. Searching begins with this component.</param>
  /// <param name="container">The `System.ComponentModel.IContainer` to add components to.</param>
  public void AddInheritedComponents(IComponent component, IContainer container);

  /// <summary>Gets the inheritance attribute for the specified component.</summary>
  /// <param name="component">The `System.ComponentModel.IComponent` for which to retrieve the inheritance attribute.</param>
  /// <returns>An instance of `System.ComponentModel.InheritanceAttribute` that describes the level of inheritance of the specified component.</returns>
  public InheritanceAttribute GetInheritanceAttribute(IComponent component);
}
