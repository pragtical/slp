using System.ComponentModel;

/// <summary>Provides data for the `System.ComponentModel.INotifyPropertyChanging.PropertyChanging` event.</summary>
public class PropertyChangingEventArgs : EventArgs {

  /// <summary>Gets the name of the property whose value is changing.</summary>
  /// <returns>The name of the property whose value is changing.</returns>
  public string PropertyName { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.PropertyChangingEventArgs` class.</summary>
  /// <param name="propertyName">The name of the property whose value is changing.</param>
  public PropertyChangingEventArgs(string propertyName);
}
