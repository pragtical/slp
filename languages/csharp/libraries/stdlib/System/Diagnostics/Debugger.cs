using System.Diagnostics;

/// <summary>Enables communication with a debugger. This class cannot be inherited.</summary>
public class Debugger {

  /// <summary>Represents the default category of message with a constant.</summary>
  public static string DefaultCategory;

  /// <summary>Gets a value that indicates whether a debugger is attached to the process.</summary>
  /// <returns>`true` if a debugger is attached; otherwise, `false`.</returns>
  public static bool IsAttached { get; }

  /// <summary>Signals a breakpoint to an attached debugger.</summary>
  /// <exception cref="T:System.Security.SecurityException">The `System.Security.Permissions.UIPermission` is not set to break into the debugger.</exception>
  public static void Break();

  /// <summary>Signals a breakpoint to an attached debugger with the `exception` details if a .NET debugger is attached with break on user-unhandled exception enabled and a method attributed with DebuggerDisableUserUnhandledExceptionsAttribute calls this method.</summary>
  /// <param name="exception">The user-unhandled exception.</param>
  public static void BreakForUserUnhandledException(Exception exception);

  /// <summary>Checks to see if logging is enabled by an attached debugger.</summary>
  /// <returns>`true` if a debugger is attached and logging is enabled; otherwise, `false`. The attached debugger is the registered managed debugger in the `DbgManagedDebugger` registry key. For more information on this key, see Enabling JIT-Attach Debugging.</returns>
  public static bool IsLogging();

  /// <summary>Launches and attaches a debugger to the process.</summary>
  /// <exception cref="T:System.Security.SecurityException">The `System.Security.Permissions.UIPermission` is not set to start the debugger.</exception>
  /// <returns>`true` if the startup is successful or if the debugger is already attached; otherwise, `false`.</returns>
  public static bool Launch();

  /// <summary>Posts a message for the attached debugger.</summary>
  /// <param name="level">A description of the importance of the message.</param>
  /// <param name="category">The category of the message.</param>
  /// <param name="message">The message to show.</param>
  public static void Log(int level, string category, string message);

  /// <summary>Notifies a debugger that execution is about to enter a path that involves a cross-thread dependency.</summary>
  public static void NotifyOfCrossThreadDependency();
}
