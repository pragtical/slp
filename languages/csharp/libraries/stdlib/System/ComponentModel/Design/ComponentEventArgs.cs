using System.ComponentModel.Design;

/// <summary>Provides data for the `System.ComponentModel.Design.IComponentChangeService.ComponentAdded`, `System.ComponentModel.Design.IComponentChangeService.ComponentAdding`, `System.ComponentModel.Design.IComponentChangeService.ComponentRemoved`, and `System.ComponentModel.Design.IComponentChangeService.ComponentRemoving` events.</summary>
public class ComponentEventArgs : EventArgs {

  /// <summary>Gets the component associated with the event.</summary>
  /// <returns>The component associated with the event.</returns>
  public IComponent Component { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.ComponentEventArgs` class.</summary>
  /// <param name="component">The component that is the source of the event.</param>
  public ComponentEventArgs(IComponent component);
}
