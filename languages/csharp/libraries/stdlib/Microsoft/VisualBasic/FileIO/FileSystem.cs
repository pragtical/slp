using Microsoft.VisualBasic.FileIO;

/// <summary>Provides properties and methods for working with drives, files, and directories.</summary>
public class FileSystem {

  /// <summary>Gets or sets the current directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is not valid.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user lacks necessary permissions.</exception>
  /// <returns>The current directory for file I/O operations.</returns>
  public static string CurrentDirectory { get; set; }

  /// <summary>Returns a read-only collection of all available drive names.</summary>
  /// <returns>A read-only collection of all available drives as `System.IO.DriveInfo` objects.</returns>
  public static ReadOnlyCollection<DriveInfo> Drives { get; }

  /// <summary>Initializes a new instance of the `Microsoft.VisualBasic.FileIO.FileSystem` class.</summary>
  public FileSystem();

  /// <summary>Combines two paths and returns a properly formatted path.</summary>
  /// <param name="baseDirectory">`String`. First path to be combined.</param>
  /// <param name="relativePath">`String`. Second path to be combined.</param>
  /// <exception cref="T:System.ArgumentException">`baseDirectory` or `relativePath` are malformed paths.</exception>
  /// <returns>The combination of the specified paths.</returns>
  public static string CombinePath(string baseDirectory, string relativePath);

  /// <summary>Copies the contents of a directory to another directory.</summary>
  /// <param name="sourceDirectoryName">The directory to be copied.</param>
  /// <param name="destinationDirectoryName">The location to which the directory contents should be copied.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `sourceDirectoryName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The source directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The source path and target path are the same.</exception>
  /// <exception cref="T:System.InvalidOperationException">The operation is cyclic.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A folder name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">A destination file exists but cannot be accessed.</exception>
  public static void CopyDirectory(string sourceDirectoryName, string destinationDirectoryName);

  /// <summary>Copies the contents of a directory to another directory.</summary>
  /// <param name="sourceDirectoryName">The directory to be copied.</param>
  /// <param name="destinationDirectoryName">The location to which the directory contents should be copied.</param>
  /// <param name="showUI">Whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `sourceDirectoryName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The source directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The source path and target path are the same.</exception>
  /// <exception cref="T:System.InvalidOperationException">The operation is cyclic.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A folder name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">A destination file exists but cannot be accessed.</exception>
  /// <exception cref="T:System.OperationCanceledException">`ShowUI` is set to `UIOption.AllDialogs` and the user cancels the operation, or one or more files in the directory cannot be copied.</exception>
  public static void CopyDirectory(string sourceDirectoryName, string destinationDirectoryName, UIOption showUI);

  /// <summary>Copies the contents of a directory to another directory.</summary>
  /// <param name="sourceDirectoryName">The directory to be copied.</param>
  /// <param name="destinationDirectoryName">The location to which the directory contents should be copied.</param>
  /// <param name="showUI">Whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <param name="onUserCancel">Specifies what should be done if the user clicks Cancel during the operation. Default is `Microsoft.VisualBasic.FileIO.UICancelOption.ThrowException`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `sourceDirectoryName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The source directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The source path and target path are the same.</exception>
  /// <exception cref="T:System.InvalidOperationException">The operation is cyclic.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A folder name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">A destination file exists but cannot be accessed.</exception>
  /// <exception cref="T:System.OperationCanceledException">`ShowUI` is set to `UIOption.AllDialogs` and the user cancels the operation, or one or more files in the directory cannot be copied.</exception>
  public static void CopyDirectory(string sourceDirectoryName, string destinationDirectoryName, UIOption showUI, UICancelOption onUserCancel);

  /// <summary>Copies the contents of a directory to another directory.</summary>
  /// <param name="sourceDirectoryName">The directory to be copied.</param>
  /// <param name="destinationDirectoryName">The location to which the directory contents should be copied.</param>
  /// <param name="overwrite">`True` to overwrite existing files; otherwise `False`. Default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `sourceDirectoryName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The source directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The source path and target path are the same.</exception>
  /// <exception cref="T:System.InvalidOperationException">The operation is cyclic.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A folder name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">A destination file exists but cannot be accessed.</exception>
  public static void CopyDirectory(string sourceDirectoryName, string destinationDirectoryName, bool overwrite);

  /// <summary>Copies a file to a new location.</summary>
  /// <param name="sourceFileName">The file to be copied.</param>
  /// <param name="destinationFileName">The location to which the file should be copied.</param>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` contains path information.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` or `sourceFileName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The source file is not valid or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">A file in the target directory with the same name is in use.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void CopyFile(string sourceFileName, string destinationFileName);

  /// <summary>Copies a file to a new location.</summary>
  /// <param name="sourceFileName">The file to be copied.</param>
  /// <param name="destinationFileName">The location to which the file should be copied.</param>
  /// <param name="showUI">Whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` contains path information.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` or `sourceFileName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The source file is not valid or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The destination file exists and `overwrite` is set to `False`.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void CopyFile(string sourceFileName, string destinationFileName, UIOption showUI);

  /// <summary>Copies a file to a new location.</summary>
  /// <param name="sourceFileName">The file to be copied.</param>
  /// <param name="destinationFileName">The location to which the file should be copied.</param>
  /// <param name="showUI">Whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <param name="onUserCancel">Specifies what should be done if the user clicks Cancel during the operation. Default is `Microsoft.VisualBasic.FileIO.UICancelOption.ThrowException`.</param>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` contains path information.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` or `sourceFileName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The source file is not valid or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The destination file exists and `overwrite` is set to `False`.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.OperationCanceledException">`UICancelOption` is set to `ThrowException`, and the user has canceled the operation or an unspecified I/O error occurs.</exception>
  public static void CopyFile(string sourceFileName, string destinationFileName, UIOption showUI, UICancelOption onUserCancel);

  /// <summary>Copies a file to a new location.</summary>
  /// <param name="sourceFileName">The file to be copied.</param>
  /// <param name="destinationFileName">The location to which the file should be copied.</param>
  /// <param name="overwrite">`True` if existing files should be overwritten; otherwise `False`. Default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` contains path information.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` or `sourceFileName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The source file is not valid or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The destination file exists and `overwrite` is set to `False`.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void CopyFile(string sourceFileName, string destinationFileName, bool overwrite);

  /// <summary>Creates a directory.</summary>
  /// <param name="directory">Name and location of the directory.</param>
  /// <exception cref="T:System.ArgumentException">The directory name is malformed. For example, it contains illegal characters or is only white space.</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The directory name is too long.</exception>
  /// <exception cref="T:System.NotSupportedException">The directory name is only a colon (:).</exception>
  /// <exception cref="T:System.IO.IOException">The parent directory of the directory to be created is read-only.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have permission to create the directory.</exception>
  public static void CreateDirectory(string directory);

  /// <summary>Deletes a directory.</summary>
  /// <param name="directory">Directory to be deleted.</param>
  /// <param name="onDirectoryNotEmpty">Specifies what should be done when a directory that is to be deleted contains files or directories. Default is `DeleteDirectoryOption.DeleteAllContents`.</param>
  /// <exception cref="T:System.ArgumentException">The path is a zero-length string, is malformed, contains only white space, or contains invalid characters (including wildcard characters). The path is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory does not exist or is a file.</exception>
  /// <exception cref="T:System.IO.IOException">A file in the directory or subdirectory is in use.</exception>
  /// <exception cref="T:System.NotSupportedException">The directory name contains a colon (:).</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have required permissions.</exception>
  /// <exception cref="T:System.OperationCanceledException">The user cancels the operation or the directory cannot be deleted.</exception>
  public static void DeleteDirectory(string directory, DeleteDirectoryOption onDirectoryNotEmpty);

  /// <summary>Deletes a directory.</summary>
  /// <param name="directory">Directory to be deleted.</param>
  /// <param name="showUI">Specifies whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <param name="recycle">Specifies whether or not the deleted file should be sent to the Recycle Bin. Default is `RecycleOption.DeletePermanently`.</param>
  /// <exception cref="T:System.ArgumentException">The path is a zero-length string, is malformed, contains only white space, or contains invalid characters (including wildcard characters). The path is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory does not exist or is a file.</exception>
  /// <exception cref="T:System.IO.IOException">A file in the directory or subdirectory is in use.</exception>
  /// <exception cref="T:System.NotSupportedException">The directory name contains a colon (:).</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have required permissions.</exception>
  /// <exception cref="T:System.OperationCanceledException">The user cancels the operation or the directory cannot be deleted.</exception>
  public static void DeleteDirectory(string directory, UIOption showUI, RecycleOption recycle);

  /// <summary>Deletes a directory.</summary>
  /// <param name="directory">Directory to be deleted.</param>
  /// <param name="showUI">Specifies whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <param name="recycle">Specifies whether or not the deleted file should be sent to the Recycle Bin. Default is `RecycleOption.DeletePermanently`.</param>
  /// <param name="onUserCancel">Specifies whether to throw an exception if the user clicks Cancel.</param>
  /// <exception cref="T:System.ArgumentException">The path is a zero-length string, is malformed, contains only white space, or contains invalid characters (including wildcard characters). The path is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory does not exist or is a file.</exception>
  /// <exception cref="T:System.IO.IOException">A file in the directory or subdirectory is in use.</exception>
  /// <exception cref="T:System.NotSupportedException">The directory name contains a colon (:).</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have required permissions.</exception>
  /// <exception cref="T:System.OperationCanceledException">The user cancels the operation or the directory cannot be deleted.</exception>
  public static void DeleteDirectory(string directory, UIOption showUI, RecycleOption recycle, UICancelOption onUserCancel);

  /// <summary>Deletes a file.</summary>
  /// <param name="file">Name and path of the file to be deleted.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; it has a trailing slash where a file must be specified; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have permission to delete the file or the file is read-only.</exception>
  public static void DeleteFile(string file);

  /// <summary>Deletes a file.</summary>
  /// <param name="file">Name and path of the file to be deleted.</param>
  /// <param name="showUI">Whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <param name="recycle">Whether or not the deleted file should be sent to the Recycle Bin. Default is `RecycleOption.DeletePermanently`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; it has a trailing slash where a file must be specified; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have permission to delete the file or the file is read-only.</exception>
  public static void DeleteFile(string file, UIOption showUI, RecycleOption recycle);

  /// <summary>Deletes a file.</summary>
  /// <param name="file">Name and path of the file to be deleted.</param>
  /// <param name="showUI">Whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <param name="recycle">Whether or not the deleted file should be sent to the Recycle Bin. Default is `RecycleOption.DeletePermanently`.</param>
  /// <param name="onUserCancel">Specifies whether or not an exception is thrown when the user cancels the operation. Default is `UICancelOption.ThrowException`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; it has a trailing slash where a file must be specified; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have permission to delete the file or the file is read-only.</exception>
  /// <exception cref="T:System.OperationCanceledException">The user cancelled the operation and `onUserCancel` is set to `Microsoft.VisualBasic.FileIO.UICancelOption.ThrowException`.</exception>
  public static void DeleteFile(string file, UIOption showUI, RecycleOption recycle, UICancelOption onUserCancel);

  /// <summary>Returns `True` if the specified directory exists.</summary>
  /// <param name="directory">Path of the directory.</param>
  /// <returns>`True` if the directory exists; otherwise `False`. This method also returns `False` if the parameter represents the name and path of a file rather than a directory.</returns>
  public static bool DirectoryExists(string directory);

  /// <summary>Returns `True` if the specified file exists.</summary>
  /// <param name="file">Name and path of the file.</param>
  /// <exception cref="T:System.ArgumentException">The name of the file ends with a backslash (\).</exception>
  /// <returns>Returns `True` if the file exists; otherwise this method returns `False`. This method also returns `False` if the parameter represents the path of a directory rather than a file.</returns>
  public static bool FileExists(string file);

  /// <summary>Returns a read-only collection of strings representing the names of files containing the specified text.</summary>
  /// <param name="directory">The directory to be searched.</param>
  /// <param name="containsText">The search text.</param>
  /// <param name="ignoreCase">`True` if the search should be case-sensitive; otherwise `False`. Default is `True`.</param>
  /// <param name="searchType">Whether to include subfolders. Default is `SearchOption.SearchTopLevelOnly`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with `\\.\`).</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The specified directory points to an existing file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">The specified directory path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user lacks necessary permissions.</exception>
  /// <returns>Read-only collection of the names of files containing the specified text.</returns>
  public static ReadOnlyCollection<string> FindInFiles(string directory, string containsText, bool ignoreCase, SearchOption searchType);

  /// <summary>Returns a read-only collection of strings representing the names of files containing the specified text.</summary>
  /// <param name="directory">The directory to be searched.</param>
  /// <param name="containsText">The search text.</param>
  /// <param name="ignoreCase">`True` if the search should be case-sensitive; otherwise `False`. Default is `True`.</param>
  /// <param name="searchType">Whether to include subfolders. Default is `SearchOption.SearchTopLevelOnly`.</param>
  /// <param name="fileWildcards">Pattern to be matched.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with `\\.\`).</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The specified directory points to an existing file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">The specified directory path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user lacks necessary permissions.</exception>
  /// <returns>Read-only collection of the names of files containing the specified text.</returns>
  public static ReadOnlyCollection<string> FindInFiles(string directory, string containsText, bool ignoreCase, SearchOption searchType, params string[] fileWildcards);

  /// <summary>Returns a collection of strings representing the path names of subdirectories within a directory.</summary>
  /// <param name="directory">Name and path of directory.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The specified directory points to an existing file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user lacks necessary permissions.</exception>
  /// <returns>Read-only collection of the path names of subdirectories within the specified directory.</returns>
  public static ReadOnlyCollection<string> GetDirectories(string directory);

  /// <summary>Returns a collection of strings representing the path names of subdirectories within a directory.</summary>
  /// <param name="directory">Name and path of directory.</param>
  /// <param name="searchType">Whether to include subfolders. Default is `SearchOption.SearchTopLevelOnly`.</param>
  /// <param name="wildcards">Pattern to match names.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">One or more of the specified wildcard characters is `Nothing`, an empty string, or contains only spaces.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The specified directory points to an existing file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user lacks necessary permissions.</exception>
  /// <returns>Read-only collection of the path names of subdirectories within the specified directory.</returns>
  public static ReadOnlyCollection<string> GetDirectories(string directory, SearchOption searchType, params string[] wildcards);

  /// <summary>Returns a `System.IO.DirectoryInfo` object for the specified path.</summary>
  /// <param name="directory">`String`. Path of directory.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">The directory path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <returns>`System.IO.DirectoryInfo` object for the specified path.</returns>
  public static DirectoryInfo GetDirectoryInfo(string directory);

  /// <summary>Returns a `System.IO.DriveInfo` object for the specified drive.</summary>
  /// <param name="drive">Drive to be examined.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`drive` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <returns>`System.IO.DriveInfo` object for the specified drive.</returns>
  public static DriveInfo GetDriveInfo(string drive);

  /// <summary>Returns a `System.IO.FileInfo` object for the specified file.</summary>
  /// <param name="file">Name and path of the file.</param>
  /// <exception cref="T:System.ArgumentException">The path name is malformed. For example, it contains invalid characters or is only white space. The file name has a trailing slash mark.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.NotSupportedException">The path contains a colon in the middle of the string.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path is too long.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user lacks ACL (access control list) access to the file.</exception>
  /// <returns>`System.IO.FileInfo` object for the specified file.</returns>
  public static FileInfo GetFileInfo(string file);

  /// <summary>Returns a read-only collection of strings representing the names of files within a directory.</summary>
  /// <param name="directory">Directory to be searched.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory to search does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">`directory` points to an existing file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user lacks necessary permissions.</exception>
  /// <returns>Read-only collection of file names from the specified directory.</returns>
  public static ReadOnlyCollection<string> GetFiles(string directory);

  /// <summary>Returns a read-only collection of strings representing the names of files within a directory.</summary>
  /// <param name="directory">Directory to be searched.</param>
  /// <param name="searchType">Whether to include subfolders. Default is `SearchOption.SearchTopLevelOnly`.</param>
  /// <param name="wildcards">Pattern to be matched.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory to search does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">`directory` points to an existing file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user lacks necessary permissions.</exception>
  /// <returns>Read-only collection of file names from the specified directory.</returns>
  public static ReadOnlyCollection<string> GetFiles(string directory, SearchOption searchType, params string[] wildcards);

  /// <summary>Parses the file name out of the path provided.</summary>
  /// <param name="path">Required. Path to be parsed. `String`.</param>
  /// <returns>The file name from the specified path.</returns>
  public static string GetName(string path);

  /// <summary>Returns the parent path of the provided path.</summary>
  /// <param name="path">Path to be examined.</param>
  /// <exception cref="T:System.ArgumentException">Path does not have a parent path because it is a root path.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <returns>The parent path of the provided path.</returns>
  public static string GetParentPath(string path);

  /// <summary>Creates a uniquely named zero-byte temporary file on disk and returns the full path of that file.</summary>
  /// <returns>`String` containing the full path of the temporary file.</returns>
  public static string GetTempFileName();

  /// <summary>Moves a directory from one location to another.</summary>
  /// <param name="sourceDirectoryName">Path of the directory to be moved.</param>
  /// <param name="destinationDirectoryName">Path of the directory to which the source directory is being moved.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationDirectoryName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The source is a root directory or The source path and the target path are the same.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.InvalidOperationException">The operation is cyclic.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  public static void MoveDirectory(string sourceDirectoryName, string destinationDirectoryName);

  /// <summary>Moves a directory from one location to another.</summary>
  /// <param name="sourceDirectoryName">Path of the directory to be moved.</param>
  /// <param name="destinationDirectoryName">Path of the directory to which the source directory is being moved.</param>
  /// <param name="showUI">Specifies whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationDirectoryName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The target directory already exists and `overwrite` is set to `False`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.InvalidOperationException">The operation is cyclic.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  public static void MoveDirectory(string sourceDirectoryName, string destinationDirectoryName, UIOption showUI);

  /// <summary>Moves a directory from one location to another.</summary>
  /// <param name="sourceDirectoryName">Path of the directory to be moved.</param>
  /// <param name="destinationDirectoryName">Path of the directory to which the source directory is being moved.</param>
  /// <param name="showUI">Specifies whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <param name="onUserCancel">Specifies whether or not an exception is thrown when the user cancels the operation. Default is `UICancelOption.ThrowException`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationDirectoryName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">`onUserCancel` is set to `ThrowException` and a subdirectory of the file cannot be copied.</exception>
  /// <exception cref="T:System.OperationCanceledException">`onUserCancel` is set to `ThrowException`, and the user cancels the operation, or the operation cannot be completed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.InvalidOperationException">The operation is cyclic.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  public static void MoveDirectory(string sourceDirectoryName, string destinationDirectoryName, UIOption showUI, UICancelOption onUserCancel);

  /// <summary>Moves a directory from one location to another.</summary>
  /// <param name="sourceDirectoryName">Path of the directory to be moved.</param>
  /// <param name="destinationDirectoryName">Path of the directory to which the source directory is being moved.</param>
  /// <param name="overwrite">`True` if existing directories should be overwritten; otherwise `False`. Default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationDirectoryName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The target directory already exists and `overwrite` is set to `False`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.InvalidOperationException">The operation is cyclic.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  public static void MoveDirectory(string sourceDirectoryName, string destinationDirectoryName, bool overwrite);

  /// <summary>Moves a file to a new location.</summary>
  /// <param name="sourceFileName">Path of the file to be moved.</param>
  /// <param name="destinationFileName">Path of the directory into which the file should be moved.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The source file is not valid or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void MoveFile(string sourceFileName, string destinationFileName);

  /// <summary>Moves a file to a new location.</summary>
  /// <param name="sourceFileName">Path of the file to be moved.</param>
  /// <param name="destinationFileName">Path of the directory into which the file should be moved.</param>
  /// <param name="showUI">Specifies whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The source file is not valid or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void MoveFile(string sourceFileName, string destinationFileName, UIOption showUI);

  /// <summary>Moves a file to a new location.</summary>
  /// <param name="sourceFileName">Path of the file to be moved.</param>
  /// <param name="destinationFileName">Path of the directory into which the file should be moved.</param>
  /// <param name="showUI">Specifies whether to visually track the operation's progress. Default is `UIOption.OnlyErrorDialogs`.</param>
  /// <param name="onUserCancel">Specifies whether or not an exception is thrown when the user cancels the operation. Default is `UICancelOption.ThrowException`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The source file is not valid or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.OperationCanceledException">`onUserCancel` is set to `ThrowException`, and either the user has cancelled the operation or an unspecified I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void MoveFile(string sourceFileName, string destinationFileName, UIOption showUI, UICancelOption onUserCancel);

  /// <summary>Moves a file to a new location.</summary>
  /// <param name="sourceFileName">Path of the file to be moved.</param>
  /// <param name="destinationFileName">Path of the directory into which the file should be moved.</param>
  /// <param name="overwrite">`True` to overwrite existing files; otherwise `False`. Default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The source file is not valid or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void MoveFile(string sourceFileName, string destinationFileName, bool overwrite);

  /// <summary>The `OpenTextFieldParser` method allows you to create a `Microsoft.VisualBasic.FileIO.TextFieldParser` object, which provides a way to easily and efficiently parse structured text files, such as logs. The `TextFieldParser` object can be used to read both delimited and fixed-width files.</summary>
  /// <param name="file">The file to be opened with the `TextFieldParser`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:Microsoft.VisualBasic.FileIO.MalformedLineException">A row cannot be parsed using the specified format. The exception message specifies the line causing the exception, while the `Microsoft.VisualBasic.FileIO.TextFieldParser.ErrorLine` property is assigned the text contained in the line.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <returns>`Microsoft.VisualBasic.FileIO.TextFieldParser` to read the specified file.</returns>
  public static TextFieldParser OpenTextFieldParser(string file);

  /// <summary>The `OpenTextFieldParser` method allows you to create a `Microsoft.VisualBasic.FileIO.TextFieldParser` object, which provides a way to easily and efficiently parse structured text files, such as logs. The `TextFieldParser` object can be used to read both delimited and fixed-width files.</summary>
  /// <param name="file">The file to be opened with the `TextFieldParser`.</param>
  /// <param name="fieldWidths">Widths of the fields.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:Microsoft.VisualBasic.FileIO.MalformedLineException">A row cannot be parsed using the specified format. The exception message specifies the line causing the exception, while the `Microsoft.VisualBasic.FileIO.TextFieldParser.ErrorLine` property is assigned the text contained in the line.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <returns>`Microsoft.VisualBasic.FileIO.TextFieldParser` to read the specified file.</returns>
  public static TextFieldParser OpenTextFieldParser(string file, params int[] fieldWidths);

  /// <summary>The `OpenTextFieldParser` method allows you to create a `Microsoft.VisualBasic.FileIO.TextFieldParser` object, which provides a way to easily and efficiently parse structured text files, such as logs. The `TextFieldParser` object can be used to read both delimited and fixed-width files.</summary>
  /// <param name="file">The file to be opened with the `TextFieldParser`.</param>
  /// <param name="delimiters">Delimiters for the fields.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:Microsoft.VisualBasic.FileIO.MalformedLineException">A row cannot be parsed using the specified format. The exception message specifies the line causing the exception, while the `Microsoft.VisualBasic.FileIO.TextFieldParser.ErrorLine` property is assigned the text contained in the line.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <returns>`Microsoft.VisualBasic.FileIO.TextFieldParser` to read the specified file.</returns>
  public static TextFieldParser OpenTextFieldParser(string file, params string[] delimiters);

  /// <summary>Opens a `System.IO.StreamReader` object to read from a file.</summary>
  /// <param name="file">File to be read.</param>
  /// <exception cref="T:System.ArgumentException">The file name ends with a backslash (\).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified file cannot be found.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to read from the file.</exception>
  /// <returns>`System.IO.StreamReader` object to read from the file.</returns>
  public static StreamReader OpenTextFileReader(string file);

  /// <summary>Opens a `System.IO.StreamReader` object to read from a file.</summary>
  /// <param name="file">File to be read.</param>
  /// <param name="encoding">The encoding to use for the file contents. Default is ASCII.</param>
  /// <exception cref="T:System.ArgumentException">The file name ends with a backslash (\).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified file cannot be found.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to read from the file.</exception>
  /// <returns>`System.IO.StreamReader` object to read from the file.</returns>
  public static StreamReader OpenTextFileReader(string file, Encoding encoding);

  /// <summary>Opens a `System.IO.StreamWriter` object to write to the specified file.</summary>
  /// <param name="file">File to be written to.</param>
  /// <param name="append">`True` to append to the contents of the file; `False` to overwrite the contents of the file. Default is `False`.</param>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.ArgumentException">The file name ends with a trailing slash.</exception>
  /// <returns>`System.IO.StreamWriter` object to write to the specified file.</returns>
  public static StreamWriter OpenTextFileWriter(string file, bool append);

  /// <summary>Opens a `System.IO.StreamWriter` to write to the specified file.</summary>
  /// <param name="file">File to be written to.</param>
  /// <param name="append">`True` to append to the contents in the file; `False` to overwrite the contents of the file. Default is `False`.</param>
  /// <param name="encoding">Encoding to be used in writing to the file. Default is ASCII.</param>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.ArgumentException">The file name ends with a trailing slash.</exception>
  /// <returns>`System.IO.StreamWriter` object to write to the specified file.</returns>
  public static StreamWriter OpenTextFileWriter(string file, bool append, Encoding encoding);

  /// <summary>Returns the contents of a file as a byte array.</summary>
  /// <param name="file">File to be read.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory to write the string to buffer.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <returns>`Byte` array containing the contents of the file.</returns>
  public static byte[] ReadAllBytes(string file);

  /// <summary>Returns the contents of a text file as a `String`.</summary>
  /// <param name="file">Name and path of the file to read.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory to write the string to buffer.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <returns>`String` containing the contents of the file.</returns>
  public static string ReadAllText(string file);

  /// <summary>Returns the contents of a text file as a `String`.</summary>
  /// <param name="file">Name and path of the file to read.</param>
  /// <param name="encoding">Character encoding to use in reading the file. Default is UTF-8.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory to write the string to buffer.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <returns>`String` containing the contents of the file.</returns>
  public static string ReadAllText(string file, Encoding encoding);

  /// <summary>Renames a directory.</summary>
  /// <param name="directory">Path and name of directory to be renamed.</param>
  /// <param name="newName">New name for directory.</param>
  /// <exception cref="T:System.ArgumentException">`newName` contains path information.</exception>
  /// <exception cref="T:System.ArgumentNullException">`directory` is `Nothing`. -or- `newName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">There is an existing file or directory with the name specified in `newName`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  public static void RenameDirectory(string directory, string newName);

  /// <summary>Renames a file.</summary>
  /// <param name="file">File to be renamed.</param>
  /// <param name="newName">New name of file.</param>
  /// <exception cref="T:System.ArgumentException">`newName` contains path information or ends with a backslash (\).</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`. -or- `newName` is `Nothing` or an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The directory does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">There is an existing file or directory with the name specified in `newName`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The user does not have required permission.</exception>
  public static void RenameFile(string file, string newName);

  /// <summary>Writes data to a binary file.</summary>
  /// <param name="file">Path and name of the file to be written to.</param>
  /// <param name="data">Data to be written to the file.</param>
  /// <param name="append">`True` to append to the file contents; `False` to overwrite the file contents. Default is `False`.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory to write the string to buffer.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void WriteAllBytes(string file, byte[] data, bool append);

  /// <summary>Writes text to a file.</summary>
  /// <param name="file">File to be written to.</param>
  /// <param name="text">Text to be written to file.</param>
  /// <param name="append">`True` to append to the contents of the file; `False` to overwrite the contents of the file.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory to write the string to buffer.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void WriteAllText(string file, string text, bool append);

  /// <summary>Writes text to a file.</summary>
  /// <param name="file">File to be written to.</param>
  /// <param name="text">Text to be written to file.</param>
  /// <param name="append">`True` to append to the contents of the file; `False` to overwrite the contents of the file.</param>
  /// <param name="encoding">What encoding to use when writing to file.</param>
  /// <exception cref="T:System.ArgumentException">The path is not valid for one of the following reasons: it is a zero-length string; it contains only white space; it contains invalid characters; or it is a device path (starts with \\.\); it ends with a trailing slash.</exception>
  /// <exception cref="T:System.ArgumentNullException">`file` is `Nothing`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">The file is in use by another process, or an I/O error occurs.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">A file or directory name in the path contains a colon (:) or is in an invalid format.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory to write the string to buffer.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user lacks necessary permissions to view the path.</exception>
  public static void WriteAllText(string file, string text, bool append, Encoding encoding);
}
