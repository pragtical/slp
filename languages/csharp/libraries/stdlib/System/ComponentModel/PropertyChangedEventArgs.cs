using System.ComponentModel;

/// <summary>Provides data for the `System.ComponentModel.INotifyPropertyChanged.PropertyChanged` event.</summary>
public class PropertyChangedEventArgs : EventArgs {

  /// <summary>Gets the name of the property that changed.</summary>
  /// <returns>The name of the property that changed.</returns>
  public string PropertyName { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.PropertyChangedEventArgs` class.</summary>
  /// <param name="propertyName">The name of the property that changed.</param>
  public PropertyChangedEventArgs(string propertyName);
}
