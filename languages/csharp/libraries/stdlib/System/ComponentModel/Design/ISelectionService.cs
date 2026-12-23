using System.ComponentModel.Design;

/// <summary>Provides an interface for a designer to select components.</summary>
public interface ISelectionService {

  /// <summary>Gets the object that is currently the primary selected object.</summary>
  /// <returns>The object that is currently the primary selected object.</returns>
  public object PrimarySelection { get; }

  /// <summary>Gets the count of selected objects.</summary>
  /// <returns>The number of selected objects.</returns>
  public int SelectionCount { get; }

  /// <summary>Occurs when the current selection changes.</summary>
  public event EventHandler SelectionChanged;

  /// <summary>Occurs when the current selection is about to change.</summary>
  public event EventHandler SelectionChanging;

  /// <summary>Gets a value indicating whether the specified component is currently selected.</summary>
  /// <param name="component">The component to test.</param>
  /// <returns>`true` if the component is part of the user's current selection; otherwise, `false`.</returns>
  public bool GetComponentSelected(object component);

  /// <summary>Gets a collection of components that are currently selected.</summary>
  /// <returns>A collection that represents the current set of components that are selected.</returns>
  public ICollection GetSelectedComponents();

  /// <summary>Selects the specified collection of components.</summary>
  /// <param name="components">The collection of components to select.</param>
  public void SetSelectedComponents(ICollection components);

  /// <summary>Selects the components from within the specified collection of components that match the specified selection type.</summary>
  /// <param name="components">The collection of components to select.</param>
  /// <param name="selectionType">A value from the `System.ComponentModel.Design.SelectionTypes` enumeration. The default is `System.ComponentModel.Design.SelectionTypes.Normal`.</param>
  public void SetSelectedComponents(ICollection components, SelectionTypes selectionType);
}
