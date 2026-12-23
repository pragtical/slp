using System.ComponentModel;

/// <summary>Specifies the `System.ComponentModel.LicenseProvider` to use with a class. This class cannot be inherited.</summary>
public class LicenseProviderAttribute : Attribute {

  /// <summary>Specifies the default value, which is no provider. This `static` field is read-only.</summary>
  public static LicenseProviderAttribute Default;

  /// <summary>Gets the license provider that must be used with the associated class.</summary>
  /// <returns>A `System.Type` that represents the type of the license provider. The default value is `null`.</returns>
  public Type LicenseProvider { get; }

  /// <summary>Indicates a unique ID for this attribute type.</summary>
  /// <returns>A unique ID for this attribute type.</returns>
  public object TypeId { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.LicenseProviderAttribute` class without a license provider.</summary>
  public LicenseProviderAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.LicenseProviderAttribute` class with the specified type.</summary>
  /// <param name="typeName">The fully qualified name of the license provider class.</param>
  public LicenseProviderAttribute(string typeName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.LicenseProviderAttribute` class with the specified type of license provider.</summary>
  /// <param name="type">A `System.Type` that represents the type of the license provider class.</param>
  public LicenseProviderAttribute(Type type);

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="value">Another object to compare to.</param>
  /// <returns>`true` if `value` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.LicenseProviderAttribute`.</returns>
  public int GetHashCode();
}
