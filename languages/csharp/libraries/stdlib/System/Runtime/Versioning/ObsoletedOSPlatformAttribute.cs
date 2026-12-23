using System.Runtime.Versioning;

/// <summary>Marks APIs that were obsoleted in a given operating system version.</summary>
public class ObsoletedOSPlatformAttribute : OSPlatformAttribute {

  /// <summary>Gets the optional additional message provided for the attribute.</summary>
  /// <returns>A string that represents the message, or `null` if there is none.</returns>
  public string Message { get; }

  /// <summary>Gets or sets the URL for corresponding documentation.</summary>
  /// <returns>The string that represents a URL to corresponding documentation.</returns>
  public string Url { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.ObsoletedOSPlatformAttribute` class for the specified obsoleted OS platform.</summary>
  /// <param name="platformName">The obsoleted OS platform name, optionally including a version.</param>
  public ObsoletedOSPlatformAttribute(string platformName);

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.ObsoletedOSPlatformAttribute` attribute class for the specified obsoleted OS platform with an additional message.</summary>
  /// <param name="platformName">The obsoleted OS platform name, optionally including a version.</param>
  /// <param name="message">Additional information about the obsoletion, for example, a suggested alternative for the obsoleted API.</param>
  public ObsoletedOSPlatformAttribute(string platformName, string message);
}
