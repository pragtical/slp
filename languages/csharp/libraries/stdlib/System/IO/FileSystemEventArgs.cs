using System.IO;

/// <summary>Provides data for the directory events: `System.IO.FileSystemWatcher.Changed`, `System.IO.FileSystemWatcher.Created`, `System.IO.FileSystemWatcher.Deleted`.</summary>
public class FileSystemEventArgs : EventArgs {

  /// <summary>Gets the type of directory event that occurred.</summary>
  /// <returns>One of the `System.IO.WatcherChangeTypes` values that represents the kind of change detected in the file system.</returns>
  public WatcherChangeTypes ChangeType { get; }

  /// <summary>Gets the fully qualified path of the affected file or directory.</summary>
  /// <returns>The path of the affected file or directory.</returns>
  public string FullPath { get; }

  /// <summary>Gets the name of the affected file or directory.</summary>
  /// <returns>The name of the affected file or directory.</returns>
  public string Name { get; }

  /// <summary>Initializes a new instance of the `System.IO.FileSystemEventArgs` class.</summary>
  /// <param name="changeType">One of the `System.IO.WatcherChangeTypes` values, which represents the kind of change detected in the file system.</param>
  /// <param name="directory">The root directory of the affected file or directory.</param>
  /// <param name="name">The name of the affected file or directory.</param>
  public FileSystemEventArgs(WatcherChangeTypes changeType, string directory, string name);
}
