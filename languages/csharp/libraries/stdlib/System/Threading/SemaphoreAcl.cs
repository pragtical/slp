using System.Threading;

/// <summary>Provides a Windows-specific extension method for creating `System.Threading.Semaphore` objects with specific access control list (ACL) security.</summary>
public class SemaphoreAcl {

  /// <summary>Gets or creates an `System.Threading.Semaphore` instance, allowing a `System.Security.AccessControl.SemaphoreSecurity` instance to be optionally specified to set it during the event creation.</summary>
  /// <param name="initialCount">The initial number of requests for the semaphore that can be satisfied concurrently.</param>
  /// <param name="maximumCount">The maximum number of requests for the semaphore that can be satisfied concurrently.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <param name="createdNew">When this method returns, this argument is always set to `true` if a local semaphore is created; that is, when `name` is `null` or `System.String.Empty`. If `name` has a valid, non-empty value, this argument is set to `true` when the system semaphore is created, or it is set to `false` if an existing system semaphore is found with that name. This parameter is passed uninitialized.</param>
  /// <param name="semaphoreSecurity">The optional semaphore access control security to apply.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`initialCount` is a negative number. -or- `maximumCount` is not a positive number.</exception>
  /// <exception cref="T:System.ArgumentException">`initialCount` is greater than `maximumCount`. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that may be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property may provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name.</exception>
  /// <returns>An object that represents a system semaphore, if named, or a local semaphore, if nameless.</returns>
  public static Semaphore Create(int initialCount, int maximumCount, string name, out bool createdNew, SemaphoreSecurity semaphoreSecurity);

  /// <summary>Opens a specified named semaphore, if it already exists, and applies the desired access rights.</summary>
  /// <param name="name">The name of the semaphore to be opened. If it's prefixed by "Global", it refers to a machine-wide semaphore. If it's prefixed by "Local", or doesn't have a prefix, it refers to a session-wide semaphore. Both prefix and name are case-sensitive.</param>
  /// <param name="rights">The desired access rights to apply to the returned semaphore.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">The named semaphore does not exist or is invalid.</exception>
  /// <exception cref="T:System.IO.IOException">The path was not found. -or- A Win32 error occurred.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists, but the user does not have the security access required to use it.</exception>
  /// <returns>An existing named semaphore.</returns>
  public static Semaphore OpenExisting(string name, SemaphoreRights rights);

  /// <summary>Tries to open a specified named semaphore, if it already exists, applies the desired access rights, and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="name">The name of the semaphore to be opened. If it's prefixed by "Global", it refers to a machine-wide semaphore. If it's prefixed by "Local", or doesn't have a prefix, it refers to a session-wide semaphore. Both prefix and name are case-sensitive.</param>
  /// <param name="rights">The desired access rights to apply to the returned semaphore.</param>
  /// <param name="result">When this method returns `true`, contains an object that represents the named semaphore if the call succeeded, or `null` otherwise. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.IO.IOException">A Win32 error occurred.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named semaphore exists, but the user does not have the security access required to use it.</exception>
  /// <returns>`true` if the named semaphore was opened successfully; otherwise, `false`.</returns>
  public static bool TryOpenExisting(string name, SemaphoreRights rights, out Semaphore result);
}
