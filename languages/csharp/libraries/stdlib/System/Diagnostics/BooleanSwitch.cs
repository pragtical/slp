using System.Diagnostics;

/// <summary>Provides a simple on/off switch that controls debugging and tracing output.</summary>
public class BooleanSwitch : Switch {

  /// <summary>Gets or sets a value indicating whether the switch is enabled or disabled.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the correct permission.</exception>
  /// <returns>`true` if the switch is enabled; otherwise, `false`. The default is `false`.</returns>
  public bool Enabled { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.BooleanSwitch` class with the specified display name and description.</summary>
  /// <param name="displayName">The name to display on a user interface.</param>
  /// <param name="description">The description of the switch.</param>
  public BooleanSwitch(string displayName, string description);

  /// <summary>Initializes a new instance of the `System.Diagnostics.BooleanSwitch` class with the specified display name, description, and default switch value.</summary>
  /// <param name="displayName">The name to display on the user interface.</param>
  /// <param name="description">The description of the switch.</param>
  /// <param name="defaultSwitchValue">The default value of the switch.</param>
  public BooleanSwitch(string displayName, string description, string defaultSwitchValue);
}
