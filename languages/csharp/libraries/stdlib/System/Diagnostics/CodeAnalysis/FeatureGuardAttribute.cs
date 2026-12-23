using System.Diagnostics.CodeAnalysis;

/// <summary>Indicates that the specified public static Boolean read-only property guards access to the specified feature.</summary>
public class FeatureGuardAttribute : Attribute {

  /// <summary>The type that represents the feature guarded by the property.</summary>
  public Type FeatureType { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.FeatureGuardAttribute` class with the specified feature type.</summary>
  /// <param name="featureType">The type that represents the feature guarded by the property.</param>
  public FeatureGuardAttribute(Type featureType);
}
