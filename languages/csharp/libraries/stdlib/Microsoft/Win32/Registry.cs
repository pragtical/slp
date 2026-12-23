using Microsoft.Win32;

/// <summary>Provides `Microsoft.Win32.RegistryKey` objects that represent the root keys in the Windows registry, and `static` methods to access key/value pairs.</summary>
public class Registry {

  /// <summary>Defines the types (or classes) of documents and the properties associated with those types. This field reads the Windows registry base key HKEY_CLASSES_ROOT.</summary>
  public static RegistryKey ClassesRoot;

  /// <summary>Contains configuration information pertaining to the hardware that is not specific to the user. This field reads the Windows registry base key HKEY_CURRENT_CONFIG.</summary>
  public static RegistryKey CurrentConfig;

  /// <summary>Contains information about the current user preferences. This field reads the Windows registry base key HKEY_CURRENT_USER.</summary>
  public static RegistryKey CurrentUser;

  /// <summary>Contains the configuration data for the local machine. This field reads the Windows registry base key HKEY_LOCAL_MACHINE.</summary>
  public static RegistryKey LocalMachine;

  /// <summary>Contains performance information for software components. This field reads the Windows registry base key HKEY_PERFORMANCE_DATA.</summary>
  public static RegistryKey PerformanceData;

  /// <summary>Contains information about the default user configuration. This field reads the Windows registry base key HKEY_USERS.</summary>
  public static RegistryKey Users;

  /// <summary>Retrieves the value associated with the specified name, in the specified registry key. If the name is not found in the specified key, returns a default value that you provide, or `null` if the specified key does not exist.</summary>
  /// <param name="keyName">The full registry path of the key, beginning with a valid registry root, such as "HKEY_CURRENT_USER".</param>
  /// <param name="valueName">The name of the name/value pair.</param>
  /// <param name="defaultValue">The value to return if `valueName` does not exist.</param>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read from the registry key.</exception>
  /// <exception cref="T:System.IO.IOException">The `Microsoft.Win32.RegistryKey` that contains the specified value has been marked for deletion.</exception>
  /// <exception cref="T:System.ArgumentException">`keyName` does not begin with a valid registry root.</exception>
  /// <returns>`null` if the subkey specified by `keyName` does not exist; otherwise, the value associated with `valueName`, or `defaultValue` if `valueName` is not found.</returns>
  public static object GetValue(string keyName, string valueName, object defaultValue);

  /// <summary>Sets the specified name/value pair on the specified registry key. If the specified key does not exist, it is created.</summary>
  /// <param name="keyName">The full registry path of the key, beginning with a valid registry root, such as "HKEY_CURRENT_USER".</param>
  /// <param name="valueName">The name of the name/value pair.</param>
  /// <param name="value">The value to be stored.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyName` does not begin with a valid registry root. -or- `keyName` is longer than the maximum length allowed (255 characters).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `Microsoft.Win32.RegistryKey` is read-only, and thus cannot be written to; for example, it is a root-level node.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or modify registry keys.</exception>
  public static void SetValue(string keyName, string valueName, object value);

  /// <summary>Sets the name/value pair on the specified registry key, using the specified registry data type. If the specified key does not exist, it is created.</summary>
  /// <param name="keyName">The full registry path of the key, beginning with a valid registry root, such as "HKEY_CURRENT_USER".</param>
  /// <param name="valueName">The name of the name/value pair.</param>
  /// <param name="value">The value to be stored.</param>
  /// <param name="valueKind">The registry data type to use when storing the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyName` does not begin with a valid registry root. -or- `keyName` is longer than the maximum length allowed (255 characters). -or- The type of `value` did not match the registry data type specified by `valueKind`, therefore the data could not be converted properly.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `Microsoft.Win32.RegistryKey` is read-only, and thus cannot be written to; for example, it is a root-level node, or the key has not been opened with write access.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or modify registry keys.</exception>
  public static void SetValue(string keyName, string valueName, object value, RegistryValueKind valueKind);
}
