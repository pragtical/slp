using System.Diagnostics;

/// <summary>Use `ProcessOutputLine` from `System.Diagnostics.ProcessOutputLine`.</summary>
public struct ProcessOutputLine {

  /// <summary>Access the `string` property `ProcessOutputLine.Content`.</summary>
  public string Content { get; }

  /// <summary>Access the `bool` property `ProcessOutputLine.StandardError`.</summary>
  public bool StandardError { get; }

  /// <summary>Call `new ProcessOutputLine(content, standardError)`.</summary>
  public ProcessOutputLine(string content, bool standardError);

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();
}
