using System.Diagnostics.CodeAnalysis;

/// <summary>Indicates that the specified public static Boolean read-only property corresponds to the feature switch specified by name.</summary>
public class FeatureSwitchDefinitionAttribute : Attribute {

  /// <summary>The name of the feature switch that provides the value for the specified property.</summary>
  public string SwitchName { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.FeatureSwitchDefinitionAttribute` class with the specified feature switch name.</summary>
  /// <param name="switchName">The name of the feature switch that provides the value for the specified property.</param>
  public FeatureSwitchDefinitionAttribute(string switchName);
}
