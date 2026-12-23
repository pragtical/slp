using System.IO;

/// <summary>Provides properties and instance methods for the creation, copying, deletion, moving, and opening of files, and aids in the creation of `System.IO.FileStream` objects. This class cannot be inherited.</summary>
public class FileInfo : FileSystemInfo {

  /// <summary>Gets an instance of the parent directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A `System.IO.DirectoryInfo` object representing the parent directory of this file.</returns>
  public DirectoryInfo Directory { get; }

  /// <summary>Gets a string representing the directory's full path.</summary>
  /// <exception cref="T:System.ArgumentNullException">`null` was passed in for the directory name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The fully qualified path name exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A string representing the directory's full path.</returns>
  public string DirectoryName { get; }

  /// <summary>Gets a value indicating whether a file exists.</summary>
  /// <returns>`true` if the file exists; `false` if the file does not exist or if the file is a directory.</returns>
  public bool Exists { get; }

  /// <summary>Gets or sets a value that determines if the current file is read only.</summary>
  /// <exception cref="T:System.IO.FileNotFoundException">The file described by the current `System.IO.FileInfo` object could not be found when trying to set the IsReadOnly property. (Note that getting this property for a nonexistent file will not throw an exception, but rather returns `true`.)</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">This operation is not supported on the current platform. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">The user does not have write permission, but attempted to set this property to `false`.</exception>
  /// <returns>`true` if the current file is read only or could not be found; otherwise, `false`.</returns>
  public bool IsReadOnly { get; set; }

  /// <summary>Gets the size, in bytes, of the current file.</summary>
  /// <exception cref="T:System.IO.IOException">`System.IO.FileSystemInfo.Refresh` cannot update the state of the file or directory.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist. -or- The `Length` property is called for a directory.</exception>
  /// <returns>The size of the current file in bytes.</returns>
  public long Length { get; }

  /// <summary>Gets the name of the file.</summary>
  /// <returns>The name of the file.</returns>
  public string Name { get; }

  /// <summary>Initializes a new instance of the `System.IO.FileInfo` class, which acts as a wrapper for a file path.</summary>
  /// <param name="fileName">The fully qualified name of the new file, or the relative file name. Do not end the path with the directory separator character.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileName` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: The file name is empty, contains only white spaces, or contains invalid characters.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to `fileName` is denied.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`fileName` contains a colon (:) in the middle of the string.</exception>
  public FileInfo(string fileName);

  /// <summary>Creates a `System.IO.StreamWriter` that appends text to the file represented by this instance of the `System.IO.FileInfo`.</summary>
  /// <returns>A new `StreamWriter`.</returns>
  public StreamWriter AppendText();

  /// <summary>Copies an existing file to a new file, disallowing the overwriting of an existing file.</summary>
  /// <param name="destFileName">The name of the new file to copy to.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `destFileName` is empty, contains only white spaces, or contains invalid characters.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurs, or the destination file already exists.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destFileName` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">A directory path is passed in, or the file is being moved to a different drive.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory specified in `destFileName` does not exist.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`destFileName` contains a colon (:) within the string but does not specify the volume.</exception>
  /// <returns>A new file with a fully qualified path.</returns>
  public FileInfo CopyTo(string destFileName);

  /// <summary>Copies an existing file to a new file, allowing the overwriting of an existing file.</summary>
  /// <param name="destFileName">The name of the new file to copy to.</param>
  /// <param name="overwrite">`true` to allow an existing file to be overwritten; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `destFileName` is empty, contains only white spaces, or contains invalid characters.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurs, or the destination file already exists and `overwrite` is `false`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory specified in `destFileName` does not exist.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">A directory path is passed in, or the file is being moved to a different drive.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`destFileName` contains a colon (:) in the middle of the string.</exception>
  /// <returns>A new file, or an overwrite of an existing file if `overwrite` is `true`. If the file exists and `overwrite` is `false`, an `System.IO.IOException` is thrown.</returns>
  public FileInfo CopyTo(string destFileName, bool overwrite);

  /// <summary>Creates a file.</summary>
  /// <returns>A new file.</returns>
  public FileStream Create();

  /// <summary>Call `CreateAsHardLink(pathToTarget)`.</summary>
  public void CreateAsHardLink(string pathToTarget);

  /// <summary>Creates a `System.IO.StreamWriter` that writes a new text file.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">The file name is a directory.</exception>
  /// <exception cref="T:System.IO.IOException">The disk is read-only.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A new `StreamWriter`.</returns>
  public StreamWriter CreateText();

  /// <summary>Decrypts a file that was encrypted by the current account using the `System.IO.FileInfo.Encrypt` method.</summary>
  /// <exception cref="T:System.IO.DriveNotFoundException">An invalid drive was specified.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file described by the current `System.IO.FileInfo` object could not be found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.NotSupportedException">The file system is not NTFS.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Microsoft Windows NT or later.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The file described by the current `System.IO.FileInfo` object is read-only. -or- This operation is not supported on the current platform. -or- The caller does not have the required permission.</exception>
  public void Decrypt();

  /// <summary>Permanently deletes a file.</summary>
  /// <exception cref="T:System.IO.IOException">The target file is open or memory-mapped on a computer running Microsoft Windows NT. -or- There is an open handle on the file, and the operating system is Windows XP or earlier. This open handle can result from enumerating directories and files. For more information, see How to: Enumerate Directories and Files.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The path is a directory.</exception>
  public void Delete();

  /// <summary>Encrypts a file so that only the account used to encrypt the file can decrypt it.</summary>
  /// <exception cref="T:System.IO.DriveNotFoundException">An invalid drive was specified.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file described by the current `System.IO.FileInfo` object could not be found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.NotSupportedException">The file system is not NTFS.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Microsoft Windows NT or later.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The file described by the current `System.IO.FileInfo` object is read-only. -or- This operation is not supported on the current platform. -or- The caller does not have the required permission.</exception>
  public void Encrypt();

  /// <summary>Moves a specified file to a new location, providing the option to specify a new file name.</summary>
  /// <param name="destFileName">The path to move the file to, which can specify a different file name.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs, such as the destination file already exists or the destination device is not ready.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destFileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `destFileName` is empty, contains only white spaces, or contains invalid characters.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`destFileName` is read-only or is a directory.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file is not found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`destFileName` contains a colon (:) in the middle of the string.</exception>
  public void MoveTo(string destFileName);

  /// <summary>Moves a specified file to a new location, providing the options to specify a new file name and to overwrite the destination file if it already exists.</summary>
  /// <param name="destFileName">The path to move the file to, which can specify a different file name.</param>
  /// <param name="overwrite">`true` to overwrite the destination file if it already exists; `false` otherwise.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred, such as the destination device is not ready.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destFileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `destFileName` is empty, contains only white spaces, or contains invalid characters.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`destFileName` is read-only or is a directory.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file is not found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`destFileName` contains a colon (:) in the middle of the string.</exception>
  public void MoveTo(string destFileName, bool overwrite);

  /// <summary>Opens a file in the specified mode.</summary>
  /// <param name="mode">A `System.IO.FileMode` constant specifying the mode (for example, `Open` or `Append`) in which to open the file.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The file is not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The file is read-only or is a directory.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">The file is already open.</exception>
  /// <returns>A file opened in the specified mode, with read/write access and unshared.</returns>
  public FileStream Open(FileMode mode);

  /// <summary>Opens a file in the specified mode with read, write, or read/write access.</summary>
  /// <param name="mode">A `System.IO.FileMode` constant specifying the mode (for example, `Open` or `Append`) in which to open the file.</param>
  /// <param name="access">A `System.IO.FileAccess` constant specifying whether to open the file with `Read`, `Write`, or `ReadWrite` file access.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file is not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`System.IO.FileInfo.Name` is read-only or is a directory.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">The file is already open.</exception>
  /// <exception cref="T:System.ArgumentException">`System.IO.FileInfo.Name` is empty or contains only white spaces.</exception>
  /// <exception cref="T:System.ArgumentNullException">One or more arguments is null.</exception>
  /// <returns>A `System.IO.FileStream` object opened in the specified mode and access, and unshared.</returns>
  public FileStream Open(FileMode mode, FileAccess access);

  /// <summary>Opens a file in the specified mode with read, write, or read/write access and the specified sharing option.</summary>
  /// <param name="mode">A `System.IO.FileMode` constant specifying the mode (for example, `Open` or `Append`) in which to open the file.</param>
  /// <param name="access">A `System.IO.FileAccess` constant specifying whether to open the file with `Read`, `Write`, or `ReadWrite` file access.</param>
  /// <param name="share">A `System.IO.FileShare` constant specifying the type of access other `FileStream` objects have to this file.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file is not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`System.IO.FileInfo.Name` is read-only or is a directory.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">The file is already open.</exception>
  /// <exception cref="T:System.ArgumentException">`System.IO.FileInfo.Name` is empty or contains only white spaces.</exception>
  /// <exception cref="T:System.ArgumentNullException">One or more arguments is null.</exception>
  /// <returns>A `System.IO.FileStream` object opened with the specified mode, access, and sharing options.</returns>
  public FileStream Open(FileMode mode, FileAccess access, FileShare share);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class with the specified creation mode, read/write and sharing permission, the access other FileStreams can have to the same file, the buffer size, additional file options and the allocation size.</summary>
  /// <param name="options">An object that describes optional `System.IO.FileStream` parameters to use.</param>
  /// <returns>A `System.IO.FileStream` that wraps the opened file.</returns>
  public FileStream Open(FileStreamOptions options);

  /// <summary>Creates a read-only `System.IO.FileStream`.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">`System.IO.FileInfo.Name` is read-only or is a directory.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">The file is already open.</exception>
  /// <returns>A new read-only `System.IO.FileStream` object.</returns>
  public FileStream OpenRead();

  /// <summary>Creates a `System.IO.StreamReader` with UTF8 encoding that reads from an existing text file.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file is not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`System.IO.FileInfo.Name` is read-only or is a directory.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <returns>A new `StreamReader` with UTF8 encoding.</returns>
  public StreamReader OpenText();

  /// <summary>Creates a write-only `System.IO.FileStream`.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">The path specified when creating an instance of the `System.IO.FileInfo` object is read-only or is a directory.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified when creating an instance of the `System.IO.FileInfo` object is invalid, such as being on an unmapped drive.</exception>
  /// <returns>A write-only unshared `System.IO.FileStream` object for a new or existing file.</returns>
  public FileStream OpenWrite();

  /// <summary>Replaces the contents of a specified file with the file described by the current `System.IO.FileInfo` object, deleting the original file and creating a backup of the replaced file.</summary>
  /// <param name="destinationFileName">The name of a file to replace with the current file.</param>
  /// <param name="destinationBackupFileName">The name of a file with which to create a backup of the file described by the `destinationFileName` parameter.</param>
  /// <exception cref="T:System.ArgumentException">The path described by the `destinationFileName` parameter was not of a legal form. -or- The path described by the `destinationBackupFileName` parameter was not of a legal form.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `destinationFileName` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file described by the current `System.IO.FileInfo` object could not be found. -or- The file described by the `destinationFileName` parameter could not be found.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Microsoft Windows NT or later.</exception>
  /// <returns>A `System.IO.FileInfo` object that encapsulates information about the file described by the `destinationFileName` parameter.</returns>
  public FileInfo Replace(string destinationFileName, string destinationBackupFileName);

  /// <summary>Replaces the contents of a specified file with the file described by the current `System.IO.FileInfo` object, deleting the original file, and creating a backup of the replaced file. Also specifies whether to ignore merge errors.</summary>
  /// <param name="destinationFileName">The name of a file to replace with the current file.</param>
  /// <param name="destinationBackupFileName">The name of a file with which to create a backup of the file described by the `destinationFileName` parameter.</param>
  /// <param name="ignoreMetadataErrors">`true` to ignore merge errors (such as attributes and ACLs) from the replaced file to the replacement file; otherwise `false`.</param>
  /// <exception cref="T:System.ArgumentException">The path described by the `destinationFileName` parameter was not of a legal form. -or- The path described by the `destinationBackupFileName` parameter was not of a legal form.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `destinationFileName` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file described by the current `System.IO.FileInfo` object could not be found. -or- The file described by the `destinationFileName` parameter could not be found.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Microsoft Windows NT or later.</exception>
  /// <returns>A `System.IO.FileInfo` object that encapsulates information about the file described by the `destinationFileName` parameter.</returns>
  public FileInfo Replace(string destinationFileName, string destinationBackupFileName, bool ignoreMetadataErrors);
}
