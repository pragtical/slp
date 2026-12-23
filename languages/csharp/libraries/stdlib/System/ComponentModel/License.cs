using System.ComponentModel;

/// <summary>Provides the `abstract` base class for all licenses. A license is granted to a specific instance of a component.</summary>
public class License {

  /// <summary>When overridden in a derived class, gets the license key granted to this component.</summary>
  /// <returns>A license key granted to this component.</returns>
  public string LicenseKey { get; }

  /// <summary>When overridden in a derived class, disposes of the resources used by the license.</summary>
  public void Dispose();
}
