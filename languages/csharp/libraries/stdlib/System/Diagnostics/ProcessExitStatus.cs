using System.Diagnostics;

/// <summary>Use `ProcessExitStatus` from `System.Diagnostics.ProcessExitStatus`.</summary>
public class ProcessExitStatus {

  /// <summary>Access the `bool` property `ProcessExitStatus.Canceled`.</summary>
  public bool Canceled { get; }

  /// <summary>Access the `int` property `ProcessExitStatus.ExitCode`.</summary>
  public int ExitCode { get; }

  /// <summary>Access the `Nullable&lt;PosixSignal&gt;` property `ProcessExitStatus.Signal`.</summary>
  public Nullable<PosixSignal> Signal { get; }

  /// <summary>Call `new ProcessExitStatus(exitCode, canceled, signal)`.</summary>
  public ProcessExitStatus(int exitCode, bool canceled, Nullable<PosixSignal> signal = default);
}
