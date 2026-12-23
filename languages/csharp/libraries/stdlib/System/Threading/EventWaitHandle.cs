using System.Threading;

/// <summary>Represents a thread synchronization event.</summary>
public class EventWaitHandle : WaitHandle {

  /// <summary>Initializes a new instance of the `System.Threading.EventWaitHandle` class, specifying whether the wait handle is initially signaled, and whether it resets automatically or manually.</summary>
  /// <param name="initialState">`true` to set the initial state to signaled; `false` to set it to nonsignaled.</param>
  /// <param name="mode">One of the `System.Threading.EventResetMode` values that determines whether the event resets automatically or manually.</param>
  /// <exception cref="T:System.ArgumentException">The `mode` enum value was out of legal range.</exception>
  public EventWaitHandle(bool initialState, EventResetMode mode);

  /// <summary>Initializes a new instance of the `System.Threading.EventWaitHandle` class, specifying whether the wait handle is initially signaled if created as a result of this call, whether it resets automatically or manually, and the name of a system synchronization event.</summary>
  /// <param name="initialState">`true` to set the initial state to signaled if the named event is created as a result of this call; `false` to set it to nonsignaled.</param>
  /// <param name="mode">One of the `System.Threading.EventResetMode` values that determines whether the event resets automatically or manually.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive. The backslash character (\) is reserved and can only be used to specify a namespace. For more information on namespaces, see the remarks section. There might be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event exists and has access control security, but the user does not have `System.Security.AccessControl.EventWaitHandleRights.FullControl`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name.</exception>
  /// <exception cref="T:System.ArgumentException">The `mode` enum value was out of legal range. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  public EventWaitHandle(bool initialState, EventResetMode mode, string name);

  /// <summary>Initializes a new instance of the `System.Threading.EventWaitHandle` class, specifying whether the wait handle is initially signaled if created as a result of this call, whether it resets automatically or manually, the name of a system synchronization event, and options to set user-scope and session-scope access.</summary>
  /// <param name="initialState">`true` to set the initial state to signaled if the named event is created as a result of this call; `false` to set it to nonsignaled.</param>
  /// <param name="mode">One of the `System.Threading.EventResetMode` values that determines whether the event resets automatically or manually.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named handle. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying handle object.</param>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event exists and has access control security, but the user does not have `System.Security.AccessControl.EventWaitHandleRights.FullControl`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  /// <exception cref="T:System.ArgumentException">The `mode` enum value was out of legal range.</exception>
  public EventWaitHandle(bool initialState, EventResetMode mode, string name, NamedWaitHandleOptions options);

  /// <summary>Initializes a new instance of the `System.Threading.EventWaitHandle` class, specifying whether the wait handle is initially signaled if created as a result of this call, whether it resets automatically or manually, the name of a system synchronization event, and a Boolean variable whose value after the call indicates whether the named system event was created.</summary>
  /// <param name="initialState">`true` to set the initial state to signaled if the named event is created as a result of this call; `false` to set it to nonsignaled.</param>
  /// <param name="mode">One of the `System.Threading.EventResetMode` values that determines whether the event resets automatically or manually.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive. The backslash character (\) is reserved and can only be used to specify a namespace. For more information on namespaces, see the remarks section. There might be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <param name="createdNew">When this method returns, contains `true` if a local event was created (that is, if `name` is `null` or an empty string) or if the specified named system event was created; `false` if the specified named system event already existed. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event exists and has access control security, but the user does not have `System.Security.AccessControl.EventWaitHandleRights.FullControl`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name.</exception>
  /// <exception cref="T:System.ArgumentException">The `mode` enum value was out of legal range. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  public EventWaitHandle(bool initialState, EventResetMode mode, string name, out bool createdNew);

  /// <summary>Initializes a new instance of the `System.Threading.EventWaitHandle` class, specifying whether the wait handle is initially signaled if created as a result of this call, whether it resets automatically or manually, the name of a system synchronization event, options to set user-scope and session-scope access, and a Boolean variable whose value after the call indicates whether the named system event was created.</summary>
  /// <param name="initialState">`true` to set the initial state to signaled if the named event is created as a result of this call; `false` to set it to nonsignaled.</param>
  /// <param name="mode">One of the `System.Threading.EventResetMode` values that determines whether the event resets automatically or manually.</param>
  /// <param name="name">The name, if the synchronization object is to be shared with other processes; otherwise, `null` or an empty string. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named handle. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying handle object.</param>
  /// <param name="createdNew">When this method returns, contains `true` if a local event was created (that is, if `name` is `null` or an empty string) or if the specified named system event was created; contains `false` if the specified named system event already existed. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event exists and has access control security, but the user does not have `System.Security.AccessControl.EventWaitHandleRights.FullControl`.</exception>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be created. A synchronization object of a different type might have the same name. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  /// <exception cref="T:System.ArgumentException">The `mode` enum value was out of legal range.</exception>
  public EventWaitHandle(bool initialState, EventResetMode mode, string name, NamedWaitHandleOptions options, out bool createdNew);

  /// <summary>Opens the specified named synchronization event, if it already exists.</summary>
  /// <param name="name">The name of the synchronization object to be opened and shared with other processes. The name is case-sensitive. The backslash character (\) is reserved and can only be used to specify a namespace. For more information on namespaces, see the remarks section. There might be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be opened. It might not exist, or a synchronization object of a different type might have the same name. In some cases, this exception might be thrown for invalid names.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event exists, but the user does not have the security access required to use it.</exception>
  /// <returns>An object that represents the named system event.</returns>
  public static EventWaitHandle OpenExisting(string name);

  /// <summary>Opens the specified named synchronization event, if it already exists. If the options are set to the current user only, the object's access controls are verified for the calling user.</summary>
  /// <param name="name">The name of the synchronization object to be opened and shared with other processes. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named handle. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying handle object.</param>
  /// <exception cref="T:System.Threading.WaitHandleCannotBeOpenedException">A synchronization object with the provided `name` cannot be opened. It might not exist, or a synchronization object of a different type might have the same name. In some cases, this exception might be thrown for invalid names. -or- An object with the specified `name` exists, but the specified `options` are not compatible with the existing object's options.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Windows only: `name` specified an unknown namespace. See Object Names for more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event exists, but the user does not have the security access required to use it.</exception>
  /// <returns>An object that represents the named system event.</returns>
  public static EventWaitHandle OpenExisting(string name, NamedWaitHandleOptions options);

  /// <summary>Sets the state of the event to nonsignaled, causing threads to block.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.WaitHandle.Close` method was previously called on this `System.Threading.EventWaitHandle`.</exception>
  /// <returns>`true` if the operation succeeds; otherwise, `false`.</returns>
  public bool Reset();

  /// <summary>Sets the state of the event to signaled, allowing one or more waiting threads to proceed.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.WaitHandle.Close` method was previously called on this `System.Threading.EventWaitHandle`.</exception>
  /// <returns>`true` if the operation succeeds; otherwise, `false`.</returns>
  public bool Set();

  /// <summary>Opens the specified named synchronization event, if it already exists, and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="name">The name of the synchronization object to be opened and shared with other processes. The name is case-sensitive. The backslash character (\) is reserved and can only be used to specify a namespace. For more information on namespaces, see the remarks section. There might be further restrictions on the name depending on the operating system. For example, on Unix-based operating systems, the name after excluding the namespace must be a valid file name.</param>
  /// <param name="result">When this method returns, contains a `System.Threading.EventWaitHandle` object that represents the named synchronization event if the call succeeded, or `null` if the call failed. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string. -or- .NET Framework only: `name` is longer than MAX_PATH (260 characters).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. For some invalid names, the method might return `false` instead. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event exists, but the user does not have the desired security access.</exception>
  /// <returns>`true` if the named synchronization event was opened successfully; otherwise, `false`. In some cases, `false` might be returned for invalid names.</returns>
  public static bool TryOpenExisting(string name, out EventWaitHandle result);

  /// <summary>Opens the specified named synchronization event, if it already exists, and returns a value that indicates whether the operation succeeded. If the options are set to the current user only, the object's access controls are verified for the calling user.</summary>
  /// <param name="name">The name of the synchronization object to be opened and shared with other processes. The name is case-sensitive.</param>
  /// <param name="options">The scope options for the named handle. Defaults to access limited to current user and current session only. The specified options might affect the namespace for the name and access to the underlying handle object.</param>
  /// <param name="result">When this method returns, contains a `System.Threading.EventWaitHandle` object that represents the named synchronization event if the call succeeded, or `null` if the call failed. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`name` is invalid. This can be for various reasons, including some restrictions that might be placed by the operating system, such as an unknown prefix or invalid characters. Note that the name and common prefixes "Global\" and "Local\" are case-sensitive. For some invalid names, the method might return `false` instead. -or- There was some other error. The HResult property might provide more information.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The `name` is too long. Length restrictions might depend on the operating system or configuration.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The named event exists, but the user does not have the desired security access.</exception>
  /// <returns>`true` if the named synchronization event was opened successfully; otherwise, `false`. In some cases, `false` might be returned for invalid names.</returns>
  public static bool TryOpenExisting(string name, NamedWaitHandleOptions options, out EventWaitHandle result);
}
