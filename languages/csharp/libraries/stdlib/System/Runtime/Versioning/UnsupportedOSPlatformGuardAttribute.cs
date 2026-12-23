using System.Runtime.Versioning;

/// <summary>Annotates the custom guard field, property or method with an unsupported platform name and optional version. Multiple attributes can be applied to indicate guard for multiple unsupported platforms.</summary>
public class UnsupportedOSPlatformGuardAttribute : OSPlatformAttribute {

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.UnsupportedOSPlatformGuardAttribute` attribute class for the specified unsupported OS platform.</summary>
  /// <param name="platformName">The unsupported OS platform name the attributed member would guard, optionally including a version.</param>
  public UnsupportedOSPlatformGuardAttribute(string platformName);
}
