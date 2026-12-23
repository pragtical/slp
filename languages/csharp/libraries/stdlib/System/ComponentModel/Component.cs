using System.ComponentModel;

/// <summary>Provides the base implementation for the `System.ComponentModel.IComponent` interface and enables object sharing between applications.</summary>
public class Component : MarshalByRefObject {

  /// <summary>Gets the `System.ComponentModel.IContainer` that contains the `System.ComponentModel.Component`.</summary>
  /// <returns>The `System.ComponentModel.IContainer` that contains the `System.ComponentModel.Component`, if any, or `null` if the `System.ComponentModel.Component` is not encapsulated in an `System.ComponentModel.IContainer`.</returns>
  public IContainer Container { get; }

  /// <summary>Gets or sets the `System.ComponentModel.ISite` of the `System.ComponentModel.Component`.</summary>
  /// <returns>The `System.ComponentModel.ISite` associated with the `System.ComponentModel.Component`, or `null` if the `System.ComponentModel.Component` is not encapsulated in an `System.ComponentModel.IContainer`, the `System.ComponentModel.Component` does not have an `System.ComponentModel.ISite` associated with it, or the `System.ComponentModel.Component` is removed from its `System.ComponentModel.IContainer`.</returns>
  public ISite Site { get; set; }

  /// <summary>Occurs when the component is disposed by a call to the `System.ComponentModel.Component.Dispose` method.</summary>
  public event EventHandler Disposed;

  /// <summary>Initializes a new instance of the `System.ComponentModel.Component` class.</summary>
  public Component();

  /// <summary>Releases all resources used by the `System.ComponentModel.Component`.</summary>
  public void Dispose();

  /// <summary>Returns a `System.String` containing the name of the `System.ComponentModel.Component`, if any. This method should not be overridden.</summary>
  /// <returns>A `System.String` containing the name of the `System.ComponentModel.Component`, if any, or `null` if the `System.ComponentModel.Component` is unnamed.</returns>
  public string ToString();
}
