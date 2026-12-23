using System.Diagnostics;

/// <summary>Identifies the level type for a switch.</summary>
public class SwitchLevelAttribute : Attribute {

  /// <summary>Gets or sets the type that determines whether a trace should be written.</summary>
  /// <exception cref="T:System.ArgumentNullException">The set operation failed because the value is `null`.</exception>
  /// <returns>The `System.Type` that determines whether a trace should be written.</returns>
  public Type SwitchLevelType { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.SwitchLevelAttribute` class, specifying the type that determines whether a trace should be written.</summary>
  /// <param name="switchLevelType">The `System.Type` that determines whether a trace should be written.</param>
  public SwitchLevelAttribute(Type switchLevelType);
}
