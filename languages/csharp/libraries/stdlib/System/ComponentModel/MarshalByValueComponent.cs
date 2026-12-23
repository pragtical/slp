using System.ComponentModel;

/// <summary>Implements `System.ComponentModel.IComponent` and provides the base implementation for remotable components that are marshaled by value (a copy of the serialized object is passed).</summary>
public class MarshalByValueComponent {

  /// <summary>Gets the container for the component.</summary>
  /// <returns>An object implementing the `System.ComponentModel.IContainer` interface that represents the component's container, or `null` if the component does not have a site.</returns>
  public IContainer Container { get; }

  /// <summary>Gets a value indicating whether the component is currently in design mode.</summary>
  /// <returns>`true` if the component is in design mode; otherwise, `false`.</returns>
  public bool DesignMode { get; }

  /// <summary>Gets or sets the site of the component.</summary>
  /// <returns>An object implementing the `System.ComponentModel.ISite` interface that represents the site of the component.</returns>
  public ISite Site { get; set; }

  /// <summary>Adds an event handler to listen to the `System.ComponentModel.MarshalByValueComponent.Disposed` event on the component.</summary>
  public event EventHandler Disposed;

  /// <summary>Initializes a new instance of the `System.ComponentModel.MarshalByValueComponent` class.</summary>
  public MarshalByValueComponent();

  /// <summary>Releases all resources used by the `System.ComponentModel.MarshalByValueComponent`.</summary>
  public void Dispose();

  /// <summary>Gets the implementer of the `System.IServiceProvider`.</summary>
  /// <param name="service">A `System.Type` that represents the type of service you want.</param>
  /// <returns>An `System.Object` that represents the implementer of the `System.IServiceProvider`.</returns>
  public object GetService(Type service);

  /// <summary>Returns a `System.String` containing the name of the `System.ComponentModel.Component`, if any. This method should not be overridden.</summary>
  /// <returns>A `System.String` containing the name of the `System.ComponentModel.Component`, if any. `null` if the `System.ComponentModel.Component` is unnamed.</returns>
  public string ToString();
}
