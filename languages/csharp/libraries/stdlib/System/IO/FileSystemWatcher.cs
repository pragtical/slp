using System.IO;

/// <summary>Listens to the file system change notifications and raises events when a directory, or file in a directory, changes.</summary>
public class FileSystemWatcher : Component {

  /// <summary>Gets or sets a value indicating whether the component is enabled.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.IO.FileSystemWatcher` object has been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Microsoft Windows NT or later.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The directory specified in `System.IO.FileSystemWatcher.Path` could not be found.</exception>
  /// <exception cref="T:System.ArgumentException">`System.IO.FileSystemWatcher.Path` has not been set or is invalid.</exception>
  /// <returns>`true` if the component is enabled; otherwise, `false`. The default is `false`. If you are using the component on a designer in Visual Studio 2005, the default is `true`.</returns>
  public bool EnableRaisingEvents { get; set; }

  /// <summary>Gets or sets the filter string used to determine what files are monitored in a directory.</summary>
  /// <returns>The filter string. The default is "*.*" (Watches all files.)</returns>
  public string Filter { get; set; }

  /// <summary>Gets the collection of all the filters used to determine what files are monitored in a directory.</summary>
  /// <returns>A filter collection.</returns>
  public Collection<string> Filters { get; }

  /// <summary>Gets or sets a value indicating whether subdirectories within the specified path should be monitored.</summary>
  /// <returns>`true` if you want to monitor subdirectories; otherwise, `false`. The default is `false`.</returns>
  public bool IncludeSubdirectories { get; set; }

  /// <summary>Gets or sets the size (in bytes) of the internal buffer.</summary>
  /// <returns>The internal buffer size in bytes. The default is 8192 (8 KB).</returns>
  public int InternalBufferSize { get; set; }

  /// <summary>Gets or sets the type of changes to watch for.</summary>
  /// <exception cref="T:System.ArgumentException">The value is not a valid bitwise OR combination of the `System.IO.NotifyFilters` values.</exception>
  /// <exception cref="T:System.ComponentModel.InvalidEnumArgumentException">The value that is being set is not valid.</exception>
  /// <returns>One of the `System.IO.NotifyFilters` values. The default is the bitwise OR combination of `LastWrite`, `FileName`, and `DirectoryName`.</returns>
  public NotifyFilters NotifyFilter { get; set; }

  /// <summary>Gets or sets the path of the directory to watch.</summary>
  /// <exception cref="T:System.ArgumentException">The specified path does not exist or could not be found. -or- The specified path contains wildcard characters. -or- The specified path contains invalid path characters.</exception>
  /// <returns>The path to monitor. The default is an empty string ("").</returns>
  public string Path { get; set; }

  /// <summary>Gets or sets an `System.ComponentModel.ISite` for the `System.IO.FileSystemWatcher`.</summary>
  /// <returns>An `System.ComponentModel.ISite` for the `System.IO.FileSystemWatcher`.</returns>
  public ISite Site { get; set; }

  /// <summary>Gets or sets the object used to marshal the event handler calls issued as a result of a directory change.</summary>
  /// <returns>The `System.ComponentModel.ISynchronizeInvoke` that represents the object used to marshal the event handler calls issued as a result of a directory change. The default is `null`.</returns>
  public ISynchronizeInvoke SynchronizingObject { get; set; }

  /// <summary>Occurs when a file or directory in the specified `System.IO.FileSystemWatcher.Path` is changed.</summary>
  public event FileSystemEventHandler Changed;

  /// <summary>Occurs when a file or directory in the specified `System.IO.FileSystemWatcher.Path` is created.</summary>
  public event FileSystemEventHandler Created;

  /// <summary>Occurs when a file or directory in the specified `System.IO.FileSystemWatcher.Path` is deleted.</summary>
  public event FileSystemEventHandler Deleted;

  /// <summary>Occurs when the instance of `System.IO.FileSystemWatcher` is unable to continue monitoring changes or when the internal buffer overflows.</summary>
  public event ErrorEventHandler Error;

  /// <summary>Occurs when a file or directory in the specified `System.IO.FileSystemWatcher.Path` is renamed.</summary>
  public event RenamedEventHandler Renamed;

  /// <summary>Initializes a new instance of the `System.IO.FileSystemWatcher` class.</summary>
  public FileSystemWatcher();

  /// <summary>Initializes a new instance of the `System.IO.FileSystemWatcher` class, given the specified directory to monitor.</summary>
  /// <param name="path">The directory to monitor, in standard or Universal Naming Convention (UNC) notation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `path` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `path` parameter is an empty string (""). -or- The path specified through the `path` parameter does not exist.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` is too long.</exception>
  public FileSystemWatcher(string path);

  /// <summary>Initializes a new instance of the `System.IO.FileSystemWatcher` class, given the specified directory and type of files to monitor.</summary>
  /// <param name="path">The directory to monitor, in standard or Universal Naming Convention (UNC) notation.</param>
  /// <param name="filter">The type of files to watch. For example, "*.txt" watches for changes to all text files.</param>
  /// <exception cref="T:System.ArgumentNullException">The `path` parameter is `null`. -or- The `filter` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `path` parameter is an empty string (""). -or- The path specified through the `path` parameter does not exist.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` is too long.</exception>
  public FileSystemWatcher(string path, string filter);

  /// <summary>Begins the initialization of a `System.IO.FileSystemWatcher` used on a form or used by another component. The initialization occurs at run time.</summary>
  public void BeginInit();

  /// <summary>Ends the initialization of a `System.IO.FileSystemWatcher` used on a form or used by another component. The initialization occurs at run time.</summary>
  public void EndInit();

  /// <summary>A synchronous method that returns a structure that contains specific information on the change that occurred, given the type of change you want to monitor.</summary>
  /// <param name="changeType">The `System.IO.WatcherChangeTypes` to watch for.</param>
  /// <returns>A `System.IO.WaitForChangedResult` that contains specific information on the change that occurred.</returns>
  public WaitForChangedResult WaitForChanged(WatcherChangeTypes changeType);

  /// <summary>A synchronous method that returns a structure that contains specific information on the change that occurred, given the type of change you want to monitor and the time (in milliseconds) to wait before timing out.</summary>
  /// <param name="changeType">The `System.IO.WatcherChangeTypes` to watch for.</param>
  /// <param name="timeout">The time (in milliseconds) to wait before timing out.</param>
  /// <returns>A `System.IO.WaitForChangedResult` that contains specific information on the change that occurred.</returns>
  public WaitForChangedResult WaitForChanged(WatcherChangeTypes changeType, int timeout);

  /// <summary>Synchronously returns a structure that contains specific information on the change that occurred, given the type of change to monitor.</summary>
  /// <param name="changeType">The `System.IO.WatcherChangeTypes` to watch for.</param>
  /// <param name="timeout">The amount of time to wait before timing out.</param>
  /// <returns>A `System.IO.WaitForChangedResult` that contains specific information on the change that occurred.</returns>
  public WaitForChangedResult WaitForChanged(WatcherChangeTypes changeType, TimeSpan timeout);
}
