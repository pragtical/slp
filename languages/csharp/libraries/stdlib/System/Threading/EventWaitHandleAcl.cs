using System.Threading;

/// <summary>Provides a Windows-specific extension method for creating `System.Threading.EventWaitHandle` objects with specific access control list (ACL) security.</summary>
public class EventWaitHandleAcl {

  /// <summary>Gets or creates an `System.Threading.EventWaitHandle` instance, allowing a `System.Security.AccessControl.EventWaitHandleSecurity` instance to be optionally specified to set it during the event creation.</summary>
  /// <param name="initialState">`true` to set the initial state to signaled if the named event is created as a result of this call; `false` to set it to non-signaled.</param>
  /// <param name="mode">One of the enum values that determines whether the event resets automatically or manually.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive. The backslash character (\) is reserved and may only be used to specify a namespace. For more information on namespaces, see the remarks section. There may be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <param name="createdNew">When this method returns, this argument is always set to `true` if a local event is created; that is, when `name` is `null` or `System.String.Empty`. If `name` has a valid, non-empty value, this argument is set to `true` when the system event is created, or it is set to `false` if an existing system event is found with that name.</param>
  /// <param name="eventSecurity">The optional Windows access control security to apply.</param>
  /// <exception cref="T:System.ArgumentException">The `mode` enum value was out of legal range. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `mode` enum value was out of legal range. In some cases `System.ArgumentException` is thrown instead.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that may be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property may provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions may depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event exists, but the user does not have the desired security access.</exception>
  /// <exception cref="T:System.ArgumentNullException">.NET Framework only: The `name` length is beyond MAX_PATH (260 characters).</exception>
  /// <returns>An object that represents an event wait handle as requested.</returns>
  public static EventWaitHandle Create(bool initialState, EventResetMode mode, string name, out bool createdNew, EventWaitHandleSecurity eventSecurity);

  /// <summary>Opens a specified named event wait handle, if it already exists, and applies the desired access rights.</summary>
  /// <param name="name">The name of the event wait handle to be opened. If it's prefixed by "Global", it refers to a machine-wide event wait handle. If it's prefixed by "Local", or doesn't have a prefix, it refers to a session-wide event wait handle. Both prefix and name are case-sensitive.</param>
  /// <param name="rights">The desired access rights to apply to the returned event wait handle.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">The named event wait handle does not exist or is invalid.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path was not found.</exception>
  /// <exception cref="T:System.IO.IOException">A Win32 error occurred.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event wait handle exists, but the user does not have the security access required to use it.</exception>
  /// <returns>An existing named event wait handle.</returns>
  public static EventWaitHandle OpenExisting(string name, EventWaitHandleRights rights);

  /// <summary>Tries to open a specified named event wait handle, if it already exists, applies the desired access rights, and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="name">The name of the event wait handle to be opened. If it's prefixed by "Global", it refers to a machine-wide event wait handle. If it's prefixed by "Local", or doesn't have a prefix, it refers to a session-wide event wait handle. Both prefix and name are case-sensitive.</param>
  /// <param name="rights">The desired access rights to apply to the returned event wait handle.</param>
  /// <param name="result">When this method returns `true`, contains an object that represents the named event wait handle if the call succeeded, or `null` otherwise. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.IO.IOException">A Win32 error occurred.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event wait handle exists, but the user does not have the security access required to use it.</exception>
  /// <returns>`true` if the named event wait handle was opened successfully; otherwise, `false`.</returns>
  public static bool TryOpenExisting(string name, EventWaitHandleRights rights, out EventWaitHandle result);
}
