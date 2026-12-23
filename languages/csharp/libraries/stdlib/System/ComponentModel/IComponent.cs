using System.ComponentModel;

/// <summary>Provides functionality required by all components.</summary>
public interface IComponent {

  /// <summary>Gets or sets the `System.ComponentModel.ISite` associated with the `System.ComponentModel.IComponent`.</summary>
  /// <returns>The `System.ComponentModel.ISite` object associated with the component; or `null`, if the component does not have a site.</returns>
  public ISite Site { get; set; }

  /// <summary>Represents the method that handles the `System.ComponentModel.IComponent.Disposed` event of a component.</summary>
  public event EventHandler Disposed;
}
