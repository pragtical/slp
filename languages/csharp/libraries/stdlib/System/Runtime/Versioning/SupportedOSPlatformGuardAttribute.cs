using System.Runtime.Versioning;

/// <summary>Annotates a custom guard field, property or method with a supported platform name and optional version. Multiple attributes can be applied to indicate guard for multiple supported platforms.</summary>
public class SupportedOSPlatformGuardAttribute : OSPlatformAttribute {

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.SupportedOSPlatformGuardAttribute` attribute class for the specified supported OS platform.</summary>
  /// <param name="platformName">The supported OS platform name the attributed member would guard, optionally including a version.</param>
  public SupportedOSPlatformGuardAttribute(string platformName);
}
