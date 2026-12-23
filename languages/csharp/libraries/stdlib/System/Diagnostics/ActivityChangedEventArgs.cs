using System.Diagnostics;

/// <summary>Provides data for the `System.Diagnostics.Activity.CurrentChanged` event.</summary>
public struct ActivityChangedEventArgs {

  /// <summary>Gets the `System.Diagnostics.Activity` object before the event.</summary>
  public Activity Previous { get; set; }

  /// <summary>Gets the `System.Diagnostics.Activity` object after the event.</summary>
  public Activity Current { get; set; }
}
