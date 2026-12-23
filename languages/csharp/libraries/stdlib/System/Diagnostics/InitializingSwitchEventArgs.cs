using System.Diagnostics;

/// <summary>Provides data for the `System.Diagnostics.Switch.Initializing` event.</summary>
public class InitializingSwitchEventArgs : EventArgs {

  /// <summary>Gets the `System.Diagnostics.InitializingSwitchEventArgs.Switch` that is being initialized.</summary>
  public Switch Switch { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.InitializingSwitchEventArgs` class.</summary>
  /// <param name="switch">The switch that is being initialized.</param>
  public InitializingSwitchEventArgs(Switch switch);
}
