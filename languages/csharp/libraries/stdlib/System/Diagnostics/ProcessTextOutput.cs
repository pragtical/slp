using System.Diagnostics;

/// <summary>Use `ProcessTextOutput` from `System.Diagnostics.ProcessTextOutput`.</summary>
public class ProcessTextOutput {

  /// <summary>Access the `ProcessExitStatus` property `ProcessTextOutput.ExitStatus`.</summary>
  public ProcessExitStatus ExitStatus { get; }

  /// <summary>Access the `int` property `ProcessTextOutput.ProcessId`.</summary>
  public int ProcessId { get; }

  /// <summary>Access the `string` property `ProcessTextOutput.StandardError`.</summary>
  public string StandardError { get; }

  /// <summary>Access the `string` property `ProcessTextOutput.StandardOutput`.</summary>
  public string StandardOutput { get; }

  /// <summary>Call `new ProcessTextOutput(exitStatus, standardOutput, standardError, processId)`.</summary>
  public ProcessTextOutput(ProcessExitStatus exitStatus, string standardOutput, string standardError, int processId);
}
