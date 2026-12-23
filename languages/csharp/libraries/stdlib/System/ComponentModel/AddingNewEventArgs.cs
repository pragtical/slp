using System.ComponentModel;

/// <summary>Provides data for the `System.Windows.Forms.BindingSource.AddingNew` event.</summary>
public class AddingNewEventArgs : EventArgs {

  /// <summary>Gets or sets the object to be added to the binding list.</summary>
  /// <returns>The `System.Object` to be added as a new item to the associated collection.</returns>
  public object NewObject { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.AddingNewEventArgs` class using no parameters.</summary>
  public AddingNewEventArgs();

  /// <summary>Initializes a new instance of the `System.ComponentModel.AddingNewEventArgs` class using the specified object as the new item.</summary>
  /// <param name="newObject">An `System.Object` to use as the new item value.</param>
  public AddingNewEventArgs(object newObject);
}
