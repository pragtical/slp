using Microsoft.Win32;

/// <summary>Represents a key-level node in the Windows registry. This class is a registry encapsulation.</summary>
public class RegistryKey : MarshalByRefObject {

  /// <summary>Gets a `Microsoft.Win32.SafeHandles.SafeRegistryHandle` object that represents the registry key that the current `Microsoft.Win32.RegistryKey` object encapsulates.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The registry key is closed. Closed keys cannot be accessed.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.IO.IOException">A system error occurred, such as deletion of the current key.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read the key.</exception>
  /// <returns>The handle to the registry key.</returns>
  public SafeRegistryHandle Handle { get; }

  /// <summary>Retrieves the name of the key.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` is closed (closed keys cannot be accessed).</exception>
  /// <returns>The absolute (qualified) name of the key.</returns>
  public string Name { get; }

  /// <summary>Retrieves the count of subkeys of the current key.</summary>
  /// <exception cref="T:System.Security.SecurityException">The user does not have read permission for the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.IO.IOException">A system error occurred, for example the current key has been deleted.</exception>
  /// <returns>The number of subkeys of the current key.</returns>
  public int SubKeyCount { get; }

  /// <summary>Retrieves the count of values in the key.</summary>
  /// <exception cref="T:System.Security.SecurityException">The user does not have read permission for the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.IO.IOException">A system error occurred, for example the current key has been deleted.</exception>
  /// <returns>The number of name/value pairs in the key.</returns>
  public int ValueCount { get; }

  /// <summary>Gets the view that was used to create the registry key.</summary>
  /// <returns>The view that was used to create the registry key. -or- `Microsoft.Win32.RegistryView.Default`, if no view was used.</returns>
  public RegistryView View { get; }

  /// <summary>Closes the key and flushes it to disk if its contents have been modified.</summary>
  public void Close();

  /// <summary>Creates a new subkey or opens an existing subkey for write access.</summary>
  /// <param name="subkey">The name or path of the subkey to create or open. This string is not case-sensitive.</param>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or open the registry key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` on which this method is being invoked is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `Microsoft.Win32.RegistryKey` cannot be written to; for example, it was not opened as a writable key , or the user does not have the necessary access rights.</exception>
  /// <exception cref="T:System.IO.IOException">The nesting level exceeds 510. -or- A system error occurred, such as deletion of the key, or an attempt to create a key in the `Microsoft.Win32.Registry.LocalMachine` root.</exception>
  /// <returns>The newly created subkey, or `null` if the operation failed. If a zero-length string is specified for `subkey`, the current `Microsoft.Win32.RegistryKey` object is returned.</returns>
  public RegistryKey CreateSubKey(string subkey);

  /// <summary>Creates a new subkey or opens an existing subkey for write access, using the specified permission check option.</summary>
  /// <param name="subkey">The name or path of the subkey to create or open. This string is not case-sensitive.</param>
  /// <param name="permissionCheck">One of the enumeration values that specifies whether the key is opened for read or read/write access.</param>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or open the registry key.</exception>
  /// <exception cref="T:System.ArgumentException">`permissionCheck` contains an invalid value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` on which this method is being invoked is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `Microsoft.Win32.RegistryKey` cannot be written to; for example, it was not opened as a writable key, or the user does not have the necessary access rights.</exception>
  /// <exception cref="T:System.IO.IOException">The nesting level exceeds 510. -or- A system error occurred, such as deletion of the key, or an attempt to create a key in the `Microsoft.Win32.Registry.LocalMachine` root.</exception>
  /// <returns>The newly created subkey, or `null` if the operation failed. If a zero-length string is specified for `subkey`, the current `Microsoft.Win32.RegistryKey` object is returned.</returns>
  public RegistryKey CreateSubKey(string subkey, RegistryKeyPermissionCheck permissionCheck);

  /// <summary>Creates a subkey or opens a subkey for write access, using the specified permission check and registry options.</summary>
  /// <param name="subkey">The name or path of the subkey to create or open.</param>
  /// <param name="permissionCheck">One of the enumeration values that specifies whether the key is opened for read or read/write access.</param>
  /// <param name="registryOptions">The registry option to use; for example, that creates a volatile key.</param>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current `Microsoft.Win32.RegistryKey` object is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The current `Microsoft.Win32.RegistryKey` object cannot be written to; for example, it was not opened as a writable key, or the user does not have the required access rights.</exception>
  /// <exception cref="T:System.IO.IOException">The nesting level exceeds 510. -or- A system error occurred, such as deletion of the key or an attempt to create a key in the `Microsoft.Win32.Registry.LocalMachine` root.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or open the registry key.</exception>
  /// <returns>The newly created subkey, or `null` if the operation failed.</returns>
  public RegistryKey CreateSubKey(string subkey, RegistryKeyPermissionCheck permissionCheck, RegistryOptions registryOptions);

  /// <summary>Creates a subkey or opens a subkey for write access, using the specified permission check option, registry option, and registry security.</summary>
  /// <param name="subkey">The name or path of the subkey to create or open.</param>
  /// <param name="permissionCheck">One of the enumeration values that specifies whether the key is opened for read or read/write access.</param>
  /// <param name="registryOptions">The registry option to use.</param>
  /// <param name="registrySecurity">The access control security for the new subkey.</param>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current `Microsoft.Win32.RegistryKey` object is closed. Closed keys cannot be accessed.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The current `Microsoft.Win32.RegistryKey` object cannot be written to; for example, it was not opened as a writable key, or the user does not have the required access rights.</exception>
  /// <exception cref="T:System.IO.IOException">The nesting level exceeds 510. -or- A system error occurred, such as deletion of the key or an attempt to create a key in the `Microsoft.Win32.Registry.LocalMachine` root.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or open the registry key.</exception>
  /// <returns>The newly created subkey, or `null` if the operation failed.</returns>
  public RegistryKey CreateSubKey(string subkey, RegistryKeyPermissionCheck permissionCheck, RegistryOptions registryOptions, RegistrySecurity registrySecurity);

  /// <summary>Creates a new subkey or opens an existing subkey for write access, using the specified permission check option and registry security.</summary>
  /// <param name="subkey">The name or path of the subkey to create or open. This string is not case-sensitive.</param>
  /// <param name="permissionCheck">One of the enumeration values that specifies whether the key is opened for read or read/write access.</param>
  /// <param name="registrySecurity">The access control security for the new key.</param>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or open the registry key.</exception>
  /// <exception cref="T:System.ArgumentException">`permissionCheck` contains an invalid value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` on which this method is being invoked is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The current `Microsoft.Win32.RegistryKey` cannot be written to; for example, it was not opened as a writable key, or the user does not have the necessary access rights.</exception>
  /// <exception cref="T:System.IO.IOException">The nesting level exceeds 510. -or- A system error occurred, such as deletion of the key, or an attempt to create a key in the `Microsoft.Win32.Registry.LocalMachine` root.</exception>
  /// <returns>The newly created subkey, or `null` if the operation failed. If a zero-length string is specified for `subkey`, the current `Microsoft.Win32.RegistryKey` object is returned.</returns>
  public RegistryKey CreateSubKey(string subkey, RegistryKeyPermissionCheck permissionCheck, RegistrySecurity registrySecurity);

  /// <summary>Creates a new subkey or opens an existing subkey with the specified access. Available starting with .NET Framework 4.6.</summary>
  /// <param name="subkey">The name or path of the subkey to create or open. This string is not case-sensitive.</param>
  /// <param name="writable">`true` to indicate the new subkey is writable; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or open the registry key.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The current `Microsoft.Win32.RegistryKey` cannot be written to; for example, it was not opened as a writable key, or the user does not have the necessary access rights.</exception>
  /// <exception cref="T:System.IO.IOException">The nesting level exceeds 510. -or- A system error occurred, such as deletion of the key, or an attempt to create a key in the `Microsoft.Win32.Registry.LocalMachine` root.</exception>
  /// <returns>The newly created subkey, or `null` if the operation failed. If a zero-length string is specified for `subkey`, the current `Microsoft.Win32.RegistryKey` object is returned.</returns>
  public RegistryKey CreateSubKey(string subkey, bool writable);

  /// <summary>Creates a new subkey or opens an existing subkey with the specified access. Available starting with .NET Framework 4.6.</summary>
  /// <param name="subkey">The name or path of the subkey to create or open. This string is not case-sensitive.</param>
  /// <param name="writable">`true` to indicate the new subkey is writable; otherwise, `false`.</param>
  /// <param name="options">The registry option to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`options` does not specify a valid Option.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or open the registry key.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The current `Microsoft.Win32.RegistryKey` cannot be written to; for example, it was not opened as a writable key, or the user does not have the necessary access rights.</exception>
  /// <exception cref="T:System.IO.IOException">The nesting level exceeds 510. -or- A system error occurred, such as deletion of the key, or an attempt to create a key in the `Microsoft.Win32.Registry.LocalMachine` root.</exception>
  /// <returns>The newly created subkey, or `null` if the operation failed. If a zero-length string is specified for `subkey`, the current `Microsoft.Win32.RegistryKey` object is returned.</returns>
  public RegistryKey CreateSubKey(string subkey, bool writable, RegistryOptions options);

  /// <summary>Deletes the specified subkey.</summary>
  /// <param name="subkey">The name of the subkey to delete. This string is not case-sensitive.</param>
  /// <exception cref="T:System.InvalidOperationException">The `subkey` has child subkeys.</exception>
  /// <exception cref="T:System.ArgumentException">The `subkey` parameter does not specify a valid registry key.</exception>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to delete the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  public void DeleteSubKey(string subkey);

  /// <summary>Deletes the specified subkey, and specifies whether an exception is raised if the subkey is not found.</summary>
  /// <param name="subkey">The name of the subkey to delete. This string is not case-sensitive.</param>
  /// <param name="throwOnMissingSubKey">Indicates whether an exception should be raised if the specified subkey cannot be found. If this argument is `true` and the specified subkey does not exist, an exception is raised. If this argument is `false` and the specified subkey does not exist, no action is taken.</param>
  /// <exception cref="T:System.InvalidOperationException">`subkey` has child subkeys.</exception>
  /// <exception cref="T:System.ArgumentException">`subkey` does not specify a valid registry key, and `throwOnMissingSubKey` is `true`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to delete the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  public void DeleteSubKey(string subkey, bool throwOnMissingSubKey);

  /// <summary>Deletes a subkey and any child subkeys recursively.</summary>
  /// <param name="subkey">The subkey to delete. This string is not case-sensitive.</param>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">Deletion of a root hive is attempted. -or- `subkey` does not specify a valid registry subkey.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to delete the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  public void DeleteSubKeyTree(string subkey);

  /// <summary>Deletes the specified subkey and any child subkeys recursively, and specifies whether an exception is raised if the subkey is not found.</summary>
  /// <param name="subkey">The name of the subkey to delete. This string is not case-sensitive.</param>
  /// <param name="throwOnMissingSubKey">Indicates whether an exception should be raised if the specified subkey cannot be found. If this argument is `true` and the specified subkey does not exist, an exception is raised. If this argument is `false` and the specified subkey does not exist, no action is taken.</param>
  /// <exception cref="T:System.ArgumentException">An attempt was made to delete the root hive of the tree. -or- `subkey` does not specify a valid registry subkey, and `throwOnMissingSubKey` is `true`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`subkey` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to delete the key.</exception>
  public void DeleteSubKeyTree(string subkey, bool throwOnMissingSubKey);

  /// <summary>Deletes the specified value from this key.</summary>
  /// <param name="name">The name of the value to delete.</param>
  /// <exception cref="T:System.ArgumentException">`name` is not a valid reference to a value.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to delete the value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `Microsoft.Win32.RegistryKey` being manipulated is read-only.</exception>
  public void DeleteValue(string name);

  /// <summary>Deletes the specified value from this key, and specifies whether an exception is raised if the value is not found.</summary>
  /// <param name="name">The name of the value to delete.</param>
  /// <param name="throwOnMissingValue">Indicates whether an exception should be raised if the specified value cannot be found. If this argument is `true` and the specified value does not exist, an exception is raised. If this argument is `false` and the specified value does not exist, no action is taken.</param>
  /// <exception cref="T:System.ArgumentException">`name` is not a valid reference to a value and `throwOnMissingValue` is `true`. -or- `name` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to delete the value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `Microsoft.Win32.RegistryKey` being manipulated is read-only.</exception>
  public void DeleteValue(string name, bool throwOnMissingValue);

  /// <summary>Releases all resources used by the current instance of the `Microsoft.Win32.RegistryKey` class.</summary>
  public void Dispose();

  /// <summary>Writes all the attributes of the specified open registry key into the registry.</summary>
  public void Flush();

  /// <summary>Creates a registry key from a specified handle.</summary>
  /// <param name="handle">The handle to the registry key.</param>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to perform this action.</exception>
  /// <returns>A registry key.</returns>
  public static RegistryKey FromHandle(SafeRegistryHandle handle);

  /// <summary>Creates a registry key from a specified handle and registry view setting.</summary>
  /// <param name="handle">The handle to the registry key.</param>
  /// <param name="view">The registry view to use.</param>
  /// <exception cref="T:System.ArgumentException">`view` is invalid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`handle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to perform this action.</exception>
  /// <returns>A registry key.</returns>
  public static RegistryKey FromHandle(SafeRegistryHandle handle, RegistryView view);

  /// <summary>Returns the access control security for the current registry key.</summary>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the necessary permissions.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.InvalidOperationException">The current key has been deleted.</exception>
  /// <returns>An object that describes the access control permissions on the registry key represented by the current `Microsoft.Win32.RegistryKey`.</returns>
  public RegistrySecurity GetAccessControl();

  /// <summary>Returns the specified sections of the access control security for the current registry key.</summary>
  /// <param name="includeSections">A bitwise combination of enumeration values that specifies the type of security information to get.</param>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the necessary permissions.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.InvalidOperationException">The current key has been deleted.</exception>
  /// <returns>An object that describes the access control permissions on the registry key represented by the current `Microsoft.Win32.RegistryKey`.</returns>
  public RegistrySecurity GetAccessControl(AccessControlSections includeSections);

  /// <summary>Retrieves an array of strings that contains all the subkey names.</summary>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read from the key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.IO.IOException">A system error occurred, for example the current key has been deleted.</exception>
  /// <returns>An array of strings that contains the names of the subkeys for the current key.</returns>
  public string[] GetSubKeyNames();

  /// <summary>Retrieves the value associated with the specified name. Returns `null` if the name/value pair does not exist in the registry.</summary>
  /// <param name="name">The name of the value to retrieve. This string is not case-sensitive.</param>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read from the registry key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` that contains the specified value is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.IO.IOException">The `Microsoft.Win32.RegistryKey` that contains the specified value has been marked for deletion.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <returns>The value associated with `name`, or `null` if `name` is not found.</returns>
  public object GetValue(string name);

  /// <summary>Retrieves the value associated with the specified name. If the name is not found, returns the default value that you provide.</summary>
  /// <param name="name">The name of the value to retrieve. This string is not case-sensitive.</param>
  /// <param name="defaultValue">The value to return if `name` does not exist.</param>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read from the registry key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` that contains the specified value is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.IO.IOException">The `Microsoft.Win32.RegistryKey` that contains the specified value has been marked for deletion.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <returns>The value associated with `name`, with any embedded environment variables left unexpanded, or `defaultValue` if `name` is not found.</returns>
  public object GetValue(string name, object defaultValue);

  /// <summary>Retrieves the value associated with the specified name and retrieval options. If the name is not found, returns the default value that you provide.</summary>
  /// <param name="name">The name of the value to retrieve. This string is not case-sensitive.</param>
  /// <param name="defaultValue">The value to return if `name` does not exist.</param>
  /// <param name="options">One of the enumeration values that specifies optional processing of the retrieved value.</param>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read from the registry key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` that contains the specified value is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.IO.IOException">The `Microsoft.Win32.RegistryKey` that contains the specified value has been marked for deletion.</exception>
  /// <exception cref="T:System.ArgumentException">`options` is not a valid `Microsoft.Win32.RegistryValueOptions` value; for example, an invalid value is cast to `Microsoft.Win32.RegistryValueOptions`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <returns>The value associated with `name`, processed according to the specified `options`, or `defaultValue` if `name` is not found.</returns>
  public object GetValue(string name, object defaultValue, RegistryValueOptions options);

  /// <summary>Retrieves the registry data type of the value associated with the specified name.</summary>
  /// <param name="name">The name of the value whose registry data type is to be retrieved. This string is not case-sensitive.</param>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read from the registry key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` that contains the specified value is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.IO.IOException">The subkey that contains the specified value does not exist. -or- The name/value pair specified by `name` does not exist.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <returns>The registry data type of the value associated with `name`.</returns>
  public RegistryValueKind GetValueKind(string name);

  /// <summary>Retrieves an array of strings that contains all the value names associated with this key.</summary>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read from the registry key.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.IO.IOException">A system error occurred; for example, the current key has been deleted.</exception>
  /// <returns>An array of strings that contains the value names for the current key.</returns>
  public string[] GetValueNames();

  /// <summary>Opens a new `Microsoft.Win32.RegistryKey` that represents the requested key on the local machine with the specified view.</summary>
  /// <param name="hKey">The HKEY to open.</param>
  /// <param name="view">The registry view to use.</param>
  /// <exception cref="T:System.ArgumentException">`hKey` or `view` is invalid.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to perform this action.</exception>
  /// <returns>The requested registry key.</returns>
  public static RegistryKey OpenBaseKey(RegistryHive hKey, RegistryView view);

  /// <summary>Opens a new `Microsoft.Win32.RegistryKey` that represents the requested key on a remote machine.</summary>
  /// <param name="hKey">The HKEY to open, from the `Microsoft.Win32.RegistryHive` enumeration.</param>
  /// <param name="machineName">The remote machine.</param>
  /// <exception cref="T:System.ArgumentException">`hKey` is invalid.</exception>
  /// <exception cref="T:System.IO.IOException">`machineName` is not found.</exception>
  /// <exception cref="T:System.ArgumentNullException">`machineName` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the proper permissions to perform this operation.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <returns>The requested registry key.</returns>
  public static RegistryKey OpenRemoteBaseKey(RegistryHive hKey, string machineName);

  /// <summary>Opens a new registry key that represents the requested key on a remote machine with the specified view.</summary>
  /// <param name="hKey">The HKEY to open from the `Microsoft.Win32.RegistryHive` enumeration.</param>
  /// <param name="machineName">The remote machine.</param>
  /// <param name="view">The registry view to use.</param>
  /// <exception cref="T:System.ArgumentException">`hKey` or `view` is invalid.</exception>
  /// <exception cref="T:System.IO.IOException">`machineName` is not found.</exception>
  /// <exception cref="T:System.ArgumentNullException">`machineName` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have the necessary registry rights.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the required permissions to perform this operation.</exception>
  /// <returns>The requested registry key.</returns>
  public static RegistryKey OpenRemoteBaseKey(RegistryHive hKey, string machineName, RegistryView view);

  /// <summary>Retrieves a subkey as read-only.</summary>
  /// <param name="name">The name or path of the subkey to open as read-only.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read the registry key.</exception>
  /// <returns>The subkey requested, or `null` if the operation failed.</returns>
  public RegistryKey OpenSubKey(string name);

  /// <summary>Retrieves the specified subkey for read or read/write access.</summary>
  /// <param name="name">The name or path of the subkey to create or open.</param>
  /// <param name="permissionCheck">One of the enumeration values that specifies whether the key is opened for read or read/write access.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`</exception>
  /// <exception cref="T:System.ArgumentException">`permissionCheck` contains an invalid value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read the registry key.</exception>
  /// <returns>The subkey requested, or `null` if the operation failed.</returns>
  public RegistryKey OpenSubKey(string name, RegistryKeyPermissionCheck permissionCheck);

  /// <summary>Retrieves the specified subkey for read or read/write access, requesting the specified access rights.</summary>
  /// <param name="name">The name or path of the subkey to create or open.</param>
  /// <param name="permissionCheck">One of the enumeration values that specifies whether the key is opened for read or read/write access.</param>
  /// <param name="rights">A bitwise combination of enumeration values that specifies the desired security access.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`</exception>
  /// <exception cref="T:System.ArgumentException">`permissionCheck` contains an invalid value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.Security.SecurityException">`rights` includes invalid registry rights values. -or- The user does not have the requested permissions.</exception>
  /// <returns>The subkey requested, or `null` if the operation failed.</returns>
  public RegistryKey OpenSubKey(string name, RegistryKeyPermissionCheck permissionCheck, RegistryRights rights);

  /// <summary>Retrieves a specified subkey, and specifies whether write access is to be applied to the key.</summary>
  /// <param name="name">Name or path of the subkey to open.</param>
  /// <param name="writable">Set to `true` if you need write access to the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to access the registry key in the specified mode.</exception>
  /// <returns>The subkey requested, or `null` if the operation failed.</returns>
  public RegistryKey OpenSubKey(string name, bool writable);

  /// <summary>Retrieves a subkey with the specified name and access rights. Available starting with .NET Framework 4.6.</summary>
  /// <param name="name">The name or path of the subkey to create or open.</param>
  /// <param name="rights">The rights for the registry key.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to access the registry key in the specified mode.</exception>
  /// <returns>The subkey requested, or `null` if the operation failed.</returns>
  public RegistryKey OpenSubKey(string name, RegistryRights rights);

  /// <summary>Applies Windows access control security to an existing registry key.</summary>
  /// <param name="registrySecurity">The access control security to apply to the current subkey.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The current `Microsoft.Win32.RegistryKey` object represents a key with access control security, and the caller does not have `System.Security.AccessControl.RegistryRights.ChangePermissions` rights.</exception>
  /// <exception cref="T:System.ArgumentNullException">`registrySecurity` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being manipulated is closed (closed keys cannot be accessed).</exception>
  public void SetAccessControl(RegistrySecurity registrySecurity);

  /// <summary>Sets the specified name/value pair.</summary>
  /// <param name="name">The name of the value to store.</param>
  /// <param name="value">The data to be stored.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` is an unsupported data type.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` that contains the specified value is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `Microsoft.Win32.RegistryKey` is read-only, and cannot be written to; for example, the key has not been opened with write access.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or modify registry keys.</exception>
  /// <exception cref="T:System.IO.IOException">The `Microsoft.Win32.RegistryKey` object represents a root-level node, and the operating system is Windows 2000, Windows XP, or Windows Server 2003.</exception>
  public void SetValue(string name, object value);

  /// <summary>Sets the value of a name/value pair in the registry key, using the specified registry data type.</summary>
  /// <param name="name">The name of the value to be stored.</param>
  /// <param name="value">The data to be stored.</param>
  /// <param name="valueKind">The registry data type to use when storing the data.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The type of `value` did not match the registry data type specified by `valueKind`, therefore the data could not be converted properly.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` that contains the specified value is closed (closed keys cannot be accessed).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `Microsoft.Win32.RegistryKey` is read-only, and cannot be written to; for example, the key has not been opened with write access.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to create or modify registry keys.</exception>
  /// <exception cref="T:System.IO.IOException">The `Microsoft.Win32.RegistryKey` object represents a root-level node, and the operating system is Windows 2000, Windows XP, or Windows Server 2003.</exception>
  public void SetValue(string name, object value, RegistryValueKind valueKind);

  /// <summary>Retrieves a string representation of this key.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `Microsoft.Win32.RegistryKey` being accessed is closed (closed keys cannot be accessed).</exception>
  /// <returns>A string representing the key. If the specified key is invalid (cannot be found) then `null` is returned.</returns>
  public string ToString();
}
