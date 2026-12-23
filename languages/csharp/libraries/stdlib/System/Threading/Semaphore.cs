using System.Threading;

/// <summary>Limits the number of threads that can access a resource or pool of resources concurrently.</summary>
public class Semaphore : WaitHandle {

  /// <summary>Initializes a new instance of the `System.Threading.Semaphore` class, specifying the initial number of entries and the maximum number of concurrent entries.</summary>
  /// <param name="initialCount">The initial number of requests for the semaphore that can be granted concurrently.</param>
  /// <param name="maximumCount">The maximum number of requests for the semaphore that can be granted concurrently.</param>
  /// <exception cref="T:System.ArgumentException">`initialCount` is greater than `maximumCount`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maximumCount` is less than 1. -or- `initialCount` is less than 0.</exception>
  public Semaphore(int initialCount, int maximumCount);

  /// <summary>Initializes a new instance of the `System.Threading.Semaphore` class, specifying the initial number of entries and the maximum number of concurrent entries, and optionally specifying the name of a system semaphore object.</summary>
  /// <param name="initialCount">The initial number of requests for the semaphore that can be granted concurrently.</param>
  /// <param name="maximumCount">The maximum number of requests for the semaphore that can be granted concurrently.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <exception cref="T:System.ArgumentException">`initialCount` is greater than `maximumCount`. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maximumCount` is less than 1. -or- `initialCount` is less than 0.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists and has access control security, and the user does not have `System.Security.AccessControl.SemaphoreRights.FullControl`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name.</exception>
  public Semaphore(int initialCount, int maximumCount, string name);

  /// <summary>Initializes a new instance of the `System.Threading.Semaphore` class, specifying the initial number of entries and the maximum number of concurrent entries, and optionally specifying the name of a system semaphore object and options to set user-scope and session-scope access.</summary>
  /// <param name="initialCount">The initial number of requests for the semaphore that can be satisfied concurrently.</param>
  /// <param name="maximumCount">The maximum number of requests for the semaphore that can be satisfied concurrently.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named semaphore. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying semaphore object.</param>
  /// <exception cref="T:System.ArgumentException">`initialCount` is greater than `maximumCount`. -or- `initialCount` is less than 0.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists and has access control security, and the user does not have `System.Security.AccessControl.SemaphoreRights.FullControl`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  public Semaphore(int initialCount, int maximumCount, string name, NamedWaitHandleOptions options);

  /// <summary>Initializes a new instance of the `System.Threading.Semaphore` class, specifying the initial number of entries and the maximum number of concurrent entries, optionally specifying the name of a system semaphore object, and specifying a variable that receives a value indicating whether a new system semaphore was created.</summary>
  /// <param name="initialCount">The initial number of requests for the semaphore that can be satisfied concurrently.</param>
  /// <param name="maximumCount">The maximum number of requests for the semaphore that can be satisfied concurrently.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <param name="createdNew">When this method returns, contains `true` if a local semaphore was created (that is, if `name` is `null` or an empty string) or if the specified named system semaphore was created; `false` if the specified named system semaphore already existed. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`initialCount` is greater than `maximumCount`. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maximumCount` is less than 1. -or- `initialCount` is less than 0.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists and has access control security, and the user does not have `System.Security.AccessControl.SemaphoreRights.FullControl`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name.</exception>
  public Semaphore(int initialCount, int maximumCount, string name, out bool createdNew);

  /// <summary>Initializes a new instance of the `System.Threading.Semaphore` class, specifying the initial number of entries and the maximum number of concurrent entries, optionally specifying the name of a system semaphore object and options to set user-scope and session-scope access, and specifying a variable that receives a value indicating whether a new system semaphore was created.</summary>
  /// <param name="initialCount">The initial number of requests for the semaphore that can be satisfied concurrently.</param>
  /// <param name="maximumCount">The maximum number of requests for the semaphore that can be satisfied concurrently.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named semaphore. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying semaphore object.</param>
  /// <param name="createdNew">When this method returns, contains `true` if a local semaphore was created (that is, if `name` is `null` or an empty string) or if the specified named system semaphore was created; contains `false` if the specified named system semaphore already existed. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`initialCount` is greater than `maximumCount`. -or- `initialCount` is less than 0.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists and has access control security, and the user does not have `System.Security.AccessControl.SemaphoreRights.FullControl`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  public Semaphore(int initialCount, int maximumCount, string name, NamedWaitHandleOptions options, out bool createdNew);

  /// <summary>Opens the specified named semaphore, if it already exists.</summary>
  /// <param name="name">The name of the synchronization object to be shared with other processes. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. In some cases, this exception may be thrown for invalid names.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists, but the user does not have the security access required to use it.</exception>
  /// <returns>An object that represents the named system semaphore.</returns>
  public static Semaphore OpenExisting(string name);

  /// <summary>Opens the specified named semaphore, if it already exists. If the options are set to the current user only, the object's access controls are verified for the calling user.</summary>
  /// <param name="name">The name of the synchronization object to be shared with other processes. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section.</param>
  /// <param name="options">The scope options for the named semaphore. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying semaphore object.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists, but the user does not have the security access required to use it.</exception>
  /// <returns>An object that represents the named system semaphore.</returns>
  public static Semaphore OpenExisting(string name, NamedWaitHandleOptions options);

  /// <summary>Exits the semaphore and returns the previous count.</summary>
  /// <exception cref="T:System.Threading.SemaphoreFullException">The semaphore count is already at the maximum value.</exception>
  /// <exception cref="T:System.IO.IOException">A Win32 error occurred with a named semaphore.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The current semaphore represents a named system semaphore, but the user does not have `System.Security.AccessControl.SemaphoreRights.Modify`. -or- The current semaphore represents a named system semaphore, but it was not opened with `System.Security.AccessControl.SemaphoreRights.Modify`.</exception>
  /// <returns>The count on the semaphore before the `erload:System.Threading.Semaphore.Release` method was called.</returns>
  public int Release();

  /// <summary>Exits the semaphore a specified number of times and returns the previous count.</summary>
  /// <param name="releaseCount">The number of times to exit the semaphore.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`releaseCount` is less than 1.</exception>
  /// <exception cref="T:System.Threading.SemaphoreFullException">The semaphore count is already at the maximum value.</exception>
  /// <exception cref="T:System.IO.IOException">A Win32 error occurred with a named semaphore.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The current semaphore represents a named system semaphore, but the user does not have `System.Security.AccessControl.SemaphoreRights.Modify` rights. -or- The current semaphore represents a named system semaphore, but it was not opened with `System.Security.AccessControl.SemaphoreRights.Modify` rights.</exception>
  /// <returns>The count on the semaphore before the `erload:System.Threading.Semaphore.Release` method was called.</returns>
  public int Release(int releaseCount);

  /// <summary>Opens the specified named semaphore, if it already exists, and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="name">The name of the synchronization object to be shared with other processes. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <param name="result">When this method returns, contains a `System.Threading.Semaphore` object that represents the named semaphore if the call succeeded, or `null` if the call failed. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. For some invalid names, the method may return `false` instead. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists, but the user does not have the security access required to use it.</exception>
  /// <returns>`true` if the named semaphore was opened successfully; otherwise, `false`. In some cases, `false` may be returned for invalid names.</returns>
  public static bool TryOpenExisting(string name, out Semaphore result);

  /// <summary>Opens the specified named semaphore, if it already exists, and returns a value that indicates whether the operation succeeded. If the options are set to the current user only, the object's access controls are verified for the calling user.</summary>
  /// <param name="name">The name of the synchronization object to be shared with other processes. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section.</param>
  /// <param name="options">The scope options for the named semaphore. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying semaphore object.</param>
  /// <param name="result">When this method returns, contains a `System.Threading.Semaphore` object that represents the named semaphore if the call succeeded, or `null` if the call failed. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. For some invalid names, the method may return `false` instead. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists, but the user does not have the security access required to use it.</exception>
  /// <returns>`true` if the named semaphore was opened successfully; otherwise, `false`. In some cases, `false` may be returned for invalid names.</returns>
  public static bool TryOpenExisting(string name, NamedWaitHandleOptions options, out Semaphore result);
}
