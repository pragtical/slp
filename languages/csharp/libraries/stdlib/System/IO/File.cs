using System.IO;

/// <summary>Provides static methods for the creation, copying, deletion, moving, and opening of a single file, and aids in the creation of `System.IO.FileStream` objects.</summary>
public class File {

  /// <summary>Appends the specified byte array to the end of the file at the given path. If the file doesn't exist, this method creates a new file.</summary>
  /// <param name="path">The file to append to.</param>
  /// <param name="bytes">The bytes to append to the file.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` or `bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- `path` specified a directory. -or- The caller does not have the required permission. -or- This operation is not supported on the current platform.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  public static void AppendAllBytes(string path, byte[] bytes);

  /// <summary>Appends the specified byte array to the end of the file at the given path. If the file doesn't exist, this method creates a new file.</summary>
  /// <param name="path">The file to append to.</param>
  /// <param name="bytes">The bytes to append to the file.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- `path` specified a directory. The caller does not have the required permission. -or- This operation is not supported on the current platform.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  public static void AppendAllBytes(string path, ReadOnlySpan<byte> bytes);

  /// <summary>Asynchronously appends the specified byte array to the end of the file at the given path. If the file doesn't exist, this method creates a new file. If the operation is canceled, the task will return in a canceled state.</summary>
  /// <param name="path">The file to append to.</param>
  /// <param name="bytes">The bytes to append to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` or `bytes` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous append operation.</returns>
  public static Task AppendAllBytesAsync(string path, byte[] bytes, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously appends the specified byte array to the end of the file at the given path. If the file doesn't exist, this method creates a new file. If the operation is canceled, the task will return in a canceled state.</summary>
  /// <param name="path">The file to append to.</param>
  /// <param name="bytes">The bytes to append to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous append operation.</returns>
  public static Task AppendAllBytesAsync(string path, ReadOnlyMemory<byte> bytes, CancellationToken cancellationToken = default);

  /// <summary>Appends lines to a file, and then closes the file. If the specified file does not exist, this method creates a file, writes the specified lines to the file, and then closes the file.</summary>
  /// <param name="path">The file to append the lines to. The file is created if it doesn't already exist.</param>
  /// <param name="contents">The lines to append to the file.</param>
  /// <exception cref="T:System.ArgumentException">`path` is a zero-length string, contains only white space, or contains one more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">Either `path` or `contents` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid (for example, the directory doesn't exist or it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified by `path` was not found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have permission to write to the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specifies a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` is a directory.</exception>
  public static void AppendAllLines(string path, IEnumerable<string> contents);

  /// <summary>Appends lines to a file by using a specified encoding, and then closes the file. If the specified file does not exist, this method creates a file, writes the specified lines to the file, and then closes the file.</summary>
  /// <param name="path">The file to append the lines to. The file is created if it doesn't already exist.</param>
  /// <param name="contents">The lines to append to the file.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <exception cref="T:System.ArgumentException">`path` is a zero-length string, contains only white space, or contains one more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">Either `path`, `contents`, or `encoding` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid (for example, the directory doesn't exist or it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified by `path` was not found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specifies a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` is a directory. -or- The caller does not have the required permission.</exception>
  public static void AppendAllLines(string path, IEnumerable<string> contents, Encoding encoding);

  /// <summary>Asynchronously appends lines to a file by using a specified encoding, and then closes the file. If the specified file does not exist, this method creates a file, writes the specified lines to the file, and then closes the file.</summary>
  /// <param name="path">The file to append the lines to. The file is created if it doesn't already exist.</param>
  /// <param name="contents">The lines to append to the file.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous append operation.</returns>
  public static Task AppendAllLinesAsync(string path, IEnumerable<string> contents, Encoding encoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously appends lines to a file, and then closes the file. If the specified file does not exist, this method creates a file, writes the specified lines to the file, and then closes the file.</summary>
  /// <param name="path">The file to append the lines to. The file is created if it doesn't already exist.</param>
  /// <param name="contents">The lines to append to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous append operation.</returns>
  public static Task AppendAllLinesAsync(string path, IEnumerable<string> contents, CancellationToken cancellationToken = default);

  /// <summary>Appends the specified string to the file, creating the file if it does not already exist.</summary>
  /// <param name="path">The file to append to.</param>
  /// <param name="contents">The characters to write to the file.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- `path` specified a directory. -or- The caller does not have the required permission. -or- This operation is not supported on the current platform.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  public static void AppendAllText(string path, ReadOnlySpan<char> contents);

  /// <summary>Appends the specified string to the file, creating the file if it does not already exist.</summary>
  /// <param name="path">The file to append to.</param>
  /// <param name="contents">The characters to write to the file.</param>
  /// <param name="encoding">The encoding to apply to the string.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- `path` specified a directory. -or- The caller does not have the required permission. -or- This operation is not supported on the current platform.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  public static void AppendAllText(string path, ReadOnlySpan<char> contents, Encoding encoding);

  /// <summary>Opens a file, appends the specified string to the file, and then closes the file. If the file does not exist, this method creates a file, writes the specified string to the file, then closes the file.</summary>
  /// <param name="path">The file to append the specified string to.</param>
  /// <param name="contents">The string to append to the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, the directory doesn't exist or it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void AppendAllText(string path, string contents);

  /// <summary>Appends the specified string to the file using the specified encoding, creating the file if it does not already exist.</summary>
  /// <param name="path">The file to append the specified string to.</param>
  /// <param name="contents">The string to append to the file.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, the directory doesn't exist or it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void AppendAllText(string path, string contents, Encoding encoding);

  /// <summary>Asynchronously opens a file or creates the file if it does not already exist, appends the specified string to the file using the specified encoding, and then closes the file.</summary>
  /// <param name="path">The file to append the specified string to.</param>
  /// <param name="contents">The characters to append to the file.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous append operation.</returns>
  public static Task AppendAllTextAsync(string path, ReadOnlyMemory<char> contents, Encoding encoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously opens a file or creates a file if it does not already exist, appends the specified string to the file, and then closes the file.</summary>
  /// <param name="path">The file to append the specified string to.</param>
  /// <param name="contents">The characters to append to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous append operation.</returns>
  public static Task AppendAllTextAsync(string path, ReadOnlyMemory<char> contents, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously opens a file or creates the file if it does not already exist, appends the specified string to the file using the specified encoding, and then closes the file.</summary>
  /// <param name="path">The file to append the specified string to.</param>
  /// <param name="contents">The string to append to the file.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous append operation.</returns>
  public static Task AppendAllTextAsync(string path, string contents, Encoding encoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously opens a file or creates a file if it does not already exist, appends the specified string to the file, and then closes the file.</summary>
  /// <param name="path">The file to append the specified string to.</param>
  /// <param name="contents">The string to append to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous append operation.</returns>
  public static Task AppendAllTextAsync(string path, string contents, CancellationToken cancellationToken = default);

  /// <summary>Creates a `System.IO.StreamWriter` that appends UTF-8 encoded text to an existing file, or to a new file if the specified file does not exist.</summary>
  /// <param name="path">The path to the file to append to.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, the directory doesn't exist or it is on an unmapped drive).</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A stream writer that appends UTF-8 encoded text to the specified file or to a new file.</returns>
  public static StreamWriter AppendText(string path);

  /// <summary>Copies an existing file to a new file. Overwriting a file of the same name is not allowed.</summary>
  /// <param name="sourceFileName">The file to copy.</param>
  /// <param name="destFileName">The name of the destination file. This cannot be a directory or an existing file.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">`sourceFileName` or `destFileName` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `sourceFileName` or `destFileName` specifies a directory.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `destFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified in `sourceFileName` or `destFileName` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceFileName` was not found.</exception>
  /// <exception cref="T:System.IO.IOException">`destFileName` exists. -or- An I/O error has occurred.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceFileName` or `destFileName` is in an invalid format.</exception>
  public static void Copy(string sourceFileName, string destFileName);

  /// <summary>Copies an existing file to a new file. Overwriting a file of the same name is allowed.</summary>
  /// <param name="sourceFileName">The file to copy.</param>
  /// <param name="destFileName">The name of the destination file. This cannot be a directory.</param>
  /// <param name="overwrite">`true` if the destination file should be replaced if it already exists; otherwise, `false`.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission. -or- `destFileName` is read-only. -or- `overwrite` is `true`, `destFileName` exists and is hidden, but `sourceFileName` is not hidden.</exception>
  /// <exception cref="T:System.ArgumentException">`sourceFileName` or `destFileName` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `sourceFileName` or `destFileName` specifies a directory.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `destFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified in `sourceFileName` or `destFileName` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceFileName` was not found.</exception>
  /// <exception cref="T:System.IO.IOException">`destFileName` exists and `overwrite` is `false`. -or- An I/O error has occurred.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceFileName` or `destFileName` is in an invalid format.</exception>
  public static void Copy(string sourceFileName, string destFileName, bool overwrite);

  /// <summary>Creates, or truncates and overwrites, a file in the specified path.</summary>
  /// <param name="path">The path and name of the file to create.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission. -or- `path` specified a file that is read-only. -or- `path` specified a file that is hidden.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while creating the file.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.IO.FileStream` that provides read/write access to the file specified in `path`.</returns>
  public static FileStream Create(string path);

  /// <summary>Creates, or truncates and overwrites, a file in the specified path, specifying a buffer size.</summary>
  /// <param name="path">The path and name of the file to create.</param>
  /// <param name="bufferSize">The number of bytes buffered for reads and writes to the file.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission. -or- `path` specified a file that is read-only. -or- `path` specified a file that is hidden.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while creating the file.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.IO.FileStream` with the specified buffer size that provides read/write access to the file specified in `path`.</returns>
  public static FileStream Create(string path, int bufferSize);

  /// <summary>Creates or overwrites a file in the specified path, specifying a buffer size and options that describe how to create or overwrite the file.</summary>
  /// <param name="path">The path and name of the file to create.</param>
  /// <param name="bufferSize">The number of bytes buffered for reads and writes to the file.</param>
  /// <param name="options">One of the `System.IO.FileOptions` values that describes how to create or overwrite the file.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission. -or- `path` specified a file that is read-only. -or- `path` specified a file that is hidden.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while creating the file.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A new file with the specified buffer size.</returns>
  public static FileStream Create(string path, int bufferSize, FileOptions options);

  /// <summary>Call `File.CreateHardLink(path, pathToTarget)` to obtain a `FileSystemInfo` value.</summary>
  public static FileSystemInfo CreateHardLink(string path, string pathToTarget);

  /// <summary>Creates a file symbolic link identified by `path` that points to `pathToTarget`.</summary>
  /// <param name="path">The path where the symbolic link should be created.</param>
  /// <param name="pathToTarget">The path of the target to which the symbolic link points.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` or `pathToTarget` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` or `pathToTarget` is empty. -or- `path` or `pathToTarget` contains a `null` character.</exception>
  /// <exception cref="T:System.IO.IOException">A file or directory already exists in the location of `path`. -or- An I/O error occurred.</exception>
  /// <returns>A `System.IO.FileInfo` instance that wraps the newly created file symbolic link.</returns>
  public static FileSystemInfo CreateSymbolicLink(string path, string pathToTarget);

  /// <summary>Creates or opens a file for writing UTF-8 encoded text. If the file already exists, its contents are replaced.</summary>
  /// <param name="path">The file to be opened for writing.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission. -or- `path` specified a file that is read-only. -or- `path` specified a file that is hidden.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.IO.StreamWriter` that writes to the specified file using UTF-8 encoding.</returns>
  public static StreamWriter CreateText(string path);

  /// <summary>Decrypts a file that was encrypted by the current account using the `System.IO.File.Encrypt(System.String)` method.</summary>
  /// <param name="path">A path that describes a file to decrypt.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: The `path` parameter is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.DriveNotFoundException">An invalid drive was specified.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file described by the `path` parameter could not be found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file. For example, the encrypted file is already open. -or- This operation is not supported on the current platform.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.NotSupportedException">The file system is not NTFS.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `path` parameter specified a file that is read-only. -or- This operation is not supported on the current platform. -or- The `path` parameter specified a directory. -or- The caller does not have the required permission.</exception>
  public static void Decrypt(string path);

  /// <summary>Deletes the specified file.</summary>
  /// <param name="path">The name of the file to be deleted. Wildcard characters are not supported.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The specified file is in use. -or- There is an open handle on the file, and the operating system is Windows XP or earlier. This open handle can result from enumerating directories and files. For more information, see How to: Enumerate Directories and Files.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission. -or- The file is an executable file that is in use. -or- `path` is a directory. -or- `path` specified a read-only file.</exception>
  public static void Delete(string path);

  /// <summary>Encrypts a file so that only the account used to encrypt the file can decrypt it.</summary>
  /// <param name="path">A path that describes a file to encrypt.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: The `path` parameter is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.DriveNotFoundException">An invalid drive was specified.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file described by the `path` parameter could not be found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file. -or- This operation is not supported on the current platform.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current operating system is not Windows NT or later.</exception>
  /// <exception cref="T:System.NotSupportedException">The file system is not NTFS.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `path` parameter specified a file that is read-only. -or- This operation is not supported on the current platform. -or- The `path` parameter specified a directory. -or- The caller does not have the required permission.</exception>
  public static void Encrypt(string path);

  /// <summary>Determines whether the specified file exists.</summary>
  /// <param name="path">The file to check.</param>
  /// <returns>`true` if the caller has the required permissions and `path` contains the name of an existing file; otherwise, `false`. This method also returns `false` if `path` is `null`, an invalid path, or a zero-length string. If the caller does not have sufficient permissions to read the specified file, no exception is thrown and the method returns `false` regardless of the existence of `path`.</returns>
  public static bool Exists(string path);

  /// <summary>Gets the specified `System.IO.FileAttributes` of the file or directory associated with `fileHandle`.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which the attributes are to be retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>The `System.IO.FileAttributes` of the file or directory.</returns>
  public static FileAttributes GetAttributes(SafeFileHandle fileHandle);

  /// <summary>Gets the `System.IO.FileAttributes` of the file on the path.</summary>
  /// <param name="path">The path to the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is empty, contains only white spaces, or contains invalid characters.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`path` represents a file and is invalid, such as being on an unmapped drive, or the file cannot be found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` represents a directory and is invalid, such as being on an unmapped drive, or the directory cannot be found.</exception>
  /// <exception cref="T:System.IO.IOException">This file is being used by another process.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>The `System.IO.FileAttributes` of the file on the path.</returns>
  public static FileAttributes GetAttributes(string path);

  /// <summary>Returns the creation time of the specified file or directory.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to obtain creation date and time information.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>A `System.DateTime` structure set to the creation date and time for the specified file or directory. This value is expressed in local time.</returns>
  public static DateTime GetCreationTime(SafeFileHandle fileHandle);

  /// <summary>Returns the creation date and time of the specified file or directory.</summary>
  /// <param name="path">The file or directory for which to obtain creation date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.DateTime` structure set to the creation date and time for the specified file or directory. This value is expressed in local time.</returns>
  public static DateTime GetCreationTime(string path);

  /// <summary>Returns the creation date and time, in Coordinated Universal Time (UTC), of the specified file or directory.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to obtain creation date and time information.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>A `System.DateTime` structure set to the creation date and time for the specified file or directory. This value is expressed in UTC time.</returns>
  public static DateTime GetCreationTimeUtc(SafeFileHandle fileHandle);

  /// <summary>Returns the creation date and time, in Coordinated Universal Time (UTC), of the specified file or directory.</summary>
  /// <param name="path">The file or directory for which to obtain creation date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.DateTime` structure set to the creation date and time for the specified file or directory. This value is expressed in UTC time.</returns>
  public static DateTime GetCreationTimeUtc(string path);

  /// <summary>Returns the last access date and time of the specified file or directory.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to obtain last access date and time information.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>A `System.DateTime` structure set to the last access date and time for the specified file or directory. This value is expressed in local time.</returns>
  public static DateTime GetLastAccessTime(SafeFileHandle fileHandle);

  /// <summary>Returns the date and time the specified file or directory was last accessed.</summary>
  /// <param name="path">The file or directory for which to obtain access date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.DateTime` structure set to the date and time that the specified file or directory was last accessed. This value is expressed in local time.</returns>
  public static DateTime GetLastAccessTime(string path);

  /// <summary>Returns the last access date and time, in Coordinated Universal Time (UTC), of the specified file or directory.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to obtain last access date and time information.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>A `System.DateTime` structure set to the last access date and time for the specified file or directory. This value is expressed in UTC time.</returns>
  public static DateTime GetLastAccessTimeUtc(SafeFileHandle fileHandle);

  /// <summary>Returns the date and time, in Coordinated Universal Time (UTC), that the specified file or directory was last accessed.</summary>
  /// <param name="path">The file or directory for which to obtain access date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.DateTime` structure set to the date and time that the specified file or directory was last accessed. This value is expressed in UTC time.</returns>
  public static DateTime GetLastAccessTimeUtc(string path);

  /// <summary>Returns the last write date and time of the specified file or directory.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to obtain last write date and time information.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>A `System.DateTime` structure set to the last write date and time for the specified file or directory. This value is expressed in local time.</returns>
  public static DateTime GetLastWriteTime(SafeFileHandle fileHandle);

  /// <summary>Returns the date and time the specified file or directory was last written to.</summary>
  /// <param name="path">The file or directory for which to obtain write date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.DateTime` structure set to the date and time that the specified file or directory was last written to. This value is expressed in local time.</returns>
  public static DateTime GetLastWriteTime(string path);

  /// <summary>Returns the last write date and time, in Coordinated Universal Time (UTC), of the specified file or directory.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to obtain last write date and time information.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>A `System.DateTime` structure set to the last write date and time for the specified file or directory. This value is expressed in UTC time.</returns>
  public static DateTime GetLastWriteTimeUtc(SafeFileHandle fileHandle);

  /// <summary>Returns the date and time, in Coordinated Universal Time (UTC), that the specified file or directory was last written to.</summary>
  /// <param name="path">The file or directory for which to obtain write date and time information.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.DateTime` structure set to the date and time that the specified file or directory was last written to. This value is expressed in UTC time.</returns>
  public static DateTime GetLastWriteTimeUtc(string path);

  /// <summary>Gets the `System.IO.UnixFileMode` of the specified file handle.</summary>
  /// <param name="fileHandle">The file handle.</param>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <returns>The `System.IO.UnixFileMode` of the file handle.</returns>
  public static UnixFileMode GetUnixFileMode(SafeFileHandle fileHandle);

  /// <summary>Gets the `System.IO.UnixFileMode` of the file on the path.</summary>
  /// <param name="path">The path to the file.</param>
  /// <exception cref="T:System.ArgumentException">`path` is a zero-length string, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">A component of the `path` is not a directory.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <returns>The `System.IO.UnixFileMode` of the file on the path.</returns>
  public static UnixFileMode GetUnixFileMode(string path);

  /// <summary>Moves a specified file to a new location, providing the option to specify a new file name.</summary>
  /// <param name="sourceFileName">The name of the file to move. Can include a relative or absolute path.</param>
  /// <param name="destFileName">The new path and name for the file.</param>
  /// <exception cref="T:System.IO.IOException">`destFileName` already exists. -or- An I/O error has occurred, e.g. while copying the file across disk volumes.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceFileName` was not found.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `destFileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `sourceFileName` or `destFileName` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified in `sourceFileName` or `destFileName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceFileName` or `destFileName` is in an invalid format.</exception>
  public static void Move(string sourceFileName, string destFileName);

  /// <summary>Moves a specified file to a new location, providing the options to specify a new file name and to replace the destination file if it already exists.</summary>
  /// <param name="sourceFileName">The name of the file to move. Can include a relative or absolute path.</param>
  /// <param name="destFileName">The new path and name for the file.</param>
  /// <param name="overwrite">`true` to replace the destination file if it already exists; `false` otherwise.</param>
  /// <exception cref="T:System.IO.IOException">`destFileName` already exists and `overwrite` is `false`. -or- An I/O error has occurred, e.g. while copying the file across disk volumes.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceFileName` was not found.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `destFileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `sourceFileName` or `destFileName` is a zero-length string, contains only white space, or contains invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission. -or- The Operating System has failed to acquire an exclusive access to the destination file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified in `sourceFileName` or `destFileName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceFileName` or `destFileName` is in an invalid format.</exception>
  public static void Move(string sourceFileName, string destFileName, bool overwrite);

  /// <summary>Opens a `System.IO.FileStream` on the specified path with read/write access with no sharing.</summary>
  /// <param name="path">The file to open.</param>
  /// <param name="mode">A `System.IO.FileMode` value that specifies whether a file is created if one does not exist, and determines whether the contents of existing files are retained or overwritten.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission. -or- `mode` is `System.IO.FileMode.Create` and the specified file is a hidden file.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` specified an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.IO.FileStream` opened in the specified mode and path, with read/write access and not shared.</returns>
  public static FileStream Open(string path, FileMode mode);

  /// <summary>Opens a `System.IO.FileStream` on the specified path, with the specified mode and access with no sharing.</summary>
  /// <param name="path">The file to open.</param>
  /// <param name="mode">A `System.IO.FileMode` value that specifies whether a file is created if one does not exist, and determines whether the contents of existing files are retained or overwritten.</param>
  /// <param name="access">A `System.IO.FileAccess` value that specifies the operations that can be performed on the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `access` specified `Read` and `mode` specified `Create`, `CreateNew`, `Truncate`, or `Append`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only and `access` is not `Read`. -or- `path` specified a directory. -or- The caller does not have the required permission. -or- `mode` is `System.IO.FileMode.Create` and the specified file is a hidden file.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` or `access` specified an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>An unshared `System.IO.FileStream` that provides access to the specified file, with the specified mode and access.</returns>
  public static FileStream Open(string path, FileMode mode, FileAccess access);

  /// <summary>Opens a `System.IO.FileStream` on the specified path, having the specified mode with read, write, or read/write access and the specified sharing option.</summary>
  /// <param name="path">The file to open.</param>
  /// <param name="mode">A `System.IO.FileMode` value that specifies whether a file is created if one does not exist, and determines whether the contents of existing files are retained or overwritten.</param>
  /// <param name="access">A `System.IO.FileAccess` value that specifies the operations that can be performed on the file.</param>
  /// <param name="share">A `System.IO.FileShare` value specifying the type of access other threads have to the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method. -or- `access` specified `Read` and `mode` specified `Create`, `CreateNew`, `Truncate`, or `Append`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only and `access` is not `Read`. -or- `path` specified a directory. -or- The caller does not have the required permission. -or- `mode` is `System.IO.FileMode.Create` and the specified file is a hidden file.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode`, `access`, or `share` specified an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.IO.FileStream` on the specified path, having the specified mode with read, write, or read/write access and the specified sharing option.</returns>
  public static FileStream Open(string path, FileMode mode, FileAccess access, FileShare share);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class with the specified path, creation mode, read/write and sharing permission, the access other FileStreams can have to the same file, the buffer size, additional file options and the allocation size.</summary>
  /// <param name="path">The path of the file to open.</param>
  /// <param name="options">An object that describes optional `System.IO.FileStream` parameters to use.</param>
  /// <returns>A `System.IO.FileStream` instance that wraps the opened file.</returns>
  public static FileStream Open(string path, FileStreamOptions options);

  /// <summary>Initializes a new instance of the `Microsoft.Win32.SafeHandles.SafeFileHandle` class with the specified path, creation mode, read/write and sharing permission, the access other SafeFileHandles can have to the same file, additional file options and the allocation size.</summary>
  /// <param name="path">A relative or absolute path for the file that the current `Microsoft.Win32.SafeHandles.SafeFileHandle` instance will encapsulate.</param>
  /// <param name="mode">One of the enumeration values that determines how to open or create the file. The default value is `System.IO.FileMode.Open`</param>
  /// <param name="access">A bitwise combination of the enumeration values that determines how the file can be accessed. The default value is `System.IO.FileAccess.Read`</param>
  /// <param name="share">A bitwise combination of the enumeration values that determines how the file will be shared by processes. The default value is `System.IO.FileShare.Read`.</param>
  /// <param name="options">An object that describes optional `Microsoft.Win32.SafeHandles.SafeFileHandle` parameters to use.</param>
  /// <param name="preallocationSize">The initial allocation size in bytes for the file. A positive value is effective only when a regular file is being created, overwritten, or replaced. Negative values are not allowed. In other cases (including the default 0 value), it's ignored.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string (""), contains only white space, or contains one or more invalid characters. -or- `path` refers to a non-file device, such as `CON:`, `COM1:`, `LPT1:`, etc. in an NTFS environment.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` refers to a non-file device, such as `CON:`, `COM1:`, `LPT1:`, etc. in a non-NTFS environment.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`preallocationSize` is negative. -or- `mode`, `access`, or `share` contain an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found, such as when `mode` is `System.IO.FileMode.Truncate` or `System.IO.FileMode.Open`, and the file specified by `path` does not exist. The file must already exist in these modes.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as specifying `System.IO.FileMode.CreateNew` when the file specified by `path` already exists, occurred. -or- The disk was full (when `preallocationSize` was provided and `path` was pointing to a regular file). -or- The file was too large (when `preallocationSize` was provided and `path` was pointing to a regular file).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified `path`, such as when `access` is `System.IO.FileAccess.Write` or `System.IO.FileAccess.ReadWrite` and the file or directory is set for read-only access. -or- `System.IO.FileOptions.Encrypted` is specified for `options`, but file encryption is not supported on the current platform.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <returns>A `Microsoft.Win32.SafeHandles.SafeFileHandle` instance.</returns>
  public static SafeFileHandle OpenHandle(string path, FileMode mode = 3, FileAccess access = 1, FileShare share = 1, FileOptions options = 0, long preallocationSize = 0);

  /// <summary>Call `File.OpenNullHandle()` to obtain a `SafeFileHandle` value.</summary>
  public static SafeFileHandle OpenNullHandle();

  /// <summary>Opens an existing file for reading.</summary>
  /// <param name="path">The file to be opened for reading.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <returns>A read-only `System.IO.FileStream` on the specified path.</returns>
  public static FileStream OpenRead(string path);

  /// <summary>Opens an existing UTF-8 encoded text file for reading.</summary>
  /// <param name="path">The file to be opened for reading.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>A `System.IO.StreamReader` on the specified path.</returns>
  public static StreamReader OpenText(string path);

  /// <summary>Opens an existing file or creates a new file for writing.</summary>
  /// <param name="path">The file to be opened for writing.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission. -or- `path` specified a read-only file or directory.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <returns>An unshared `System.IO.FileStream` object on the specified path with `System.IO.FileAccess.Write` access.</returns>
  public static FileStream OpenWrite(string path);

  /// <summary>Opens a binary file, reads the contents of the file into a byte array, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A byte array containing the contents of the file.</returns>
  public static byte[] ReadAllBytes(string path);

  /// <summary>Asynchronously opens a binary file, reads the contents of the file into a byte array, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, which wraps the byte array containing the contents of the file.</returns>
  public static Task<byte[]> ReadAllBytesAsync(string path, CancellationToken cancellationToken = default);

  /// <summary>Opens a text file, reads all lines of the file, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A string array containing all lines of the file.</returns>
  public static string[] ReadAllLines(string path);

  /// <summary>Opens a file, reads all lines of the file with the specified encoding, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <param name="encoding">The encoding applied to the contents of the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A string array containing all lines of the file.</returns>
  public static string[] ReadAllLines(string path, Encoding encoding);

  /// <summary>Asynchronously opens a text file, reads all lines of the file with the specified encoding, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <param name="encoding">The encoding applied to the contents of the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, which wraps the string array containing all lines of the file.</returns>
  public static Task<string[]> ReadAllLinesAsync(string path, Encoding encoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously opens a text file, reads all lines of the file, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, which wraps the string array containing all lines of the file.</returns>
  public static Task<string[]> ReadAllLinesAsync(string path, CancellationToken cancellationToken = default);

  /// <summary>Opens a text file, reads all the text in the file, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A string containing all the text in the file.</returns>
  public static string ReadAllText(string path);

  /// <summary>Opens a file, reads all text in the file with the specified encoding, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <param name="encoding">The encoding applied to the contents of the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `path` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A string containing all text in the file.</returns>
  public static string ReadAllText(string path, Encoding encoding);

  /// <summary>Asynchronously opens a text file, reads all text in the file with the specified encoding, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <param name="encoding">The encoding applied to the contents of the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, which wraps the string containing all text in the file.</returns>
  public static Task<string> ReadAllTextAsync(string path, Encoding encoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously opens a text file, reads all the text in the file, and then closes the file.</summary>
  /// <param name="path">The file to open for reading.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation, which wraps the string containing all text in the file.</returns>
  public static Task<string> ReadAllTextAsync(string path, CancellationToken cancellationToken = default);

  /// <summary>Reads the lines of a file.</summary>
  /// <param name="path">The file to read.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified by `path` was not found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specifies a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` is a directory. -or- The caller does not have the required permission.</exception>
  /// <returns>All the lines of the file, or the lines that are the result of a query.</returns>
  public static IEnumerable<string> ReadLines(string path);

  /// <summary>Read the lines of a file that has a specified encoding.</summary>
  /// <param name="path">The file to read.</param>
  /// <param name="encoding">The encoding that is applied to the contents of the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters as defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified by `path` was not found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specifies a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` is a directory. -or- The caller does not have the required permission.</exception>
  /// <returns>All the lines of the file, or the lines that are the result of a query.</returns>
  public static IEnumerable<string> ReadLines(string path, Encoding encoding);

  /// <summary>Asynchronously reads the lines of a file that has a specified encoding.</summary>
  /// <param name="path">The file to read.</param>
  /// <param name="encoding">The encoding that is applied to the contents of the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The async enumerable that represents all the lines of the file, or the lines that are the result of a query.</returns>
  public static IAsyncEnumerable<string> ReadLinesAsync(string path, Encoding encoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously reads the lines of a file.</summary>
  /// <param name="path">The file to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The async enumerable that represents all the lines of the file, or the lines that are the result of a query.</returns>
  public static IAsyncEnumerable<string> ReadLinesAsync(string path, CancellationToken cancellationToken = default);

  /// <summary>Replaces the contents of a specified file with the contents of another file, deleting the original file and creating a backup of the replaced file.</summary>
  /// <param name="sourceFileName">The name of a file that replaces the file specified by `destinationFileName`.</param>
  /// <param name="destinationFileName">The name of the file being replaced.</param>
  /// <param name="destinationBackupFileName">The name of the backup file.</param>
  /// <exception cref="T:System.ArgumentException">The path described by the `destinationFileName` or `destinationBackupFileName` parameter is not of a legal form.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `destinationFileName` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.DriveNotFoundException">An invalid drive was specified.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file described by `sourceFileName` or `destinationFileName` parameter could not be found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file. -or- The `sourceFileName` and `destinationFileName` parameters specify the same file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `sourceFileName` or `destinationFileName` parameter specifies a file that is read-only. -or- This operation is not supported on the current platform. -or- Source or destination parameters specify a directory instead of a file. -or- The caller does not have the required permission. -or `sourceFileName` and `destinationFileName` specify the same existing directory.</exception>
  public static void Replace(string sourceFileName, string destinationFileName, string destinationBackupFileName);

  /// <summary>Replaces the contents of a specified file with the contents of another file, deleting the original file and creating a backup of the replaced file, and optionally ignores merge errors.</summary>
  /// <param name="sourceFileName">The name of a file that replaces the file specified by `destinationFileName`.</param>
  /// <param name="destinationFileName">The name of the file being replaced.</param>
  /// <param name="destinationBackupFileName">The name of the backup file.</param>
  /// <param name="ignoreMetadataErrors">`true` to ignore merge errors (such as attributes and access control lists (ACLs)) from the replaced file to the replacement file; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">The path described by the `destinationFileName` or `destinationBackupFileName` parameter is not of a legal form.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `destinationFileName` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.DriveNotFoundException">An invalid drive was specified.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file described by `sourceFileName` or `destinationFileName` parameter could not be found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file. -or- `sourceFileName` and `destinationFileName` specify the same file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `sourceFileName` or `destinationFileName` parameter specifies a file that is read-only. -or- This operation is not supported on the current platform. -or- Source or destination parameters specify a directory instead of a file. -or- The caller does not have the required permission. -or `sourceFileName` and `destinationFileName` specify the same existing directory.</exception>
  public static void Replace(string sourceFileName, string destinationFileName, string destinationBackupFileName, bool ignoreMetadataErrors);

  /// <summary>Gets the target of the specified file link.</summary>
  /// <param name="linkPath">The path of the file link.</param>
  /// <param name="returnFinalTarget">`true` to follow links to the final target; `false` to return the immediate next link.</param>
  /// <exception cref="T:System.IO.IOException">The file on `linkPath` does not exist. -or- There are too many levels of symbolic links.</exception>
  /// <returns>A `System.IO.FileInfo` instance if `linkPath` exists, independently of whether the target exists or not. `null` if `linkPath` is not a link.</returns>
  public static FileSystemInfo ResolveLinkTarget(string linkPath, bool returnFinalTarget);

  /// <summary>Sets the specified `System.IO.FileAttributes` of the file or directory associated with `fileHandle`.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which `fileAttributes` should be set.</param>
  /// <param name="fileAttributes">A bitwise combination of the enumeration values.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  public static void SetAttributes(SafeFileHandle fileHandle, FileAttributes fileAttributes);

  /// <summary>Sets the specified `System.IO.FileAttributes` of the file on the specified path.</summary>
  /// <param name="path">The path to the file.</param>
  /// <param name="fileAttributes">A bitwise combination of the enumeration values.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is empty, contains only white spaces, contains invalid characters, or the file attribute is invalid.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  public static void SetAttributes(string path, FileAttributes fileAttributes);

  /// <summary>Sets the date and time the file or directory was created.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to set the creation date and time information.</param>
  /// <param name="creationTime">A `System.DateTime` containing the value to set for the creation date and time of `fileHandle`. This value is expressed in local time.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationTime` specifies a value outside the range of dates, times, or both permitted for this operation.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while performing the operation.</exception>
  public static void SetCreationTime(SafeFileHandle fileHandle, DateTime creationTime);

  /// <summary>Sets the date and time the file was created.</summary>
  /// <param name="path">The file for which to set the creation date and time information.</param>
  /// <param name="creationTime">A `System.DateTime` containing the value to set for the creation date and time of `path`. This value is expressed in local time.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while performing the operation.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationTime` specifies a value outside the range of dates, times, or both permitted for this operation.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  public static void SetCreationTime(string path, DateTime creationTime);

  /// <summary>Sets the date and time, in Coordinated Universal Time (UTC), that the file or directory was created.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to set the creation date and time information.</param>
  /// <param name="creationTimeUtc">The value to set for the creation date and time of `fileHandle`. This value is expressed in UTC time.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationTimeUtc` specifies a value outside the range of dates, times, or both permitted for this operation.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while performing the operation.</exception>
  public static void SetCreationTimeUtc(SafeFileHandle fileHandle, DateTime creationTimeUtc);

  /// <summary>Sets the date and time, in Coordinated Universal Time (UTC), that the file was created.</summary>
  /// <param name="path">The file for which to set the creation date and time information.</param>
  /// <param name="creationTimeUtc">The value to set for the creation date and time of `path`. This value is expressed in UTC time.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while performing the operation.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationTimeUtc` specifies a value outside the range of dates, times, or both permitted for this operation.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  public static void SetCreationTimeUtc(string path, DateTime creationTimeUtc);

  /// <summary>Sets the date and time the specified file or directory was last accessed.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to set the last access date and time information.</param>
  /// <param name="lastAccessTime">A `System.DateTime` containing the value to set for the last access date and time of `fileHandle`. This value is expressed in local time.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastAccessTime` specifies a value outside the range of dates, times, or both permitted for this operation.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while performing the operation.</exception>
  public static void SetLastAccessTime(SafeFileHandle fileHandle, DateTime lastAccessTime);

  /// <summary>Sets the date and time the specified file was last accessed.</summary>
  /// <param name="path">The file for which to set the access date and time information.</param>
  /// <param name="lastAccessTime">A `System.DateTime` containing the value to set for the last access date and time of `path`. This value is expressed in local time.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastAccessTime` specifies a value outside the range of dates or times permitted for this operation.</exception>
  public static void SetLastAccessTime(string path, DateTime lastAccessTime);

  /// <summary>Sets the date and time, in Coordinated Universal Time (UTC), that the specified file or directory was last accessed.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to set the last access date and time information.</param>
  /// <param name="lastAccessTimeUtc">A `System.DateTime` containing the value to set for the last access date and time of `fileHandle`. This value is expressed in UTC time.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastAccessTimeUtc` specifies a value outside the range of dates, times, or both permitted for this operation.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while performing the operation.</exception>
  public static void SetLastAccessTimeUtc(SafeFileHandle fileHandle, DateTime lastAccessTimeUtc);

  /// <summary>Sets the date and time, in Coordinated Universal Time (UTC), that the specified file was last accessed.</summary>
  /// <param name="path">The file for which to set the access date and time information.</param>
  /// <param name="lastAccessTimeUtc">A `System.DateTime` containing the value to set for the last access date and time of `path`. This value is expressed in UTC time.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastAccessTimeUtc` specifies a value outside the range of dates or times permitted for this operation.</exception>
  public static void SetLastAccessTimeUtc(string path, DateTime lastAccessTimeUtc);

  /// <summary>Sets the date and time that the specified file or directory was last written to.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to set the last write date and time information.</param>
  /// <param name="lastWriteTime">A `System.DateTime` containing the value to set for the last write date and time of `fileHandle`. This value is expressed in local time.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastWriteTime` specifies a value outside the range of dates, times, or both permitted for this operation.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while performing the operation.</exception>
  public static void SetLastWriteTime(SafeFileHandle fileHandle, DateTime lastWriteTime);

  /// <summary>Sets the date and time that the specified file was last written to.</summary>
  /// <param name="path">The file for which to set the date and time information.</param>
  /// <param name="lastWriteTime">A `System.DateTime` containing the value to set for the last write date and time of `path`. This value is expressed in local time.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastWriteTime` specifies a value outside the range of dates or times permitted for this operation.</exception>
  public static void SetLastWriteTime(string path, DateTime lastWriteTime);

  /// <summary>Sets the date and time, in Coordinated Universal Time (UTC), that the specified file or directory was last written to.</summary>
  /// <param name="fileHandle">A `Microsoft.Win32.SafeHandles.SafeFileHandle` to the file or directory for which to set the last write date and time information.</param>
  /// <param name="lastWriteTimeUtc">A `System.DateTime` containing the value to set for the last write date and time of `fileHandle`. This value is expressed in UTC time.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastWriteTimeUtc` specifies a value outside the range of dates, times, or both permitted for this operation.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while performing the operation.</exception>
  public static void SetLastWriteTimeUtc(SafeFileHandle fileHandle, DateTime lastWriteTimeUtc);

  /// <summary>Sets the date and time, in Coordinated Universal Time (UTC), that the specified file was last written to.</summary>
  /// <param name="path">The file for which to set the date and time information.</param>
  /// <param name="lastWriteTimeUtc">A `System.DateTime` containing the value to set for the last write date and time of `path`. This value is expressed in UTC time.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The specified path was not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`lastWriteTimeUtc` specifies a value outside the range of dates or times permitted for this operation.</exception>
  public static void SetLastWriteTimeUtc(string path, DateTime lastWriteTimeUtc);

  /// <summary>Sets the specified `System.IO.UnixFileMode` of the specified file handle.</summary>
  /// <param name="fileHandle">The file handle.</param>
  /// <param name="mode">The Unix file mode.</param>
  /// <exception cref="T:System.ArgumentException">The file mode is invalid.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  public static void SetUnixFileMode(SafeFileHandle fileHandle, UnixFileMode mode);

  /// <summary>Sets the specified `System.IO.UnixFileMode` of the file on the specified path.</summary>
  /// <param name="path">The path to the file.</param>
  /// <param name="mode">The Unix file mode.</param>
  /// <exception cref="T:System.ArgumentException">`path` is a zero-length string, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The file mode is invalid.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">A component of the `path` is not a directory.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  public static void SetUnixFileMode(string path, UnixFileMode mode);

  /// <summary>Creates a new file, writes the specified byte array to the file, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="bytes">The bytes to write to the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null` or the byte array is empty.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void WriteAllBytes(string path, byte[] bytes);

  /// <summary>Creates a new file, writes the specified byte array to the file, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="bytes">The bytes to write to the file.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- `path` specified a directory. -or- The caller does not have the required permission. -or- This operation is not supported on the current platform.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  public static void WriteAllBytes(string path, ReadOnlySpan<byte> bytes);

  /// <summary>Asynchronously creates a new file, writes the specified byte array to the file, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="bytes">The bytes to write to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAllBytesAsync(string path, byte[] bytes, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a new file, writes the specified byte array to the file, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="bytes">The bytes to write to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAllBytesAsync(string path, ReadOnlyMemory<byte> bytes, CancellationToken cancellationToken = default);

  /// <summary>Creates a new file, writes a collection of strings to the file, and then closes the file.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The lines to write to the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">Either `path` or `contents` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- This operation is not supported on the current platform. -or- `path` is a directory. -or- The caller does not have the required permission.</exception>
  public static void WriteAllLines(string path, IEnumerable<string> contents);

  /// <summary>Creates a new file by using the specified encoding, writes a collection of strings to the file, and then closes the file.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The lines to write to the file.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">Either `path`, `contents`, or `encoding` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`path` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- This operation is not supported on the current platform. -or- `path` is a directory. -or- The caller does not have the required permission.</exception>
  public static void WriteAllLines(string path, IEnumerable<string> contents, Encoding encoding);

  /// <summary>Creates a new file, write the specified string array to the file, and then closes the file.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The string array to write to the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">Either `path` or `contents` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void WriteAllLines(string path, string[] contents);

  /// <summary>Creates a new file, writes the specified string array to the file by using the specified encoding, and then closes the file.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The string array to write to the file.</param>
  /// <param name="encoding">An `System.Text.Encoding` object that represents the character encoding applied to the string array.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">Either `path` or `contents` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void WriteAllLines(string path, string[] contents, Encoding encoding);

  /// <summary>Asynchronously creates a new file, write the specified lines to the file by using the specified encoding, and then closes the file.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The lines to write to the file.</param>
  /// <param name="encoding">The character encoding to use.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAllLinesAsync(string path, IEnumerable<string> contents, Encoding encoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a new file, writes the specified lines to the file, and then closes the file.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The lines to write to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAllLinesAsync(string path, IEnumerable<string> contents, CancellationToken cancellationToken = default);

  /// <summary>Creates a new file, writes the specified string to the file, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The characters to write to the file.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- `path` specified a directory. -or- This operation is not supported on the current platform. The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  public static void WriteAllText(string path, ReadOnlySpan<char> contents);

  /// <summary>Creates a new file, writes the specified string to the file using the specified encoding, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The characters to write to the file.</param>
  /// <param name="encoding">The encoding to apply to the string.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` or `encoding` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- `path` specified a directory. -or- The caller does not have the required permission. -or- This operation is not supported on the current platform.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  public static void WriteAllText(string path, ReadOnlySpan<char> contents, Encoding encoding);

  /// <summary>Creates a new file, writes the specified string to the file, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The string to write to the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void WriteAllText(string path, string contents);

  /// <summary>Creates a new file, writes the specified string to the file using the specified encoding, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The string to write to the file.</param>
  /// <param name="encoding">The encoding to apply to the string.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is a zero-length string, contains only white space, or contains one or more invalid characters. You can query for invalid characters by using the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specified a file that is read-only. -or- `path` specified a file that is hidden. -or- This operation is not supported on the current platform. -or- `path` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` is in an invalid format.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void WriteAllText(string path, string contents, Encoding encoding);

  /// <summary>Asynchronously creates a new file, writes the specified string to the file using the specified encoding, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The characters to write to the file.</param>
  /// <param name="encoding">The encoding to apply to the string.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAllTextAsync(string path, ReadOnlyMemory<char> contents, Encoding encoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a new file, writes the specified string to the file, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The characters to write to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAllTextAsync(string path, ReadOnlyMemory<char> contents, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a new file, writes the specified string to the file using the specified encoding, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The string to write to the file.</param>
  /// <param name="encoding">The encoding to apply to the string.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAllTextAsync(string path, string contents, Encoding encoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a new file, writes the specified string to the file, and then closes the file. If the target file already exists, it is truncated and overwritten.</summary>
  /// <param name="path">The file to write to.</param>
  /// <param name="contents">The string to write to the file.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public static Task WriteAllTextAsync(string path, string contents, CancellationToken cancellationToken = default);
}
