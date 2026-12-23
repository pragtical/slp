using System.Runtime.InteropServices;

/// <summary>Use `WindowsProcessStartArguments` from `System.Runtime.InteropServices.WindowsProcessStartArguments`.</summary>
public struct WindowsProcessStartArguments {

  /// <summary>Access the `char*` property `WindowsProcessStartArguments.Arguments`.</summary>
  public char* Arguments { get; }

  /// <summary>Access the `char*` property `WindowsProcessStartArguments.EnvironmentVariables`.</summary>
  public char* EnvironmentVariables { get; }

  /// <summary>Access the `ProcessStartInfo` property `WindowsProcessStartArguments.ProcessStartInfo`.</summary>
  public ProcessStartInfo ProcessStartInfo { get; }

  /// <summary>Access the `IntPtr` property `WindowsProcessStartArguments.StandardError`.</summary>
  public IntPtr StandardError { get; }

  /// <summary>Access the `IntPtr` property `WindowsProcessStartArguments.StandardInput`.</summary>
  public IntPtr StandardInput { get; }

  /// <summary>Access the `IntPtr` property `WindowsProcessStartArguments.StandardOutput`.</summary>
  public IntPtr StandardOutput { get; }

  /// <summary>Call `WindowsProcessStartArguments.Start(startInfo, callback)` to obtain a `Process` value.</summary>
  public static Process Start(ProcessStartInfo startInfo, Func<WindowsProcessStartArguments,IntPtr> callback);
}
