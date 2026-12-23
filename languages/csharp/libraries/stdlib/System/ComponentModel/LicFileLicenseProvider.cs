using System.ComponentModel;

/// <summary>Provides an implementation of a `System.ComponentModel.LicenseProvider`. The provider works in a similar fashion to the Microsoft .NET Framework standard licensing model.</summary>
public class LicFileLicenseProvider : LicenseProvider {

  /// <summary>Initializes a new instance of the `System.ComponentModel.LicFileLicenseProvider` class.</summary>
  public LicFileLicenseProvider();

  /// <summary>Returns a license for the instance of the component, if one is available.</summary>
  /// <param name="context">A `System.ComponentModel.LicenseContext` that specifies where you can use the licensed object.</param>
  /// <param name="type">A `System.Type` that represents the component requesting the `System.ComponentModel.License`.</param>
  /// <param name="instance">An object that requests the `System.ComponentModel.License`.</param>
  /// <param name="allowExceptions">`true` if a `System.ComponentModel.LicenseException` should be thrown when a component cannot be granted a license; otherwise, `false`.</param>
  /// <returns>A valid `System.ComponentModel.License`. If this method cannot find a valid `System.ComponentModel.License` or a valid `context` parameter, it returns `null`.</returns>
  public License GetLicense(LicenseContext context, Type type, object instance, bool allowExceptions);
}
