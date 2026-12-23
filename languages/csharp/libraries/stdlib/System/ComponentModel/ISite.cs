using System.ComponentModel;

/// <summary>Provides functionality required by sites.</summary>
public interface ISite {

  /// <summary>Gets the component associated with the `System.ComponentModel.ISite` when implemented by a class.</summary>
  /// <returns>The `System.ComponentModel.IComponent` instance associated with the `System.ComponentModel.ISite`.</returns>
  public IComponent Component { get; }

  /// <summary>Gets the `System.ComponentModel.IContainer` associated with the `System.ComponentModel.ISite` when implemented by a class.</summary>
  /// <returns>The `System.ComponentModel.IContainer` instance associated with the `System.ComponentModel.ISite`.</returns>
  public IContainer Container { get; }

  /// <summary>Determines whether the component is in design mode when implemented by a class.</summary>
  /// <returns>`true` if the component is in design mode; otherwise, `false`.</returns>
  public bool DesignMode { get; }

  /// <summary>Gets or sets the name of the component associated with the `System.ComponentModel.ISite` when implemented by a class.</summary>
  /// <returns>The name of the component associated with the `System.ComponentModel.ISite`; or `null`, if no name is assigned to the component.</returns>
  public string Name { get; set; }
}
