using System.ComponentModel;

/// <summary>Specifies when you can use a licensed object and provides a way of obtaining additional services needed to support licenses running within its domain.</summary>
public class LicenseContext {

  /// <summary>When overridden in a derived class, gets a value that specifies when you can use a license.</summary>
  /// <returns>One of the `System.ComponentModel.LicenseUsageMode` values that specifies when you can use a license. The default is `System.ComponentModel.LicenseUsageMode.Runtime`.</returns>
  public LicenseUsageMode UsageMode { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.LicenseContext` class.</summary>
  public LicenseContext();

  /// <summary>When overridden in a derived class, returns a saved license key for the specified type, from the specified resource assembly.</summary>
  /// <param name="type">A `System.Type` that represents the type of component.</param>
  /// <param name="resourceAssembly">An `System.Reflection.Assembly` with the license key.</param>
  /// <returns>The `System.ComponentModel.License.LicenseKey` for the specified type. This method returns `null` unless you override it.</returns>
  public string GetSavedLicenseKey(Type type, Assembly resourceAssembly);

  /// <summary>Gets the requested service, if it is available.</summary>
  /// <param name="type">The type of service to retrieve.</param>
  /// <returns>An instance of the service, or `null` if the service cannot be found.</returns>
  public object GetService(Type type);

  /// <summary>When overridden in a derived class, sets a license key for the specified type.</summary>
  /// <param name="type">A `System.Type` that represents the component associated with the license key.</param>
  /// <param name="key">The `System.ComponentModel.License.LicenseKey` to save for the type of component.</param>
  public void SetSavedLicenseKey(Type type, string key);
}
