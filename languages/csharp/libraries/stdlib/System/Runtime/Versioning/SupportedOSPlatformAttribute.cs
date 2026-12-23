using System.Runtime.Versioning;

/// <summary>Indicates that an API is supported for a specified platform or operating system. If a version is specified, the API cannot be called from an earlier version. Multiple attributes can be applied to indicate support on multiple operating systems.</summary>
public class SupportedOSPlatformAttribute : OSPlatformAttribute {

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.SupportedOSPlatformAttribute` attribute class for the specified supported OS platform.</summary>
  /// <param name="platformName">The supported OS platform name, optionally including a version.</param>
  public SupportedOSPlatformAttribute(string platformName);
}
