using System.Runtime.InteropServices;

/// <summary>Use `UnixProcessStartArguments` from `System.Runtime.InteropServices.UnixProcessStartArguments`.</summary>
public struct UnixProcessStartArguments {

  /// <summary>Access the `byte*` property `UnixProcessStartArguments.ResolvedPath`.</summary>
  public byte* ResolvedPath { get; }

  /// <summary>Access the `byte**` property `UnixProcessStartArguments.Arguments`.</summary>
  public byte** Arguments { get; }

  /// <summary>Access the `byte**` property `UnixProcessStartArguments.EnvironmentVariables`.</summary>
  public byte** EnvironmentVariables { get; }

  /// <summary>Access the `ProcessStartInfo` property `UnixProcessStartArguments.ProcessStartInfo`.</summary>
  public ProcessStartInfo ProcessStartInfo { get; }

  /// <summary>Access the `IntPtr` property `UnixProcessStartArguments.StandardError`.</summary>
  public IntPtr StandardError { get; }

  /// <summary>Access the `IntPtr` property `UnixProcessStartArguments.StandardInput`.</summary>
  public IntPtr StandardInput { get; }

  /// <summary>Access the `IntPtr` property `UnixProcessStartArguments.StandardOutput`.</summary>
  public IntPtr StandardOutput { get; }

  /// <summary>Call `UnixProcessStartArguments.Start(startInfo, callback)` to obtain a `Process` value.</summary>
  public static Process Start(ProcessStartInfo startInfo, Func<UnixProcessStartArguments,int> callback);
}
