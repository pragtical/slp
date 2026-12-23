using System.ComponentModel;

/// <summary>Provides data for events that can be handled completely in an event handler.</summary>
public class HandledEventArgs : EventArgs {

  /// <summary>Gets or sets a value that indicates whether the event handler has completely handled the event or whether the system should continue its own processing.</summary>
  /// <returns>`true` if the event has been completely handled; otherwise, `false`.</returns>
  public bool Handled { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.HandledEventArgs` class with a default `System.ComponentModel.HandledEventArgs.Handled` property value of `false`.</summary>
  public HandledEventArgs();

  /// <summary>Initializes a new instance of the `System.ComponentModel.HandledEventArgs` class with the specified default value for the `System.ComponentModel.HandledEventArgs.Handled` property.</summary>
  /// <param name="defaultHandledValue">The default value for the `System.ComponentModel.HandledEventArgs.Handled` property.</param>
  public HandledEventArgs(bool defaultHandledValue);
}
