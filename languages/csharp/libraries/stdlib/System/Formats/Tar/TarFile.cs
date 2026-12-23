using System.Formats.Tar;

/// <summary>Provides static methods for creating and extracting tar archives.</summary>
public class TarFile {

  /// <summary>Creates a tar stream that contains all the filesystem entries from the specified directory.</summary>
  /// <param name="sourceDirectoryName">The path of the directory to archive.</param>
  /// <param name="destination">The destination stream for the archive.</param>
  /// <param name="includeBaseDirectory">`true` to include the base directory name as the first segment in all the names of the archive entries. `false` to exclude the base directory name from the archive entry names.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` is empty. -or- `destination` does not support writing.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The `sourceDirectoryName` directory path is not found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O exception occurred.</exception>
  public static void CreateFromDirectory(string sourceDirectoryName, Stream destination, bool includeBaseDirectory);

  /// <summary>Call `TarFile.CreateFromDirectory(sourceDirectoryName, destination, includeBaseDirectory, format)`.</summary>
  public static void CreateFromDirectory(string sourceDirectoryName, Stream destination, bool includeBaseDirectory, TarEntryFormat format);

  /// <summary>Call `TarFile.CreateFromDirectory(sourceDirectoryName, destination, includeBaseDirectory, options)`.</summary>
  public static void CreateFromDirectory(string sourceDirectoryName, Stream destination, bool includeBaseDirectory, TarWriterOptions options);

  /// <summary>Creates a tar file that contains all the filesystem entries from the specified directory.</summary>
  /// <param name="sourceDirectoryName">The path of the directory to archive.</param>
  /// <param name="destinationFileName">The path of the destination archive file.</param>
  /// <param name="includeBaseDirectory">`true` to include the base directory name as the first path segment in all the names of the archive entries. `false` to exclude the base directory name from the entry name paths.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` or `destinationFileName` is empty.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The `sourceDirectoryName` directory path is not found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O exception occurred.</exception>
  public static void CreateFromDirectory(string sourceDirectoryName, string destinationFileName, bool includeBaseDirectory);

  /// <summary>Call `TarFile.CreateFromDirectory(sourceDirectoryName, destinationFileName, includeBaseDirectory, format)`.</summary>
  public static void CreateFromDirectory(string sourceDirectoryName, string destinationFileName, bool includeBaseDirectory, TarEntryFormat format);

  /// <summary>Call `TarFile.CreateFromDirectory(sourceDirectoryName, destinationFileName, includeBaseDirectory, options)`.</summary>
  public static void CreateFromDirectory(string sourceDirectoryName, string destinationFileName, bool includeBaseDirectory, TarWriterOptions options);

  /// <summary>Asynchronously creates a tar stream that contains all the filesystem entries from the specified directory.</summary>
  /// <param name="sourceDirectoryName">The path of the directory to archive.</param>
  /// <param name="destination">The destination stream of the archive.</param>
  /// <param name="includeBaseDirectory">`true` to include the base directory name as the first path segment in all the names of the archive entries. `false` to exclude the base directory name from the entry name paths.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destination` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` is empty. -or- `destination` does not support writing.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The `sourceDirectoryName` directory path is not found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O exception occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous creation operation.</returns>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, Stream destination, bool includeBaseDirectory, CancellationToken cancellationToken = default);

  /// <summary>Call `TarFile.CreateFromDirectoryAsync(sourceDirectoryName, destination, includeBaseDirectory, format, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, Stream destination, bool includeBaseDirectory, TarEntryFormat format, CancellationToken cancellationToken = default);

  /// <summary>Call `TarFile.CreateFromDirectoryAsync(sourceDirectoryName, destination, includeBaseDirectory, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, Stream destination, bool includeBaseDirectory, TarWriterOptions options, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a tar archive from the contents of the specified directory, and outputs them into the specified path. Can optionally include the base directory as the prefix for the entry names.</summary>
  /// <param name="sourceDirectoryName">The path of the directory to archive.</param>
  /// <param name="destinationFileName">The path of the destination archive file.</param>
  /// <param name="includeBaseDirectory">`true` to include the base directory name as the first path segment in all the names of the archive entries. `false` to exclude the base directory name from the entry name paths.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` or `destinationFileName` is empty.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The `sourceDirectoryName` directory path is not found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O exception occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous creation operation.</returns>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, string destinationFileName, bool includeBaseDirectory, CancellationToken cancellationToken = default);

  /// <summary>Call `TarFile.CreateFromDirectoryAsync(sourceDirectoryName, destinationFileName, includeBaseDirectory, format, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, string destinationFileName, bool includeBaseDirectory, TarEntryFormat format, CancellationToken cancellationToken = default);

  /// <summary>Call `TarFile.CreateFromDirectoryAsync(sourceDirectoryName, destinationFileName, includeBaseDirectory, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, string destinationFileName, bool includeBaseDirectory, TarWriterOptions options, CancellationToken cancellationToken = default);

  /// <summary>Extracts the contents of a stream that represents a tar archive into the specified directory.</summary>
  /// <param name="source">The stream containing the tar archive.</param>
  /// <param name="destinationDirectoryName">The path of the destination directory where the filesystem entries should be extracted.</param>
  /// <param name="overwriteFiles">`true` to overwrite files and directories in `destinationDirectoryName`; `false` to avoid overwriting, and throw if any files or directories are found with existing names.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The `destinationDirectoryName` directory path is not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Permissions are insufficient.</exception>
  /// <exception cref="T:System.ArgumentException">Extracting one of the tar entries would have resulted in a file outside the specified destination directory. -or- `destinationDirectoryName` is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O exception occurred.</exception>
  public static void ExtractToDirectory(Stream source, string destinationDirectoryName, bool overwriteFiles);

  /// <summary>Call `TarFile.ExtractToDirectory(source, destinationDirectoryName, options)`.</summary>
  public static void ExtractToDirectory(Stream source, string destinationDirectoryName, TarExtractOptions options);

  /// <summary>Extracts the contents of a tar file into the specified directory.</summary>
  /// <param name="sourceFileName">The path of the tar file to extract.</param>
  /// <param name="destinationDirectoryName">The path of the destination directory where the filesystem entries should be extracted.</param>
  /// <param name="overwriteFiles">`true` to overwrite files and directories in `destinationDirectoryName`; `false` to avoid overwriting, and throw if any files or directories are found with existing names.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The `destinationDirectoryName` directory path is not found.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The `sourceFileName` file path is not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Permissions are insufficient.</exception>
  /// <exception cref="T:System.ArgumentException">Extracting one of the tar entries would have resulted in a file outside the specified destination directory. -or- `sourceFileName` or `destinationDirectoryName` is empty.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O exception occurred.</exception>
  public static void ExtractToDirectory(string sourceFileName, string destinationDirectoryName, bool overwriteFiles);

  /// <summary>Call `TarFile.ExtractToDirectory(sourceFileName, destinationDirectoryName, options)`.</summary>
  public static void ExtractToDirectory(string sourceFileName, string destinationDirectoryName, TarExtractOptions options);

  /// <summary>Asynchronously extracts the contents of a stream that represents a tar archive into the specified directory.</summary>
  /// <param name="source">The stream containing the tar archive.</param>
  /// <param name="destinationDirectoryName">The path of the destination directory where the filesystem entries should be extracted.</param>
  /// <param name="overwriteFiles">`true` to overwrite files and directories in `destinationDirectoryName`; `false` to avoid overwriting, and throw if any files or directories are found with existing names.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The `destinationDirectoryName` directory path is not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Permissions are insufficient.</exception>
  /// <exception cref="T:System.ArgumentException">Extracting one of the tar entries would have resulted in a file outside the specified destination directory. -or- `destinationDirectoryName` is empty. -or- `source` does not support reading.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O exception occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous extraction operation.</returns>
  public static Task ExtractToDirectoryAsync(Stream source, string destinationDirectoryName, bool overwriteFiles, CancellationToken cancellationToken = default);

  /// <summary>Call `TarFile.ExtractToDirectoryAsync(source, destinationDirectoryName, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ExtractToDirectoryAsync(Stream source, string destinationDirectoryName, TarExtractOptions options, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously extracts the contents of a tar file into the specified directory.</summary>
  /// <param name="sourceFileName">The path of the tar file to extract.</param>
  /// <param name="destinationDirectoryName">The path of the destination directory where the filesystem entries should be extracted.</param>
  /// <param name="overwriteFiles">`true` to overwrite files and directories in `destinationDirectoryName`; `false` to avoid overwriting, and throw if any files or directories are found with existing names.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The `destinationDirectoryName` directory path is not found.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The `sourceFileName` file path is not found.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Permissions are insufficient.</exception>
  /// <exception cref="T:System.ArgumentException">Extracting one of the tar entries would have resulted in a file outside the specified destination directory. -or- `sourceFileName` or `destinationDirectoryName` is empty.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O exception occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous extraction operation.</returns>
  public static Task ExtractToDirectoryAsync(string sourceFileName, string destinationDirectoryName, bool overwriteFiles, CancellationToken cancellationToken = default);

  /// <summary>Call `TarFile.ExtractToDirectoryAsync(sourceFileName, destinationDirectoryName, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ExtractToDirectoryAsync(string sourceFileName, string destinationDirectoryName, TarExtractOptions options, CancellationToken cancellationToken = default);
}
