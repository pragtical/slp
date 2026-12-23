using System.IO;

/// <summary>Exposes instance methods for creating, moving, and enumerating through directories and subdirectories. This class cannot be inherited.</summary>
public class DirectoryInfo : FileSystemInfo {

  /// <summary>Gets a value indicating whether the directory exists.</summary>
  /// <returns>`true` if the directory exists; otherwise, `false`.</returns>
  public bool Exists { get; }

  /// <summary>Gets the name of this `System.IO.DirectoryInfo` instance.</summary>
  /// <returns>The directory name.</returns>
  public string Name { get; }

  /// <summary>Gets the parent directory of a specified subdirectory.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The parent directory, or `null` if the path is null or if the file path denotes a root (such as \, C:\, or \\server\share).</returns>
  public DirectoryInfo Parent { get; }

  /// <summary>Gets the root portion of the directory.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An object that represents the root of the directory.</returns>
  public DirectoryInfo Root { get; }

  /// <summary>Initializes a new instance of the `System.IO.DirectoryInfo` class on the specified path.</summary>
  /// <param name="path">A string specifying the path on which to create the `DirectoryInfo`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` contains invalid characters such as ", &lt;, &gt;, or |.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  public DirectoryInfo(string path);

  /// <summary>Creates a directory.</summary>
  /// <exception cref="T:System.IO.IOException">The directory cannot be created.</exception>
  public void Create();

  /// <summary>Creates a subdirectory or subdirectories on the specified path. The specified path can be relative to this instance of the `System.IO.DirectoryInfo` class.</summary>
  /// <param name="path">The specified path. This cannot be a different disk volume or Universal Naming Convention (UNC) name.</param>
  /// <exception cref="T:System.ArgumentException">`path` does not specify a valid file path or contains invalid `DirectoryInfo` characters.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">The subdirectory cannot be created. -or- A file already has the name specified by `path`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have code access permission to create the directory. -or- The caller does not have code access permission to read the directory described by the returned `System.IO.DirectoryInfo` object. This can occur when the `path` parameter describes an existing directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` contains a colon character (:) that is not part of a drive label ("C:\").</exception>
  /// <returns>The last directory specified in `path`.</returns>
  public DirectoryInfo CreateSubdirectory(string path);

  /// <summary>Deletes this `System.IO.DirectoryInfo` if it is empty.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">The directory contains a read-only file.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory described by this `System.IO.DirectoryInfo` object does not exist or could not be found.</exception>
  /// <exception cref="T:System.IO.IOException">The directory is not empty. -or- The directory is the application's current working directory. -or- There is an open handle on the directory, and the operating system is Windows XP or earlier. This open handle can result from enumerating directories. For more information, see How to: Enumerate Directories and Files.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void Delete();

  /// <summary>Deletes this instance of a `System.IO.DirectoryInfo`, specifying whether to delete subdirectories and files.</summary>
  /// <param name="recursive">`true` to delete this directory, its subdirectories, and all files; otherwise, `false`.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The directory contains a read-only file.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory described by this `System.IO.DirectoryInfo` object does not exist or could not be found.</exception>
  /// <exception cref="T:System.IO.IOException">The directory is read-only. -or- The directory contains one or more files or subdirectories and `recursive` is `false`. -or- The directory is the application's current working directory. -or- There is an open handle on the directory or on one of its files, and the operating system is Windows XP or earlier. This open handle can result from enumerating directories and files. For more information, see How to: Enumerate Directories and Files.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void Delete(bool recursive);

  /// <summary>Returns an enumerable collection of directory information in the current directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of directories in the current directory.</returns>
  public IEnumerable<DirectoryInfo> EnumerateDirectories();

  /// <summary>Returns an enumerable collection of directory information that matches a specified search pattern.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of directories that matches `searchPattern`.</returns>
  public IEnumerable<DirectoryInfo> EnumerateDirectories(string searchPattern);

  /// <summary>Returns an enumerable collection of directory information that matches the specified search pattern and enumeration options.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of directories that matches `searchPattern` and `enumerationOptions`.</returns>
  public IEnumerable<DirectoryInfo> EnumerateDirectories(string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns an enumerable collection of directory information that matches a specified search pattern and search subdirectory option.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or all subdirectories. The default value is `System.IO.SearchOption.TopDirectoryOnly`.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of directories that matches `searchPattern` and `searchOption`.</returns>
  public IEnumerable<DirectoryInfo> EnumerateDirectories(string searchPattern, SearchOption searchOption);

  /// <summary>Returns an enumerable collection of file information in the current directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of the files in the current directory.</returns>
  public IEnumerable<FileInfo> EnumerateFiles();

  /// <summary>Returns an enumerable collection of file information that matches a search pattern.</summary>
  /// <param name="searchPattern">The search string to match against the names of files. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of files that matches `searchPattern`.</returns>
  public IEnumerable<FileInfo> EnumerateFiles(string searchPattern);

  /// <summary>Returns an enumerable collection of file information that matches the specified search pattern and enumeration options.</summary>
  /// <param name="searchPattern">The search string to match against the names of files. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of files that matches `searchPattern` and `enumerationOptions`.</returns>
  public IEnumerable<FileInfo> EnumerateFiles(string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns an enumerable collection of file information that matches a specified search pattern and search subdirectory option.</summary>
  /// <param name="searchPattern">The search string to match against the names of files. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or all subdirectories. The default value is `System.IO.SearchOption.TopDirectoryOnly`.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of files that matches `searchPattern` and `searchOption`.</returns>
  public IEnumerable<FileInfo> EnumerateFiles(string searchPattern, SearchOption searchOption);

  /// <summary>Returns an enumerable collection of file system information in the current directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of file system information in the current directory.</returns>
  public IEnumerable<FileSystemInfo> EnumerateFileSystemInfos();

  /// <summary>Returns an enumerable collection of file system information that matches a specified search pattern.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of file system information objects that matches `searchPattern`.</returns>
  public IEnumerable<FileSystemInfo> EnumerateFileSystemInfos(string searchPattern);

  /// <summary>Returns an enumerable collection of file system information that matches the specified search pattern and enumeration options.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of file system information objects that matches `searchPattern` and `enumerationOptions`.</returns>
  public IEnumerable<FileSystemInfo> EnumerateFileSystemInfos(string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns an enumerable collection of file system information that matches a specified search pattern and search subdirectory option.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or all subdirectories. The default value is `System.IO.SearchOption.TopDirectoryOnly`.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of file system information objects that matches `searchPattern` and `searchOption`.</returns>
  public IEnumerable<FileSystemInfo> EnumerateFileSystemInfos(string searchPattern, SearchOption searchOption);

  /// <summary>Returns the subdirectories of the current directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `System.IO.DirectoryInfo` object is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An array of `System.IO.DirectoryInfo` objects.</returns>
  public DirectoryInfo[] GetDirectories();

  /// <summary>Returns an array of directories in the current `System.IO.DirectoryInfo` matching the given search criteria.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `searchPattern` contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `DirectoryInfo` matching `searchPattern`.</returns>
  public DirectoryInfo[] GetDirectories(string searchPattern);

  /// <summary>Returns an array of directories in the current `System.IO.DirectoryInfo` matching the specified search pattern and enumeration options.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `searchPattern` contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `DirectoryInfo` matching `searchPattern` and `enumerationOptions`.</returns>
  public DirectoryInfo[] GetDirectories(string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns an array of directories in the current `System.IO.DirectoryInfo` matching the given search criteria and using a value to determine whether to search subdirectories.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or all subdirectories.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `searchPattern` contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path encapsulated in the `DirectoryInfo` object is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `DirectoryInfo` matching `searchPattern`.</returns>
  public DirectoryInfo[] GetDirectories(string searchPattern, SearchOption searchOption);

  /// <summary>Returns a file list from the current directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is invalid, such as being on an unmapped drive.</exception>
  /// <returns>An array of type `System.IO.FileInfo`.</returns>
  public FileInfo[] GetFiles();

  /// <summary>Returns a file list from the current directory matching the given search pattern.</summary>
  /// <param name="searchPattern">The search string to match against the names of files. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `searchPattern` contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `System.IO.FileInfo`.</returns>
  public FileInfo[] GetFiles(string searchPattern);

  /// <summary>Returns a file list from the current directory matching the specified search pattern and enumeration options.</summary>
  /// <param name="searchPattern">The search string to match against the names of files. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `searchPattern` contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of strongly typed `System.IO.FileInfo` objects that match `searchPattern` and `enumerationOptions`.</returns>
  public FileInfo[] GetFiles(string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns a file list from the current directory matching the given search pattern and using a value to determine whether to search subdirectories.</summary>
  /// <param name="searchPattern">The search string to match against the names of files. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or all subdirectories.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `searchPattern` contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `System.IO.FileInfo`.</returns>
  public FileInfo[] GetFiles(string searchPattern, SearchOption searchOption);

  /// <summary>Returns an array of strongly typed `System.IO.FileSystemInfo` entries representing all the files and subdirectories in a directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of strongly typed `System.IO.FileSystemInfo` entries.</returns>
  public FileSystemInfo[] GetFileSystemInfos();

  /// <summary>Retrieves an array of strongly typed `System.IO.FileSystemInfo` objects representing the files and subdirectories that match the specified search criteria.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories and files. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `searchPattern` contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of strongly typed `FileSystemInfo` objects matching the search criteria.</returns>
  public FileSystemInfo[] GetFileSystemInfos(string searchPattern);

  /// <summary>Retrieves an array of strongly typed `System.IO.FileSystemInfo` objects representing the files and subdirectories that match the specified search pattern and enumeration options.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories and files. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `searchPattern` contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of strongly typed `FileSystemInfo` objects matching `searchPattern` and `enumerationOptions`.</returns>
  public FileSystemInfo[] GetFileSystemInfos(string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Retrieves an array of `System.IO.FileSystemInfo` objects that represent the files and subdirectories matching the specified search criteria.</summary>
  /// <param name="searchPattern">The search string to match against the names of directories and files. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or all subdirectories. The default value is `System.IO.SearchOption.TopDirectoryOnly`.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `searchPattern` contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of file system entries that match the search criteria.</returns>
  public FileSystemInfo[] GetFileSystemInfos(string searchPattern, SearchOption searchOption);

  /// <summary>Moves a `System.IO.DirectoryInfo` instance and its contents to a new path.</summary>
  /// <param name="destDirName">The name and path to which to move this directory. The destination cannot be another disk volume or a directory with the identical name. It can be an existing directory to which you want to add this directory as a subdirectory.</param>
  /// <exception cref="T:System.ArgumentNullException">`destDirName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`destDirName` is an empty string (''").</exception>
  /// <exception cref="T:System.IO.IOException">An attempt was made to move a directory to a different volume. -or- `destDirName` already exists. -or- You are not authorized to access this path. -or- The directory being moved and the destination directory have the same name.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The destination directory cannot be found.</exception>
  public void MoveTo(string destDirName);
}
