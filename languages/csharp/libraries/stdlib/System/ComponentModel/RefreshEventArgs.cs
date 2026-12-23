using System.ComponentModel;

/// <summary>Provides data for the `System.ComponentModel.TypeDescriptor.Refreshed` event.</summary>
public class RefreshEventArgs : EventArgs {

  /// <summary>Gets the component that changed its properties, events, or extenders.</summary>
  /// <returns>The component that changed its properties, events, or extenders, or `null` if all components of the same type have changed.</returns>
  public object ComponentChanged { get; }

  /// <summary>Gets the `System.Type` that changed its properties or events.</summary>
  /// <returns>The `System.Type` that changed its properties or events.</returns>
  public Type TypeChanged { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.RefreshEventArgs` class with the component that has changed.</summary>
  /// <param name="componentChanged">The component that changed.</param>
  public RefreshEventArgs(object componentChanged);

  /// <summary>Initializes a new instance of the `System.ComponentModel.RefreshEventArgs` class with the type of component that has changed.</summary>
  /// <param name="typeChanged">The `System.Type` that changed.</param>
  public RefreshEventArgs(Type typeChanged);
}
