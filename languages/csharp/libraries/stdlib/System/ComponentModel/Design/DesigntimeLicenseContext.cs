using System.ComponentModel.Design;

/// <summary>Represents a design-time license context that can support a license provider at design time.</summary>
public class DesigntimeLicenseContext : LicenseContext {

  /// <summary>Gets the license usage mode.</summary>
  /// <returns>A `System.ComponentModel.LicenseUsageMode` indicating the licensing mode for the context.</returns>
  public LicenseUsageMode UsageMode { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.DesigntimeLicenseContext` class.</summary>
  public DesigntimeLicenseContext();

  /// <summary>Gets a saved license key.</summary>
  /// <param name="type">The type of the license key.</param>
  /// <param name="resourceAssembly">The assembly to get the key from.</param>
  /// <returns>The saved license key that matches the specified type.</returns>
  public string GetSavedLicenseKey(Type type, Assembly resourceAssembly);

  /// <summary>Sets a saved license key.</summary>
  /// <param name="type">The type of the license key.</param>
  /// <param name="key">The license key.</param>
  public void SetSavedLicenseKey(Type type, string key);
}
