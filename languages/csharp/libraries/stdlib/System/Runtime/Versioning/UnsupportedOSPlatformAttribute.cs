using System.Runtime.Versioning;

/// <summary>Marks APIs that were removed or are unsupported in a given operating system version.</summary>
public class UnsupportedOSPlatformAttribute : OSPlatformAttribute {

  /// <summary>Gets the optional additional message provided for the attribute.</summary>
  /// <returns>A string that represents the message, or `null` if there is none.</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.UnsupportedOSPlatformAttribute` attribute class for the specified unsupported OS platform.</summary>
  /// <param name="platformName">The unsupported OS platform name, optionally including a version.</param>
  public UnsupportedOSPlatformAttribute(string platformName);

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.UnsupportedOSPlatformAttribute` attribute class for the specified unsupported OS platform with an additional message.</summary>
  /// <param name="platformName">The unsupported OS platform name, optionally including a version.</param>
  /// <param name="message">Additional message that mostly suggests a replacement for the unsupported API.</param>
  public UnsupportedOSPlatformAttribute(string platformName, string message);
}
