using System.Runtime.Versioning;

/// <summary>Base type for all platform-specific API attributes.</summary>
public class OSPlatformAttribute : Attribute {

  /// <summary>Gets the name and optional version of the platform that the attribute applies to.</summary>
  /// <returns>The applicable platform name and optional version.</returns>
  public string PlatformName { get; }
}
