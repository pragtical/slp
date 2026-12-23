using System.Diagnostics;

/// <summary>If a .NET Debugger is attached that supports the `System.Diagnostics.Debugger.BreakForUserUnhandledException(System.Exception)` API, the debugger won't break on user-unhandled exceptions when the exception is caught by a method with this attribute, unless `System.Diagnostics.Debugger.BreakForUserUnhandledException(System.Exception)` is called.</summary>
public class DebuggerDisableUserUnhandledExceptionsAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerDisableUserUnhandledExceptionsAttribute` class.</summary>
  public DebuggerDisableUserUnhandledExceptionsAttribute();
}
