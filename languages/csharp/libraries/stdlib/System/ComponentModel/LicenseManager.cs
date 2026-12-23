using System.ComponentModel;

/// <summary>Provides properties and methods to add a license to a component and to manage a `System.ComponentModel.LicenseProvider`. This class cannot be inherited.</summary>
public class LicenseManager {

  /// <summary>Gets or sets the current `System.ComponentModel.LicenseContext`, which specifies when you can use the licensed object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.ComponentModel.LicenseManager.CurrentContext` property is currently locked and cannot be changed.</exception>
  /// <returns>A `System.ComponentModel.LicenseContext` that specifies when you can use the licensed object.</returns>
  public static LicenseContext CurrentContext { get; set; }

  /// <summary>Gets the `System.ComponentModel.LicenseUsageMode` that specifies when you can use the licensed object for the `System.ComponentModel.LicenseManager.CurrentContext`.</summary>
  /// <returns>One of the `System.ComponentModel.LicenseUsageMode` values, as specified in the `System.ComponentModel.LicenseManager.CurrentContext` property.</returns>
  public static LicenseUsageMode UsageMode { get; }

  /// <summary>Creates an instance of the specified type, given a context in which you can use the licensed instance.</summary>
  /// <param name="type">A `System.Type` that represents the type to create.</param>
  /// <param name="creationContext">A `System.ComponentModel.LicenseContext` that specifies when you can use the licensed instance.</param>
  /// <returns>An instance of the specified type.</returns>
  public static object CreateWithContext(Type type, LicenseContext creationContext);

  /// <summary>Creates an instance of the specified type with the specified arguments, given a context in which you can use the licensed instance.</summary>
  /// <param name="type">A `System.Type` that represents the type to create.</param>
  /// <param name="creationContext">A `System.ComponentModel.LicenseContext` that specifies when you can use the licensed instance.</param>
  /// <param name="args">An array of type `System.Object` that represents the arguments for the type.</param>
  /// <returns>An instance of the specified type with the given array of arguments.</returns>
  public static object CreateWithContext(Type type, LicenseContext creationContext, object[] args);

  /// <summary>Returns whether the given type has a valid license.</summary>
  /// <param name="type">The `System.Type` to find a valid license for.</param>
  /// <returns>`true` if the given type is licensed; otherwise, `false`.</returns>
  public static bool IsLicensed(Type type);

  /// <summary>Determines whether a valid license can be granted for the specified type.</summary>
  /// <param name="type">A `System.Type` that represents the type of object that requests the `System.ComponentModel.License`.</param>
  /// <returns>`true` if a valid license can be granted; otherwise, `false`.</returns>
  public static bool IsValid(Type type);

  /// <summary>Determines whether a valid license can be granted for the specified instance of the type. This method creates a valid `System.ComponentModel.License`.</summary>
  /// <param name="type">A `System.Type` that represents the type of object that requests the license.</param>
  /// <param name="instance">An object of the specified type or a type derived from the specified type.</param>
  /// <param name="license">A `System.ComponentModel.License` that is a valid license, or `null` if a valid license cannot be granted.</param>
  /// <returns>`true` if a valid `System.ComponentModel.License` can be granted; otherwise, `false`.</returns>
  public static bool IsValid(Type type, object instance, out License license);

  /// <summary>Prevents changes being made to the current `System.ComponentModel.LicenseContext` of the given object.</summary>
  /// <param name="contextUser">The object whose current context you want to lock.</param>
  /// <exception cref="T:System.InvalidOperationException">The context is already locked.</exception>
  public static void LockContext(object contextUser);

  /// <summary>Allows changes to be made to the current `System.ComponentModel.LicenseContext` of the given object.</summary>
  /// <param name="contextUser">The object whose current context you want to unlock.</param>
  /// <exception cref="T:System.ArgumentException">`contextUser` represents a different user than the one specified in a previous call to `System.ComponentModel.LicenseManager.LockContext(System.Object)`.</exception>
  public static void UnlockContext(object contextUser);

  /// <summary>Determines whether a license can be granted for the specified type.</summary>
  /// <param name="type">A `System.Type` that represents the type of object that requests the license.</param>
  /// <exception cref="T:System.ComponentModel.LicenseException">A `System.ComponentModel.License` cannot be granted.</exception>
  public static void Validate(Type type);

  /// <summary>Determines whether a license can be granted for the instance of the specified type.</summary>
  /// <param name="type">A `System.Type` that represents the type of object that requests the license.</param>
  /// <param name="instance">An `System.Object` of the specified type or a type derived from the specified type.</param>
  /// <exception cref="T:System.ComponentModel.LicenseException">The type is licensed, but a `System.ComponentModel.License` cannot be granted.</exception>
  /// <returns>A valid `System.ComponentModel.License`.</returns>
  public static License Validate(Type type, object instance);
}
