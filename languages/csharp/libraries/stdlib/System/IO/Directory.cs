using System.IO;

/// <summary>Exposes static methods for creating, moving, and enumerating through directories and subdirectories. This class cannot be inherited.</summary>
public class Directory {

  /// <summary>Creates all directories and subdirectories in the specified path unless they already exist.</summary>
  /// <param name="path">The directory to create.</param>
  /// <exception cref="T:System.IO.IOException">The directory specified by `path` is a file. -or- The network name is not known.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `path` is prefixed with, or contains, only a colon character (:).</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.NotSupportedException">`path` contains a colon character (:) that is not part of a drive label ("C:\").</exception>
  /// <returns>An object that represents the directory at the specified path. This object is returned regardless of whether a directory at the specified path already exists.</returns>
  public static DirectoryInfo CreateDirectory(string path);

  /// <summary>Creates all directories and subdirectories in the specified path with the specified permissions unless they already exist.</summary>
  /// <param name="path">The directory to create.</param>
  /// <param name="unixCreateMode">A bitwise combination of the enumeration values that specifies the Unix file mode used to create directories.</param>
  /// <exception cref="T:System.ArgumentException">`path` is a zero-length string, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The file mode is invalid.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">A component of the `path` is not a directory.</exception>
  /// <returns>An object that represents the directory at the specified path. This object is returned regardless of whether a directory at the specified path already exists.</returns>
  public static DirectoryInfo CreateDirectory(string path, UnixFileMode unixCreateMode);

  /// <summary>Creates a directory symbolic link identified by `path` that points to `pathToTarget`.</summary>
  /// <param name="path">The path where the symbolic link should be created.</param>
  /// <param name="pathToTarget">The target directory of the symbolic link.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` or `pathToTarget` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` or `pathToTarget` is empty. -or- `path` or `pathToTarget` contains invalid path characters.</exception>
  /// <exception cref="T:System.IO.IOException">A file or directory already exists in the location of `path`. -or- An I/O error occurred.</exception>
  /// <returns>A `System.IO.DirectoryInfo` instance that wraps the newly created directory symbolic link.</returns>
  public static FileSystemInfo CreateSymbolicLink(string path, string pathToTarget);

  /// <summary>Creates a uniquely named, empty directory in the current user's temporary directory.</summary>
  /// <param name="prefix">An optional string to add to the beginning of the subdirectory name.</param>
  /// <exception cref="T:System.ArgumentException">`prefix` contains a directory separator.</exception>
  /// <exception cref="T:System.IO.IOException">A new directory cannot be created.</exception>
  /// <returns>An object that represents the directory that was created.</returns>
  public static DirectoryInfo CreateTempSubdirectory(string prefix = default);

  /// <summary>Deletes an empty directory from a specified path.</summary>
  /// <param name="path">The name of the empty directory to remove. This directory must be writable and empty.</param>
  /// <exception cref="T:System.IO.IOException">A file with the same name and location specified by `path` exists. -or- The directory is the application's current working directory. -or- The directory specified by `path` is not empty. -or- The directory is read-only or contains a read-only file. -or- The directory is being used by another process.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` does not exist or could not be found. -or- The specified path is invalid (for example, it is on an unmapped drive).</exception>
  public static void Delete(string path);

  /// <summary>Deletes the specified directory and, if indicated, any subdirectories and files in the directory.</summary>
  /// <param name="path">The name of the directory to remove.</param>
  /// <param name="recursive">`true` to remove directories, subdirectories, and files in `path`; otherwise, `false`.</param>
  /// <exception cref="T:System.IO.IOException">A file with the same name and location specified by `path` exists. -or- The directory specified by `path` is read-only, or `recursive` is `false` and `path` is not an empty directory. -or- The directory is the application's current working directory. -or- The directory contains a read-only file. -or- The directory is being used by another process.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` does not exist or could not be found. -or- The specified path is invalid (for example, it is on an unmapped drive).</exception>
  public static void Delete(string path, bool recursive);

  /// <summary>Returns an enumerable collection of directory full names in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of the full names (including paths) for the directories in the directory specified by `path`.</returns>
  public static IEnumerable<string> EnumerateDirectories(string path);

  /// <summary>Returns an enumerable collection of directory full names that match a search pattern in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of directories in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`. -or- `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of the full names (including paths) for the directories in the directory specified by `path` and that match the specified search pattern.</returns>
  public static IEnumerable<string> EnumerateDirectories(string path, string searchPattern);

  /// <summary>Returns an enumerable collection of the directory full names that match a search pattern in a specified path, and optionally searches subdirectories.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of directories in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of the full names (including paths) for the directories in the directory specified by `path` and that match the specified search pattern and enumeration options.</returns>
  public static IEnumerable<string> EnumerateDirectories(string path, string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns an enumerable collection of directory full names that match a search pattern in a specified path, and optionally searches subdirectories.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of directories in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or should include all subdirectories. The default value is `System.IO.SearchOption.TopDirectoryOnly`.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`. -or- `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of the full names (including paths) for the directories in the directory specified by `path` and that match the specified search pattern and search option.</returns>
  public static IEnumerable<string> EnumerateDirectories(string path, string searchPattern, SearchOption searchOption);

  /// <summary>Returns an enumerable collection of full file names in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of the full names (including paths) for the files in the directory specified by `path`.</returns>
  public static IEnumerable<string> EnumerateFiles(string path);

  /// <summary>Returns an enumerable collection of full file names that match a search pattern in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`. -or- `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of the full names (including paths) for the files in the directory specified by `path` and that match the specified search pattern.</returns>
  public static IEnumerable<string> EnumerateFiles(string path, string searchPattern);

  /// <summary>Returns an enumerable collection of full file names that match a search pattern and enumeration options in a specified path, and optionally searches subdirectories.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`. -or- `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of the full names (including paths) for the files in the directory specified by `path` and that match the specified search pattern and enumeration options.</returns>
  public static IEnumerable<string> EnumerateFiles(string path, string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns an enumerable collection of full file names that match a search pattern in a specified path, and optionally searches subdirectories.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or should include all subdirectories. The default value is `System.IO.SearchOption.TopDirectoryOnly`.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`. -or- `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of the full names (including paths) for the files in the directory specified by `path` and that match the specified search pattern and search option.</returns>
  public static IEnumerable<string> EnumerateFiles(string path, string searchPattern, SearchOption searchOption);

  /// <summary>Returns an enumerable collection of file names and directory names in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of file-system entries in the directory specified by `path`.</returns>
  public static IEnumerable<string> EnumerateFileSystemEntries(string path);

  /// <summary>Returns an enumerable collection of file names and directory names that match a search pattern in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of file-system entries in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`. -or- `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of file-system entries in the directory specified by `path` and that match the specified search pattern.</returns>
  public static IEnumerable<string> EnumerateFileSystemEntries(string path, string searchPattern);

  /// <summary>Returns an enumerable collection of file names and directory names that match a search pattern and enumeration options in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files and directories in `path`. This parameter can contain a combination of valid literal and wildcard characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`. -or- `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of file-system entries in the directory specified by `path`, that match the specified search pattern and the specified enumeration options.</returns>
  public static IEnumerable<string> EnumerateFileSystemEntries(string path, string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns an enumerable collection of file names and directory names that match a search pattern in a specified path, and optionally searches subdirectories.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against file-system entries in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or should include all subdirectories. The default value is `System.IO.SearchOption.TopDirectoryOnly`.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`. -or- `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An enumerable collection of file-system entries in the directory specified by `path` and that match the specified search pattern and option.</returns>
  public static IEnumerable<string> EnumerateFileSystemEntries(string path, string searchPattern, SearchOption searchOption);

  /// <summary>Determines whether the given path refers to an existing directory on disk.</summary>
  /// <param name="path">The path to test.</param>
  /// <returns>`true` if `path` refers to an existing directory; `false` if the directory does not exist or an error occurs when trying to determine if the specified directory exists.</returns>
  public static bool Exists(string path);

  /// <summary>Gets the creation date and time of a directory.</summary>
  /// <param name="path">The path of the directory.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <returns>A structure that is set to the creation date and time for the specified directory. This value is expressed in local time.</returns>
  public static DateTime GetCreationTime(string path);

  /// <summary>Gets the creation date and time, in Coordinated Universal Time (UTC) format, of a directory.</summary>
  /// <param name="path">The path of the directory.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <returns>A structure that is set to the creation date and time for the specified directory. This value is expressed in UTC time.</returns>
  public static DateTime GetCreationTimeUtc(string path);

  /// <summary>Gets the current working directory of the application.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">The operating system is Windows CE, which does not have current directory functionality. This method is available in the .NET Compact Framework, but is not currently supported.</exception>
  /// <returns>A string that contains the absolute path of the current working directory, and does not end with a backslash (\).</returns>
  public static string GetCurrentDirectory();

  /// <summary>Returns the names of subdirectories (including their paths) in the specified directory.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name. -or- File or directory is corrupted and unreadable (example: invalid first allocation unit of a FAT32 partition).</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of the full names (including paths) of subdirectories in the specified path, or an empty array if no directories are found.</returns>
  public static string[] GetDirectories(string path);

  /// <summary>Returns the names of subdirectories (including their paths) that match the specified search pattern in the specified directory.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of subdirectories in `path`. This parameter can contain a combination of valid literal and wildcard characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using `System.IO.Path.GetInvalidPathChars`. -or- `searchPattern` doesn't contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name. -or- File or directory is corrupted and unreadable (example: invalid first allocation unit of a FAT32 partition).</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of the full names (including paths) of the subdirectories that match the search pattern in the specified directory, or an empty array if no directories are found.</returns>
  public static string[] GetDirectories(string path, string searchPattern);

  /// <summary>Returns the names of subdirectories (including their paths) that match the specified search pattern and enumeration options in the specified directory.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of subdirectories in `path`. This parameter can contain a combination of valid literal and wildcard characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using `System.IO.Path.GetInvalidPathChars`. -or- `searchPattern` doesn't contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name. -or- File or directory is corrupted and unreadable (example: invalid first allocation unit of a FAT32 partition).</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of the full names (including paths) of the subdirectories that match the search pattern and enumeration options in the specified directory, or an empty array if no directories are found.</returns>
  public static string[] GetDirectories(string path, string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns the names of the subdirectories (including their paths) that match the specified search pattern in the specified directory, and optionally searches subdirectories.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of subdirectories in `path`. This parameter can contain a combination of valid literal and wildcard characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include all subdirectories or only the current directory.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name. -or- File or directory is corrupted and unreadable (example: invalid first allocation unit of a FAT32 partition).</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of the full names (including paths) of the subdirectories that match the specified criteria, or an empty array if no directories are found.</returns>
  public static string[] GetDirectories(string path, string searchPattern, SearchOption searchOption);

  /// <summary>Returns the volume information, root information, or both for the specified path.</summary>
  /// <param name="path">The path of a file or directory.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with `System.IO.Path.GetInvalidPathChars`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <returns>A string that contains the volume information, root information, or both for the specified path.</returns>
  public static string GetDirectoryRoot(string path);

  /// <summary>Returns the names of files (including their paths) in the specified directory.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <exception cref="T:System.IO.IOException">`path` is a file name. -or- A network error has occurred.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is not found or is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of the full names (including paths) for the files in the specified directory, or an empty array if no files are found.</returns>
  public static string[] GetFiles(string path);

  /// <summary>Returns the names of files (including their paths) that match the specified search pattern in the specified directory.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.IO.IOException">`path` is a file name. -or- A network error has occurred.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using `System.IO.Path.GetInvalidPathChars`. -or- `searchPattern` doesn't contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is not found or is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of the full names (including paths) for the files in the specified directory that match the specified search pattern, or an empty array if no files are found.</returns>
  public static string[] GetFiles(string path, string searchPattern);

  /// <summary>Returns the names of files (including their paths) that match the specified search pattern and enumeration options in the specified directory.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files in `path`. This parameter can contain a combination of valid literal and wildcard characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.IO.IOException">`path` is a file name. -or- A network error has occurred.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using `System.IO.Path.GetInvalidPathChars`. -or- `searchPattern` doesn't contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is not found or is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of the full names (including paths) for the files in the specified directory that match the specified search pattern and enumeration options, or an empty array if no files are found.</returns>
  public static string[] GetFiles(string path, string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns the names of files (including their paths) that match the specified search pattern in the specified directory, using a value to determine whether to search subdirectories.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include all subdirectories or only the current directory.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is not found or is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name. -or- A network error has occurred.</exception>
  /// <returns>An array of the full names (including paths) for the files in the specified directory that match the specified search pattern and option, or an empty array if no files are found.</returns>
  public static string[] GetFiles(string path, string searchPattern, SearchOption searchOption);

  /// <summary>Returns the names of all files and subdirectories in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with `System.IO.Path.GetInvalidPathChars`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of the names of files and subdirectories in the specified directory, or an empty array if no files or subdirectories are found.</returns>
  public static string[] GetFileSystemEntries(string path);

  /// <summary>Returns an array of file names and directory names that match a search pattern in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files and directories in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of file names and directory names that match the specified search criteria, or an empty array if no files or directories are found.</returns>
  public static string[] GetFileSystemEntries(string path, string searchPattern);

  /// <summary>Returns an array of file names and directory names that match a search pattern and enumeration options in a specified path.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files and directories in `path`. This parameter can contain a combination of valid literal and wildcard characters, but it doesn't support regular expressions.</param>
  /// <param name="enumerationOptions">An object that describes the search and enumeration configuration to use.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` or `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <returns>An array of file names and directory names that match the specified search pattern and enumeration options, or an empty array if no files or directories are found.</returns>
  public static string[] GetFileSystemEntries(string path, string searchPattern, EnumerationOptions enumerationOptions);

  /// <summary>Returns an array of all the file names and directory names that match a search pattern in a specified path, and optionally searches subdirectories.</summary>
  /// <param name="path">The relative or absolute path to the directory to search. This string is not case-sensitive.</param>
  /// <param name="searchPattern">The search string to match against the names of files and directories in `path`. This parameter can contain a combination of valid literal path and wildcard (* and ?) characters, but it doesn't support regular expressions.</param>
  /// <param name="searchOption">One of the enumeration values that specifies whether the search operation should include only the current directory or should include all subdirectories. The default value is `System.IO.SearchOption.TopDirectoryOnly`.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `searchPattern` does not contain a valid pattern.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`. -or- `searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`searchOption` is not a valid `System.IO.SearchOption` value.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid, such as referring to an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">`path` is a file name.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or combined exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An array of file the file names and directory names that match the specified search criteria, or an empty array if no files or directories are found.</returns>
  public static string[] GetFileSystemEntries(string path, string searchPattern, SearchOption searchOption);

  /// <summary>Returns the date and time the specified file or directory was last accessed.</summary>
  /// <param name="path">The file or directory for which to obtain access date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">The `path` parameter is in an invalid format.</exception>
  /// <returns>A structure that is set to the date and time the specified file or directory was last accessed. This value is expressed in local time.</returns>
  public static DateTime GetLastAccessTime(string path);

  /// <summary>Returns the date and time, in Coordinated Universal Time (UTC) format, that the specified file or directory was last accessed.</summary>
  /// <param name="path">The file or directory for which to obtain access date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">The `path` parameter is in an invalid format.</exception>
  /// <returns>A structure that is set to the date and time the specified file or directory was last accessed. This value is expressed in UTC time.</returns>
  public static DateTime GetLastAccessTimeUtc(string path);

  /// <summary>Returns the date and time the specified file or directory was last written to.</summary>
  /// <param name="path">The file or directory for which to obtain modification date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <returns>A structure that is set to the date and time the specified file or directory was last written to. This value is expressed in local time.</returns>
  public static DateTime GetLastWriteTime(string path);

  /// <summary>Returns the date and time, in Coordinated Universal Time (UTC) format, that the specified file or directory was last written to.</summary>
  /// <param name="path">The file or directory for which to obtain modification date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <returns>A structure that is set to the date and time the specified file or directory was last written to. This value is expressed in UTC time.</returns>
  public static DateTime GetLastWriteTimeUtc(string path);

  /// <summary>Retrieves the names of the logical drives on this computer.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred (for example, a disk error).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An array of strings representing the logical drive names.</returns>
  public static string[] GetLogicalDrives();

  /// <summary>Retrieves the parent directory of the specified path, including both absolute and relative paths.</summary>
  /// <param name="path">The path for which to retrieve the parent directory.</param>
  /// <exception cref="T:System.IO.IOException">The directory specified by `path` is read-only.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length. For more information, see the `System.IO.PathTooLongException` topic.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">.NET Framework only: The caller does not have the required permissions.</exception>
  /// <returns>The parent directory, or `null` if `path` is the root directory, including the root of a UNC server or share name.</returns>
  public static DirectoryInfo GetParent(string path);

  /// <summary>Moves a file or a directory and its contents to a new location.</summary>
  /// <param name="sourceDirName">The path of the file or directory to move.</param>
  /// <param name="destDirName">The path to the new location for `sourceDirName` or its contents. If `sourceDirName` is a file, then `destDirName` must also be a file name.</param>
  /// <exception cref="T:System.IO.IOException">An attempt was made to move a directory to a different volume. -or- `destDirName` already exists. See the note in the Remarks section. -or- The `sourceDirName` and `destDirName` parameters refer to the same file or directory. -or- The directory or a file within it is being used by another process.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `sourceDirName` or `destDirName` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirName` or `destDirName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified by `sourceDirName` is invalid (for example, it is on an unmapped drive).</exception>
  public static void Move(string sourceDirName, string destDirName);

  /// <summary>Gets the target of the specified directory link.</summary>
  /// <param name="linkPath">The path of the directory link.</param>
  /// <param name="returnFinalTarget">`true` to follow links to the final target; `false` to return the immediate next link.</param>
  /// <exception cref="T:System.IO.IOException">The directory on `linkPath` does not exist. -or- There are too many levels of symbolic links.</exception>
  /// <returns>A `System.IO.DirectoryInfo` instance if `linkPath` exists, independently if the target exists or not. `null` if `linkPath` is not a link.</returns>
  public static FileSystemInfo ResolveLinkTarget(string linkPath, bool returnFinalTarget);

  /// <summary>Sets the creation date and time for the specified file or directory.</summary>
  /// <param name="path">The file or directory for which to set the creation date and time information.</param>
  /// <param name="creationTime">The date and time the file or directory was last written to. This value is expressed in local time.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationTime` specifies a value outside the range of dates or times permitted for this operation.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  public static void SetCreationTime(string path, DateTime creationTime);

  /// <summary>Sets the creation date and time, in Coordinated Universal Time (UTC) format, for the specified file or directory.</summary>
  /// <param name="path">The file or directory for which to set the creation date and time information.</param>
  /// <param name="creationTimeUtc">The date and time the directory or file was created. This value is expressed in local time.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationTimeUtc` specifies a value outside the range of dates or times permitted for this operation.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  public static void SetCreationTimeUtc(string path, DateTime creationTimeUtc);

  /// <summary>Sets the application's current working directory to the specified directory.</summary>
  /// <param name="path">The path to which the current working directory is set.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission to access unmanaged code.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified directory was not found.</exception>
  public static void SetCurrentDirectory(string path);

  /// <summary>Sets the date and time the specified file or directory was last accessed.</summary>
  /// <param name="path">The file or directory for which to set the access date and time information.</param>
  /// <param name="lastAccessTime">An object that contains the value to set for the access date and time of `path`. This value is expressed in local time.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastAccessTime` specifies a value outside the range of dates or times permitted for this operation.</exception>
  public static void SetLastAccessTime(string path, DateTime lastAccessTime);

  /// <summary>Sets the date and time, in Coordinated Universal Time (UTC) format, that the specified file or directory was last accessed.</summary>
  /// <param name="path">The file or directory for which to set the access date and time information.</param>
  /// <param name="lastAccessTimeUtc">An object that contains the value to set for the access date and time of `path`. This value is expressed in UTC time.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastAccessTimeUtc` specifies a value outside the range of dates or times permitted for this operation.</exception>
  public static void SetLastAccessTimeUtc(string path, DateTime lastAccessTimeUtc);

  /// <summary>Sets the date and time a directory was last written to.</summary>
  /// <param name="path">The path of the directory.</param>
  /// <param name="lastWriteTime">The date and time the directory was last written to. This value is expressed in local time.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">`path` was not found (for example, the directory doesn't exist or it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` was not found (for example, the directory doesn't exist or it is on an unmapped drive).</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastWriteTime` specifies a value outside the range of dates or times permitted for this operation.</exception>
  public static void SetLastWriteTime(string path, DateTime lastWriteTime);

  /// <summary>Sets the date and time, in Coordinated Universal Time (UTC) format, that a directory was last written to.</summary>
  /// <param name="path">The path of the directory.</param>
  /// <param name="lastWriteTimeUtc">The date and time the directory was last written to. This value is expressed in UTC time.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">`path` was not found (for example, the directory doesn't exist or it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` was not found (for example, the directory doesn't exist or it is on an unmapped drive).</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters with the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastWriteTimeUtc` specifies a value outside the range of dates or times permitted for this operation.</exception>
  public static void SetLastWriteTimeUtc(string path, DateTime lastWriteTimeUtc);
}
