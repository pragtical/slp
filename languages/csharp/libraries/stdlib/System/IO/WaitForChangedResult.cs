using System.IO;

/// <summary>Contains information on the change that occurred.</summary>
public struct WaitForChangedResult {

  /// <summary>Gets or sets the type of change that occurred.</summary>
  /// <returns>One of the `System.IO.WatcherChangeTypes` values.</returns>
  public WatcherChangeTypes ChangeType { get; set; }

  /// <summary>Gets or sets the name of the file or directory that changed.</summary>
  /// <returns>The name of the file or directory that changed.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the original name of the file or directory that was renamed.</summary>
  /// <returns>The original name of the file or directory that was renamed.</returns>
  public string OldName { get; set; }

  /// <summary>Gets or sets a value indicating whether the wait operation timed out.</summary>
  /// <returns>`true` if the `System.IO.FileSystemWatcher.WaitForChanged(System.IO.WatcherChangeTypes)` method timed out; otherwise, `false`.</returns>
  public bool TimedOut { get; set; }
}
