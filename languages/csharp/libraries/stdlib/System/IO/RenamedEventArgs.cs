using System.IO;

/// <summary>Provides data for the `System.IO.FileSystemWatcher.Renamed` event.</summary>
public class RenamedEventArgs : FileSystemEventArgs {

  /// <summary>Gets the previous fully qualified path of the affected file or directory.</summary>
  /// <returns>The previous fully qualified path of the affected file or directory.</returns>
  public string OldFullPath { get; }

  /// <summary>Gets the old name of the affected file or directory.</summary>
  /// <returns>The previous name of the affected file or directory.</returns>
  public string OldName { get; }

  /// <summary>Initializes a new instance of the `System.IO.RenamedEventArgs` class.</summary>
  /// <param name="changeType">One of the `System.IO.WatcherChangeTypes` values.</param>
  /// <param name="directory">The name of the affected file or directory.</param>
  /// <param name="name">The name of the affected file or directory.</param>
  /// <param name="oldName">The old name of the affected file or directory.</param>
  public RenamedEventArgs(WatcherChangeTypes changeType, string directory, string name, string oldName);
}
