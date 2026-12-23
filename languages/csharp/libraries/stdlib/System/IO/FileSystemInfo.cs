using System.IO;

/// <summary>Provides the base class for both `System.IO.FileInfo` and `System.IO.DirectoryInfo` objects.</summary>
public class FileSystemInfo : MarshalByRefObject {

  /// <summary>Gets or sets the attributes for the current file or directory.</summary>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified file doesn't exist. Only thrown when setting the property value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid. For example, it's on an unmapped drive. Only thrown when setting the property value.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller doesn't have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">.NET Core and .NET 5+ only: The user attempts to set an attribute value but doesn't have write permission.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.ArgumentException">The caller attempts to set an invalid file attribute. -or- .NET Framework only: The user attempts to set an attribute value but doesn't have write permission.</exception>
  /// <exception cref="T:System.IO.IOException">`System.IO.FileSystemInfo.Refresh` cannot initialize the data.</exception>
  /// <returns>`System.IO.FileAttributes` of the current `System.IO.FileSystemInfo`.</returns>
  public FileAttributes Attributes { get; set; }

  /// <summary>Gets or sets the creation time of the current file or directory.</summary>
  /// <exception cref="T:System.IO.IOException">`System.IO.FileSystemInfo.Refresh` cannot initialize the data.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid; for example, it is on an unmapped drive.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The caller attempts to set an invalid creation time.</exception>
  /// <returns>The creation date and time of the current `System.IO.FileSystemInfo` object.</returns>
  public DateTime CreationTime { get; set; }

  /// <summary>Gets or sets the creation time, in coordinated universal time (UTC), of the current file or directory.</summary>
  /// <exception cref="T:System.IO.IOException">`System.IO.FileSystemInfo.Refresh` cannot initialize the data.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid; for example, it is on an unmapped drive.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The caller attempts to set an invalid creation time.</exception>
  /// <returns>The creation date and time in UTC format of the current `System.IO.FileSystemInfo` object.</returns>
  public DateTime CreationTimeUtc { get; set; }

  /// <summary>Gets a value indicating whether the file or directory exists.</summary>
  /// <returns>`true` if the file or directory exists; otherwise, `false`.</returns>
  public bool Exists { get; }

  /// <summary>Gets the extension part of the file name, including the leading dot `.` even if it is the entire file name, or an empty string if no extension is present.</summary>
  /// <returns>A string containing the `System.IO.FileSystemInfo` extension.</returns>
  public string Extension { get; }

  /// <summary>Gets the full path of the directory or file.</summary>
  /// <exception cref="T:System.IO.PathTooLongException">The fully qualified path and file name exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A string containing the full path.</returns>
  public string FullName { get; }

  /// <summary>Gets or sets the time the current file or directory was last accessed.</summary>
  /// <exception cref="T:System.IO.IOException">`System.IO.FileSystemInfo.Refresh` cannot initialize the data.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The caller attempts to set an invalid access time</exception>
  /// <returns>The time that the current file or directory was last accessed.</returns>
  public DateTime LastAccessTime { get; set; }

  /// <summary>Gets or sets the time, in coordinated universal time (UTC), that the current file or directory was last accessed.</summary>
  /// <exception cref="T:System.IO.IOException">`System.IO.FileSystemInfo.Refresh` cannot initialize the data.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The caller attempts to set an invalid access time.</exception>
  /// <returns>The UTC time that the current file or directory was last accessed.</returns>
  public DateTime LastAccessTimeUtc { get; set; }

  /// <summary>Gets or sets the time when the current file or directory was last written to.</summary>
  /// <exception cref="T:System.IO.IOException">`System.IO.FileSystemInfo.Refresh` cannot initialize the data.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The caller attempts to set an invalid write time.</exception>
  /// <returns>The time the current file was last written.</returns>
  public DateTime LastWriteTime { get; set; }

  /// <summary>Gets or sets the time, in coordinated universal time (UTC), when the current file or directory was last written to.</summary>
  /// <exception cref="T:System.IO.IOException">`System.IO.FileSystemInfo.Refresh` cannot initialize the data.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The caller attempts to set an invalid write time.</exception>
  /// <returns>The UTC time when the current file was last written to.</returns>
  public DateTime LastWriteTimeUtc { get; set; }

  /// <summary>Gets the target path of the link located in `System.IO.FileSystemInfo.FullName`, or `null` if this `System.IO.FileSystemInfo` instance doesn't represent a link.</summary>
  /// <returns>The target path of the link located in `System.IO.FileSystemInfo.FullName`, or `null` if this `System.IO.FileSystemInfo` instance doesn't represent a link.</returns>
  public string LinkTarget { get; }

  /// <summary>For files, gets the name of the file. For directories, gets the name of the last directory in the hierarchy if a hierarchy exists. Otherwise, the `Name` property gets the name of the directory.</summary>
  /// <returns>A string that is the name of the parent directory, the name of the last directory in the hierarchy, or the name of a file, including the file name extension.</returns>
  public string Name { get; }

  /// <summary>Gets or sets the Unix file mode for the current file or directory.</summary>
  /// <exception cref="T:System.ArgumentException">The file mode is invalid.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid. Only thrown when setting the property value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified file doesn't exist. Only thrown when setting the property value.</exception>
  /// <exception cref="T:System.IO.IOException">`System.IO.FileSystemInfo.Refresh` cannot initialize the data.</exception>
  /// <returns>`System.IO.UnixFileMode` of the current `System.IO.FileSystemInfo`.</returns>
  public UnixFileMode UnixFileMode { get; set; }

  /// <summary>Creates a symbolic link located in `System.IO.FileSystemInfo.FullName` that points to the specified `pathToTarget`.</summary>
  /// <param name="pathToTarget">The path of the symbolic link target.</param>
  /// <exception cref="T:System.ArgumentNullException">`pathToTarget` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pathToTarget` is empty. -or- `pathToTarget` contains invalid path characters.</exception>
  /// <exception cref="T:System.IO.IOException">A file or directory already exists in the location of `System.IO.FileSystemInfo.FullName`. -or- An I/O error occurred.</exception>
  public void CreateAsSymbolicLink(string pathToTarget);

  /// <summary>Deletes a file or directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid; for example, it is on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">There is an open handle on the file or directory, and the operating system is Windows XP or earlier. This open handle can result from enumerating directories and files. For more information, see How to: Enumerate Directories and Files.</exception>
  public void Delete();

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the file name and additional exception information.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` that holds the serialized object data about the exception being thrown.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` that contains contextual information about the source or destination.</param>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Refreshes the state of the object.</summary>
  /// <exception cref="T:System.IO.IOException">A device such as a disk drive is not ready.</exception>
  public void Refresh();

  /// <summary>Gets the target of the specified link.</summary>
  /// <param name="returnFinalTarget">`true` to follow links to the final target; `false` to return the immediate next link.</param>
  /// <exception cref="T:System.IO.IOException">The file or directory does not exist. -or- There are too many levels of symbolic links.</exception>
  /// <returns>A `System.IO.FileSystemInfo` instance if the link exists, independently if the target exists or not; `null` if this file or directory is not a link.</returns>
  public FileSystemInfo ResolveLinkTarget(bool returnFinalTarget);

  /// <summary>Returns the original path. Use the `System.IO.FileSystemInfo.FullName` or `System.IO.FileSystemInfo.Name` properties for the full path or file/directory name.</summary>
  /// <returns>A string with the original path.</returns>
  public string ToString();
}
