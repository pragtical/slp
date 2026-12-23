using System.ComponentModel.Design;

/// <summary>Provides the basic framework for building a custom designer.</summary>
public interface IDesigner {

  /// <summary>Gets the base component that this designer is designing.</summary>
  /// <returns>An `System.ComponentModel.IComponent` indicating the base component that this designer is designing.</returns>
  public IComponent Component { get; }

  /// <summary>Gets a collection of the design-time verbs supported by the designer.</summary>
  /// <returns>A `System.ComponentModel.Design.DesignerVerbCollection` that contains the verbs supported by the designer, or `null` if the component has no verbs.</returns>
  public DesignerVerbCollection Verbs { get; }

  /// <summary>Performs the default action for this designer.</summary>
  public void DoDefaultAction();

  /// <summary>Initializes the designer with the specified component.</summary>
  /// <param name="component">The component to associate with this designer.</param>
  public void Initialize(IComponent component);
}
