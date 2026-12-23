using System.Threading;

/// <summary>A synchronization primitive that can also be used for interprocess synchronization.</summary>
public class Mutex : WaitHandle {

  /// <summary>Initializes a new instance of the `System.Threading.Mutex` class with default properties.</summary>
  public Mutex();

  /// <summary>Initializes a new instance of the `System.Threading.Mutex` class with a Boolean value that indicates whether the calling thread should have initial ownership of the mutex.</summary>
  /// <param name="initiallyOwned">`true` to give the calling thread initial ownership of the mutex; otherwise, `false`.</param>
  public Mutex(bool initiallyOwned);

  /// <summary>Initializes a new instance of the `System.Threading.Mutex` class with a string that is the name of the mutex and options to set user-scope and session-scope access. The calling thread does not request to have initial ownership of the mutex.</summary>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named system mutex. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying system mutex object.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The named mutex exists and has access control security, but the user does not have `System.Security.AccessControl.MutexRights.FullControl`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  public Mutex(string name, NamedWaitHandleOptions options);

  /// <summary>Initializes a new instance of the `System.Threading.Mutex` class with a Boolean value that indicates whether the calling thread should have initial ownership of the mutex, and a string that is the name of the mutex.</summary>
  /// <param name="initiallyOwned">`true` to give the calling thread initial ownership of the named system mutex if the named system mutex is created as a result of this call; otherwise, `false`.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The named mutex exists and has access control security, but the user does not have `System.Security.AccessControl.MutexRights.FullControl`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  public Mutex(bool initiallyOwned, string name);

  /// <summary>Initializes a new instance of the `System.Threading.Mutex` class with a Boolean value that indicates whether the calling thread should have initial ownership of the mutex, a string that is the name of the mutex, and options to set user-scope and session-scope access.</summary>
  /// <param name="initiallyOwned">`true` to give the calling thread initial ownership of the named system mutex if the named system mutex is created as a result of this call; otherwise, `false`.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named system mutex. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying system mutex object.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The named mutex exists and has access control security, but the user does not have `System.Security.AccessControl.MutexRights.FullControl`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  public Mutex(bool initiallyOwned, string name, NamedWaitHandleOptions options);

  /// <summary>Initializes a new instance of the `System.Threading.Mutex` class with a Boolean value that indicates whether the calling thread should have initial ownership of the mutex, a string that is the name of the mutex, and a Boolean value that, when the method returns, indicates whether the calling thread was granted initial ownership of the mutex.</summary>
  /// <param name="initiallyOwned">`true` to give the calling thread initial ownership of the named system mutex if the named system mutex is created as a result of this call; otherwise, `false`.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <param name="createdNew">When this method returns, contains a Boolean that is `true` if a local mutex was created (that is, if `name` is `null` or an empty string) or if the specified named system mutex was created; `false` if the specified named system mutex already existed. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The named mutex exists and has access control security, but the user does not have `System.Security.AccessControl.MutexRights.FullControl`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  public Mutex(bool initiallyOwned, string name, out bool createdNew);

  /// <summary>Initializes a new instance of the `System.Threading.Mutex` class with a Boolean value that indicates whether the calling thread should have initial ownership of the mutex, a string that is the name of the mutex, options to set user-scope and session-scope access, and a Boolean value that, when the method returns, indicates whether the calling thread was granted initial ownership of the mutex.</summary>
  /// <param name="initiallyOwned">`true` to give the calling thread initial ownership of the named system mutex if the named system mutex is created as a result of this call; otherwise, `false`.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named system mutex. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying system mutex object.</param>
  /// <param name="createdNew">When this method returns, contains a Boolean that is `true` if a local mutex was created (that is, if `name` is `null` or an empty string) or if the specified named system mutex was created; contains `false` if the specified named system mutex already existed. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The named mutex exists and has access control security, but the user does not have `System.Security.AccessControl.MutexRights.FullControl`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  public Mutex(bool initiallyOwned, string name, NamedWaitHandleOptions options, out bool createdNew);

  /// <summary>Opens the specified named mutex, if it already exists.</summary>
  /// <param name="name">The name of the synchronization object to be shared with other processes. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. In some cases, this exception may be thrown for invalid names.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named mutex exists, but the user does not have the security access required to use it.</exception>
  /// <returns>An object that represents the named system mutex.</returns>
  public static Mutex OpenExisting(string name);

  /// <summary>Opens the specified named mutex, if it already exists. If the options are set to the current user only, the object's access controls are verified for the calling user.</summary>
  /// <param name="name">The name of the synchronization object to be shared with other processes. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named system mutex. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying system mutex object.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. In some cases, this exception may be thrown for invalid names. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named mutex exists, but the user does not have the security access required to use it.</exception>
  /// <returns>An object that represents the named system mutex.</returns>
  public static Mutex OpenExisting(string name, NamedWaitHandleOptions options);

  /// <summary>Releases the `System.Threading.Mutex` once.</summary>
  /// <exception cref="T:System.ApplicationException">The calling thread does not own the mutex.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  public void ReleaseMutex();

  /// <summary>Opens the specified named mutex, if it already exists, and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="name">The name of the synchronization object to be shared with other processes. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <param name="result">When this method returns, contains a `System.Threading.Mutex` object that represents the named mutex if the call succeeded, or `null` if the call failed. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. For some invalid names, the method may return `false` instead. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named mutex exists, but the user does not have the security access required to use it.</exception>
  /// <returns>`true` if the named mutex was opened successfully; otherwise, `false`. In some cases, `false` might be returned for invalid names.</returns>
  public static bool TryOpenExisting(string name, out Mutex result);

  /// <summary>Opens the specified named mutex, if it already exists, and returns a value that indicates whether the operation succeeded. If the options are set to the current user only, the object's access controls are verified for the calling user.</summary>
  /// <param name="name">The name of the synchronization object to be shared with other processes. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named system mutex. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying system mutex object.</param>
  /// <param name="result">When this method returns, contains a `System.Threading.Mutex` object that represents the named mutex if the call succeeded, or `null` if the call failed. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. For some invalid names, the method may return `false` instead. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named mutex exists, but the user does not have the security access required to use it.</exception>
  /// <returns>`true` if the named mutex was opened successfully; otherwise, `false`. In some cases, `false` might be returned for invalid names.</returns>
  public static bool TryOpenExisting(string name, NamedWaitHandleOptions options, out Mutex result);
}
