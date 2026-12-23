using System.Runtime.CompilerServices;

/// <summary>Indicates that compiler support for a particular feature is required for the location where this attribute is applied.</summary>
public class CompilerFeatureRequiredAttribute : Attribute {

  /// <summary>The `System.Runtime.CompilerServices.CompilerFeatureRequiredAttribute.FeatureName` used for the ref structs C# feature.</summary>
  public const string RefStructs;

  /// <summary>The `System.Runtime.CompilerServices.CompilerFeatureRequiredAttribute.FeatureName` used for the required members C# feature.</summary>
  public const string RequiredMembers;

  /// <summary>The name of the compiler feature.</summary>
  public string FeatureName { get; }

  /// <summary>Gets a value that indicates whether the compiler can choose to allow access to the location where this attribute is applied if it does not understand `System.Runtime.CompilerServices.CompilerFeatureRequiredAttribute.FeatureName`.</summary>
  /// <returns>`true` to let the compiler choose to allow access to the location where this attribute is applied if it does not understand `System.Runtime.CompilerServices.CompilerFeatureRequiredAttribute.FeatureName`; otherwise, `false`.</returns>
  public bool IsOptional { get; set; }

  /// <summary>Initializes a `System.Runtime.CompilerServices.CompilerFeatureRequiredAttribute` instance for the passed in compiler feature.</summary>
  /// <param name="featureName">The name of the required compiler feature.</param>
  public CompilerFeatureRequiredAttribute(string featureName);
}
