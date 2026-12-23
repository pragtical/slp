using System.Diagnostics;

/// <summary>Provides data for the `System.Diagnostics.Process.OutputDataReceived` and `System.Diagnostics.Process.ErrorDataReceived` events.</summary>
public class DataReceivedEventArgs : EventArgs {

  /// <summary>Gets the line of characters that was written to a redirected `System.Diagnostics.Process` output stream.</summary>
  /// <returns>The line that was written by an associated `System.Diagnostics.Process` to its redirected `System.Diagnostics.Process.StandardOutput` or `System.Diagnostics.Process.StandardError` stream.</returns>
  public string Data { get; }
}
