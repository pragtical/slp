using System.Runtime.Versioning;

/// <summary>Specifies the operating system that a project targets, for example, Windows or iOS.</summary>
public class TargetPlatformAttribute : OSPlatformAttribute {

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.TargetPlatformAttribute` attribute class for the specified target OS platform.</summary>
  /// <param name="platformName">The target OS platform name.</param>
  public TargetPlatformAttribute(string platformName);
}
