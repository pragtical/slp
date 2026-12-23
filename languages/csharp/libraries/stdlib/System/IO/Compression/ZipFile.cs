using System.IO.Compression;

/// <summary>Provides static methods for creating, extracting, and opening zip archives.</summary>
public class ZipFile {

  /// <summary>Creates a zip archive in the specified stream that contains the files and directories from the specified directory.</summary>
  /// <param name="sourceDirectoryName">The path to the directory to be archived, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="destination">The stream where the zip archive is to be stored.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- The `destination` stream does not support writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destination` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">A file in the specified directory could not be opened. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` contains an invalid format.</exception>
  public static void CreateFromDirectory(string sourceDirectoryName, Stream destination);

  /// <summary>Creates a zip archive in the specified stream that contains the files and directories from the specified directory, uses the specified compression level, and optionally includes the base directory.</summary>
  /// <param name="sourceDirectoryName">The path to the directory to be archived, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="destination">The stream where the zip archive is to be stored.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression effectiveness when creating the entry.</param>
  /// <param name="includeBaseDirectory">`true` to include the directory name from `sourceDirectoryName` at the root of the archive; `false` to include only the contents of the directory.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- The `destination` stream does not support writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destination` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">A file in the specified directory could not be opened. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`compressionLevel` is not a valid `System.IO.Compression.CompressionLevel` value.</exception>
  public static void CreateFromDirectory(string sourceDirectoryName, Stream destination, CompressionLevel compressionLevel, bool includeBaseDirectory);

  /// <summary>Creates a zip archive in the specified stream that contains the files and directories from the specified directory, uses the specified compression level and character encoding for entry names and comments, and optionally includes the base directory.</summary>
  /// <param name="sourceDirectoryName">The path to the directory to be archived, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="destination">The stream where the zip archive is to be stored.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression effectiveness when creating the entry.</param>
  /// <param name="includeBaseDirectory">`true` to include the directory name from `sourceDirectoryName` at the root of the archive; `false` to include only the contents of the directory.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- The `destination` stream does not support writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destination` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">A file in the specified directory could not be opened. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`compressionLevel` is not a valid `System.IO.Compression.CompressionLevel` value.</exception>
  public static void CreateFromDirectory(string sourceDirectoryName, Stream destination, CompressionLevel compressionLevel, bool includeBaseDirectory, Encoding entryNameEncoding);

  /// <summary>Call `ZipFile.CreateFromDirectory(sourceDirectoryName, destination, options)`.</summary>
  public static void CreateFromDirectory(string sourceDirectoryName, Stream destination, ZipFileCreationOptions options);

  /// <summary>Creates a zip archive that contains the files and directories from the specified directory.</summary>
  /// <param name="sourceDirectoryName">The path to the directory to be archived, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="destinationArchiveFileName">The path of the archive to be created, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` or `destinationArchiveFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationArchiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName` or `destinationArchiveFileName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`destinationArchiveFileName` already exists. -or- A file in the specified directory could not be opened. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`destinationArchiveFileName` specifies a directory. -or- The caller does not have the required permission to access the directory specified in `sourceDirectoryName` or the file specified in `destinationArchiveFileName`.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` or `destinationArchiveFileName` contains an invalid format. -or- The zip archive does not support writing.</exception>
  public static void CreateFromDirectory(string sourceDirectoryName, string destinationArchiveFileName);

  /// <summary>Creates a zip archive that contains the files and directories from the specified directory, uses the specified compression level, and optionally includes the base directory.</summary>
  /// <param name="sourceDirectoryName">The path to the directory to be archived, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="destinationArchiveFileName">The path of the archive to be created, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression effectiveness when creating the entry.</param>
  /// <param name="includeBaseDirectory">`true` to include the directory name from `sourceDirectoryName` at the root of the archive; `false` to include only the contents of the directory.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` or `destinationArchiveFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationArchiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName` or `destinationArchiveFileName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`destinationArchiveFileName` already exists. -or- A file in the specified directory could not be opened. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`destinationArchiveFileName` specifies a directory. -or- The caller does not have the required permission to access the directory specified in `sourceDirectoryName` or the file specified in `destinationArchiveFileName`.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` or `destinationArchiveFileName` contains an invalid format. -or- The zip archive does not support writing.</exception>
  public static void CreateFromDirectory(string sourceDirectoryName, string destinationArchiveFileName, CompressionLevel compressionLevel, bool includeBaseDirectory);

  /// <summary>Creates a zip archive that contains the files and directories from the specified directory, uses the specified compression level and character encoding for entry names and comments, and optionally includes the base directory.</summary>
  /// <param name="sourceDirectoryName">The path to the directory to be archived, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="destinationArchiveFileName">The path of the archive to be created, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression effectiveness when creating the entry.</param>
  /// <param name="includeBaseDirectory">`true` to include the directory name from `sourceDirectoryName` at the root of the archive; `false` to include only the contents of the directory.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` or `destinationArchiveFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- `entryNameEncoding` is set to a Unicode encoding other than UTF-8.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationArchiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName` or `destinationArchiveFileName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`destinationArchiveFileName` already exists. -or- A file in the specified directory could not be opened. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`destinationArchiveFileName` specifies a directory. -or- The caller does not have the required permission to access the directory specified in `sourceDirectoryName` or the file specified in `destinationArchiveFileName`.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` or `destinationArchiveFileName` contains an invalid format. -or- The zip archive does not support writing.</exception>
  public static void CreateFromDirectory(string sourceDirectoryName, string destinationArchiveFileName, CompressionLevel compressionLevel, bool includeBaseDirectory, Encoding entryNameEncoding);

  /// <summary>Call `ZipFile.CreateFromDirectory(sourceDirectoryName, destinationArchiveFileName, options)`.</summary>
  public static void CreateFromDirectory(string sourceDirectoryName, string destinationArchiveFileName, ZipFileCreationOptions options);

  /// <summary>Asynchronously creates a zip archive in the specified stream that contains the files and directories from the specified directory, using the specified compression level and character encoding for entry names, and optionally including the base directory.</summary>
  /// <param name="sourceDirectoryName">The path to the directory to be archived, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="destination">The stream where the zip archive is to be stored.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression effectiveness when creating the entry.</param>
  /// <param name="includeBaseDirectory">`true` to include the directory name from `sourceDirectoryName` at the root of the archive; `false` to include only the contents of the directory.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- The `destination` stream does not support writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destination` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">A file in the specified directory could not be opened. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`compressionLevel` is not a valid `System.IO.Compression.CompressionLevel` value.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, Stream destination, CompressionLevel compressionLevel, bool includeBaseDirectory, Encoding entryNameEncoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a zip archive in the specified stream that contains the files and directories from the specified directory, using the specified compression level, and optionally including the base directory.</summary>
  /// <param name="sourceDirectoryName">The path to the directory to be archived, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="destination">The stream where the zip archive is to be stored.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression effectiveness when creating the entry.</param>
  /// <param name="includeBaseDirectory">`true` to include the directory name from `sourceDirectoryName` at the root of the archive; `false` to include only the contents of the directory.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- The `destination` stream does not support writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destination` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">A file in the specified directory could not be opened. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`compressionLevel` is not a valid `System.IO.Compression.CompressionLevel` value.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, Stream destination, CompressionLevel compressionLevel, bool includeBaseDirectory, CancellationToken cancellationToken = default);

  /// <summary>Call `ZipFile.CreateFromDirectoryAsync(sourceDirectoryName, destination, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, Stream destination, ZipFileCreationOptions options, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a zip archive in the specified stream that contains the files and directories from the specified directory.</summary>
  /// <param name="sourceDirectoryName">The path to the directory to be archived, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="destination">The stream where the zip archive is to be stored.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- The `destination` stream does not support writing.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destination` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">A file in the specified directory could not be opened. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, Stream destination, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a zip archive at the path `destinationArchiveFileName` that contains the files and directories in the directory specified by `sourceDirectoryName`.</summary>
  /// <param name="sourceDirectoryName">The path to the directory on the file system to be archived.</param>
  /// <param name="destinationArchiveFileName">The name of the archive to be created.</param>
  /// <param name="compressionLevel">One of the enumeration values that specifies the level of the compression (speed/memory vs. compressed size trade-off).</param>
  /// <param name="includeBaseDirectory">`true` to indicate that a directory named `sourceDirectoryName` should be included at the root of the archive. `false` to indicate that the files and directories in `sourceDirectoryName` should be included directly in the archive.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this ZipArchive.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` or `destinationArchiveFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by `InvalidPathChars`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationArchiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName` or `destinationArchiveFileName`, the specified path, file name, or both exceed the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified in `sourceDirectoryName` or `destinationArchiveFileName` is invalid, (for example, it is on an unmapped drive). -or- The directory specified by `sourceDirectoryName` does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">`destinationArchiveFileName` already exists. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`destinationArchiveFileName` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` or `destinationArchiveFileName` is in an invalid format.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, string destinationArchiveFileName, CompressionLevel compressionLevel, bool includeBaseDirectory, Encoding entryNameEncoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a zip archive at the path `destinationArchiveFileName` that contains the files and directories in the directory specified by `sourceDirectoryName`.</summary>
  /// <param name="sourceDirectoryName">The path to the directory on the file system to be archived.</param>
  /// <param name="destinationArchiveFileName">The name of the archive to be created.</param>
  /// <param name="compressionLevel">One of the enumeration values that specifies the level of the compression (speed/memory vs. compressed size trade-off).</param>
  /// <param name="includeBaseDirectory">`true` to indicate that a directory named `sourceDirectoryName` should be included at the root of the archive. `false` to indicate that the files and directories in `sourceDirectoryName` should be included directly in the archive.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` or `destinationArchiveFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by `InvalidPathChars`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationArchiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName` or `destinationArchiveFileName`, the specified path, file name, or both exceed the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified in `sourceDirectoryName` or `destinationArchiveFileName` is invalid, (for example, it is on an unmapped drive). -or- The directory specified by `sourceDirectoryName` does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">`destinationArchiveFileName` already exists. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`destinationArchiveFileName` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` or `destinationArchiveFileName` is in an invalid format.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, string destinationArchiveFileName, CompressionLevel compressionLevel, bool includeBaseDirectory, CancellationToken cancellationToken = default);

  /// <summary>Call `ZipFile.CreateFromDirectoryAsync(sourceDirectoryName, destinationArchiveFileName, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, string destinationArchiveFileName, ZipFileCreationOptions options, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a zip archive at the path `destinationArchiveFileName` that contains the files and directories from the directory specified by `sourceDirectoryName`.</summary>
  /// <param name="sourceDirectoryName">The path to the directory on the file system to be archived.</param>
  /// <param name="destinationArchiveFileName">The name of the archive to be created.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` or `destinationArchiveFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by `InvalidPathChars`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationArchiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceDirectoryName` or `destinationArchiveFileName`, the specified path, file name, or both exceed the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified in `sourceDirectoryName` or `destinationArchiveFileName` is invalid, (for example, it is on an unmapped drive). -or- The directory specified by `sourceDirectoryName` does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">`destinationArchiveFileName` already exists. -or- An I/O error occurred while opening a file to be archived.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`destinationArchiveFileName` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceDirectoryName` or `destinationArchiveFileName` is in an invalid format.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task CreateFromDirectoryAsync(string sourceDirectoryName, string destinationArchiveFileName, CancellationToken cancellationToken = default);

  /// <summary>Extracts all the files from the zip archive stored in the specified stream and places them in the specified destination directory on the file system.</summary>
  /// <param name="source">The stream from which the zip archive is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `source` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- An archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive contained in the `source` stream is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  public static void ExtractToDirectory(Stream source, string destinationDirectoryName);

  /// <summary>Extracts all the files from the zip archive stored in the specified stream and places them in the specified destination directory on the file system, and optionally allows choosing if the files in the destination directory should be overwritten.</summary>
  /// <param name="source">The stream from which the zip archive is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="overwriteFiles">`true` to overwrite files; `false` otherwise.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `source` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- `overwriteFiles` is `false` and an archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive contained in the `source` stream is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  public static void ExtractToDirectory(Stream source, string destinationDirectoryName, bool overwriteFiles);

  /// <summary>Call `ZipFile.ExtractToDirectory(source, destinationDirectoryName, options)`.</summary>
  public static void ExtractToDirectory(Stream source, string destinationDirectoryName, ZipExtractionOptions options);

  /// <summary>Extracts all the files from the zip archive stored in the specified stream and places them in the specified destination directory on the file system and uses the specified character encoding for entry names and comments.</summary>
  /// <param name="source">The stream from which the zip archive is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- `entryNameEncoding` is set to a Unicode encoding other than UTF-8.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `source` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- An archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive contained in the `source` stream is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  public static void ExtractToDirectory(Stream source, string destinationDirectoryName, Encoding entryNameEncoding);

  /// <summary>Extracts all the files from the zip archive stored in the specified stream and places them in the specified destination directory on the file system, uses the specified character encoding for entry names and comments, and optionally allows choosing if the files in the destination directory should be overwritten.</summary>
  /// <param name="source">The stream from which the zip archive is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <param name="overwriteFiles">`true` to overwrite files; `false` otherwise.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- `entryNameEncoding` is set to a Unicode encoding other than UTF-8.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `source` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- `overwriteFiles` is `false` and an archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive contained in the `source` stream is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  public static void ExtractToDirectory(Stream source, string destinationDirectoryName, Encoding entryNameEncoding, bool overwriteFiles);

  /// <summary>Extracts all the files in the specified zip archive to a directory on the file system.</summary>
  /// <param name="sourceArchiveFileName">The path to the archive that is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` or `sourceArchiveFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `sourceArchiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` or `sourceArchiveFileName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- An archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` or `sourceArchiveFileName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceArchiveFileName` was not found.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive specified by `sourceArchiveFileName` is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  public static void ExtractToDirectory(string sourceArchiveFileName, string destinationDirectoryName);

  /// <summary>Extracts all of the files in the specified archive to a directory on the file system.</summary>
  /// <param name="sourceArchiveFileName">The path on the file system to the archive that is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the destination directory on the file system.</param>
  /// <param name="overwriteFiles">`true` to overwrite files; `false` otherwise.</param>
  /// <exception cref="T:System.ArgumentException">`sourceArchiveFileName` or `destinationDirectoryName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by `System.IO.Path.InvalidPathChars`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceArchiveFileName` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`sourceArchiveFileName` or `destinationDirectoryName` specifies a path, a file name, or both that exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified by `sourceArchiveFileName` or `destinationDirectoryName` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`overwriteFiles` is `false` and `destinationDirectoryName` already contains a file with the same name as a file that's being extracted. -or- An I/O error has occurred. -or- The name of a `System.IO.Compression.ZipArchiveEntry` is zero-length, contains only whitespace, or contains one or more invalid characters as defined by `System.IO.Path.InvalidPathChars`. -or- Extracting a `System.IO.Compression.ZipArchiveEntry` would result in a file destination that is outside the destination directory (for example, because of parent directory accessors). -or- A `System.IO.Compression.ZipArchiveEntry` has the same name as an entry from the same archive that's already been extracted.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceArchiveFileName` or `destinationDirectoryName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceArchiveFileName` was not found.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive specified by `sourceArchiveFileName` is not a valid `System.IO.Compression.ZipArchive`. -or- A `System.IO.Compression.ZipArchiveEntry` was not found or was corrupt. -or- A `System.IO.Compression.ZipArchiveEntry` has been compressed using a compression method that isn't supported.</exception>
  public static void ExtractToDirectory(string sourceArchiveFileName, string destinationDirectoryName, bool overwriteFiles);

  /// <summary>Call `ZipFile.ExtractToDirectory(sourceArchiveFileName, destinationDirectoryName, options)`.</summary>
  public static void ExtractToDirectory(string sourceArchiveFileName, string destinationDirectoryName, ZipExtractionOptions options);

  /// <summary>Extracts all the files in the specified zip archive to a directory on the file system and uses the specified character encoding for entry names and comments.</summary>
  /// <param name="sourceArchiveFileName">The path to the archive that is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` or `sourceArchiveFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- `entryNameEncoding` is set to a Unicode encoding other than UTF-8.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `sourceArchiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` or `sourceArchiveFileName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- An archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` or `sourceArchiveFileName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceArchiveFileName` was not found.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive specified by `sourceArchiveFileName` is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  public static void ExtractToDirectory(string sourceArchiveFileName, string destinationDirectoryName, Encoding entryNameEncoding);

  /// <summary>Extracts all of the files in the specified archive to a directory on the file system.</summary>
  /// <param name="sourceArchiveFileName">The path on the file system to the archive that is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the destination directory on the file system.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading entry names and comments in this `System.IO.Compression.ZipArchive`.</param>
  /// <param name="overwriteFiles">`true` to overwrite files; `false` otherwise.</param>
  /// <exception cref="T:System.ArgumentException">`sourceArchiveFileName` or `destinationDirectoryName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by `System.IO.Path.InvalidPathChars`. -or- `entryNameEncoding` is set to a Unicode encoding other than UTF-8.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceArchiveFileName` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`sourceArchiveFileName` or `destinationDirectoryName` specifies a path, a file name, or both that exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified by `sourceArchiveFileName` or `destinationDirectoryName` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`overwriteFiles` is `false` and an archive entry to extract has the same name as a file that already exists in `destinationDirectoryName`. -or- An I/O error has occurred. -or- The name of a `System.IO.Compression.ZipArchiveEntry` is zero-length, contains only whitespace, or contains one or more invalid characters as defined by `System.IO.Path.InvalidPathChars`. -or- Extracting a `System.IO.Compression.ZipArchiveEntry` would result in a file destination that is outside the destination directory (for example, because of parent directory accessors). -or- A `System.IO.Compression.ZipArchiveEntry` has the same name as an already extracted entry from the same archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceArchiveFileName` or `destinationDirectoryName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceArchiveFileName` was not found.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive specified by `sourceArchiveFileName` is not a valid `System.IO.Compression.ZipArchive`. -or- An archive entry was not found or was corrupt. -or- An archive entry has been compressed using a compression method that isn't supported.</exception>
  public static void ExtractToDirectory(string sourceArchiveFileName, string destinationDirectoryName, Encoding entryNameEncoding, bool overwriteFiles);

  /// <summary>Asynchronously extracts all the files from the zip archive stored in the specified stream and places them in the specified destination directory on the file system, and optionally allows choosing if the files in the destination directory should be overwritten.</summary>
  /// <param name="source">The stream from which the zip archive is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="overwriteFiles">`true` to overwrite files; `false` otherwise.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `source` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- `overwriteFiles` is `false` and an archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive contained in the `source` stream is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToDirectoryAsync(Stream source, string destinationDirectoryName, bool overwriteFiles, CancellationToken cancellationToken = default);

  /// <summary>Call `ZipFile.ExtractToDirectoryAsync(source, destinationDirectoryName, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ExtractToDirectoryAsync(Stream source, string destinationDirectoryName, ZipExtractionOptions options, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously extracts all the files from the zip archive stored in the specified stream and places them in the specified destination directory on the file system, uses the specified character encoding for entry names, and optionally allows choosing if the files in the destination directory should be overwritten.</summary>
  /// <param name="source">The stream from which the zip archive is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <param name="overwriteFiles">`true` to overwrite files; `false` otherwise.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- `entryNameEncoding` is set to a Unicode encoding other than UTF-8.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `source` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- `overwriteFiles` is `false` and an archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive contained in the `source` stream is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToDirectoryAsync(Stream source, string destinationDirectoryName, Encoding entryNameEncoding, bool overwriteFiles, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously extracts all the files from the zip archive stored in the specified stream and places them in the specified destination directory on the file system and uses the specified character encoding for entry names.</summary>
  /// <param name="source">The stream from which the zip archive is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- `entryNameEncoding` is set to a Unicode encoding other than UTF-8.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `source` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- An archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive contained in the `source` stream is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToDirectoryAsync(Stream source, string destinationDirectoryName, Encoding entryNameEncoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously extracts all the files from the zip archive stored in the specified stream and places them in the specified destination directory on the file system.</summary>
  /// <param name="source">The stream from which the zip archive is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` or `source` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path in `destinationDirectoryName` exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an archive entry would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- An archive entry to extract has the same name as an entry that has already been extracted or that exists in `destinationDirectoryName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to access the archive or the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive contained in the `source` stream is not a valid zip archive. -or- An archive entry was not found or was corrupt. -or- An archive entry was compressed by using a compression method that isn't supported.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToDirectoryAsync(Stream source, string destinationDirectoryName, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously extracts all of the files in the specified archive to a directory on the file system.</summary>
  /// <param name="sourceArchiveFileName">The path to the archive on the file system that is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="overwriteFiles">`true` to overwrite files; `false` otherwise.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceArchiveFileName` or `destinationDirectoryName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceArchiveFileName` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`sourceArchiveFileName` or `destinationDirectoryName` specifies a path, file name, or both that exceeds the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified by `sourceArchiveFileName` or `destinationDirectoryName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred. -or- An archive entry's name is zero-length, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- Extracting an archive entry would result in a file destination that is outside the destination directory (for example, because of parent directory accessors). -or- An archive entry has the same name as an already extracted entry from the same archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceArchiveFileName` or `destinationDirectoryName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceArchiveFileName` was not found.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">`sourceArchiveFileName` not a valid ZipArchive. -or- An archive entry was not found or was corrupt. -or- An archive entry has been compressed using a compression method that isn't supported.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToDirectoryAsync(string sourceArchiveFileName, string destinationDirectoryName, bool overwriteFiles, CancellationToken cancellationToken = default);

  /// <summary>Call `ZipFile.ExtractToDirectoryAsync(sourceArchiveFileName, destinationDirectoryName, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ExtractToDirectoryAsync(string sourceArchiveFileName, string destinationDirectoryName, ZipExtractionOptions options, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously extracts all of the files in the specified archive to a directory on the file system. The specified directory must not exist. This method will create all subdirectories and the specified directory. If there is an error while extracting the archive, the archive will remain partially extracted. Each entry will be extracted such that the extracted file has the same relative path to the destinationDirectoryName as the entry has to the archive. The path is permitted to specify relative or absolute path information. Relative path information is interpreted as relative to the current working directory. If a file to be archived has an invalid last modified time, the first datetime representable in the zip timestamp format (midnight on January 1, 1980) will be used.</summary>
  /// <param name="sourceArchiveFileName">The path to the archive on the file system that is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this ZipArchive.</param>
  /// <param name="overwriteFiles">`true` to overwrite files; `false` otherwise.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceArchiveFileName` or `destinationDirectoryName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceArchiveFileName` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`sourceArchiveFileName` or `destinationDirectoryName` specifies a path, file name, or both that exceeds the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified by `sourceArchiveFileName` or `destinationDirectoryName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred. -or- An archive entry's name is zero-length, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- Extracting an archive entry would result in a file destination that is outside the destination directory (for example, because of parent directory accessors). -or- An archive entry has the same name as an already extracted entry from the same archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceArchiveFileName` or `destinationDirectoryName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceArchiveFileName` was not found.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive specified by `sourceArchiveFileName` is not a valid ZipArchive. -or- An archive entry was not found or was corrupt. -or- An archive entry has been compressed using a compression method that isn't supported.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToDirectoryAsync(string sourceArchiveFileName, string destinationDirectoryName, Encoding entryNameEncoding, bool overwriteFiles, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously extracts all of the files in the specified archive to a directory on the file system.</summary>
  /// <param name="sourceArchiveFileName">The path to the archive on the file system that is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory on the file system. The directory specified must not exist, but the directory that it is contained in must exist.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this ZipArchive.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceArchiveFileName` or `destinationDirectoryName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceArchiveFileName` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`sourceArchiveFileName` or `destinationDirectoryName` specifies a path, file name, or both that exceeds the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified by `sourceArchiveFileName` or `destinationDirectoryName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred. -or- An archive entry's name is zero-length, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- Extracting an archive entry would result in a file destination that is outside the destination directory (for example, because of parent directory accessors). -or- An archive entry has the same name as an already extracted entry from the same archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceArchiveFileName` or `destinationDirectoryName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceArchiveFileName` was not found.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive specified by `sourceArchiveFileName` is not a valid ZipArchive. -or- An archive entry was not found or was corrupt. -or- An archive entry has been compressed using a compression method that isn't supported.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToDirectoryAsync(string sourceArchiveFileName, string destinationDirectoryName, Encoding entryNameEncoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously extracts all of the files in the specified archive to a directory on the file system.</summary>
  /// <param name="sourceArchiveFileName">The path to the archive on the file system that is to be extracted.</param>
  /// <param name="destinationDirectoryName">The path to the directory in which to place the extracted files, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceArchiveFileName` or `destinationDirectoryName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceArchiveFileName` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`sourceArchiveFileName` or `destinationDirectoryName` specifies a path, file name, or both that exceeds the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified by `sourceArchiveFileName` or `destinationDirectoryName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred. -or- An archive entry's name is zero-length, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- Extracting an archive entry would result in a file destination that is outside the destination directory (for example, because of parent directory accessors). -or- An archive entry has the same name as an already extracted entry from the same archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceArchiveFileName` or `destinationDirectoryName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceArchiveFileName` was not found.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The archive specified by `sourceArchiveFileName` is not a valid ZipArchive. -or- An archive entry was not found or was corrupt. -or- An archive entry has been compressed using a compression method that isn't supported.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToDirectoryAsync(string sourceArchiveFileName, string destinationDirectoryName, CancellationToken cancellationToken = default);

  /// <summary>Opens a zip archive at the specified path and in the specified mode.</summary>
  /// <param name="archiveFileName">The path to the archive to open, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="mode">One of the enumeration values that specifies the actions that are allowed on the entries in the opened archive.</param>
  /// <exception cref="T:System.ArgumentException">`archiveFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`archiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `archiveFileName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`archiveFileName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`archiveFileName` could not be opened. -or- `mode` is set to `System.IO.Compression.ZipArchiveMode.Create`, but the file specified in `archiveFileName` already exists. -or- An unspecified I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`archiveFileName` specifies a directory. -or- The caller does not have the required permission to access the file specified in `archiveFileName`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` specifies an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`mode` is set to `System.IO.Compression.ZipArchiveMode.Read`, but the file specified in `archiveFileName` is not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`archiveFileName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">`archiveFileName` could not be interpreted as a zip archive. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update`, but an entry is missing or corrupt and cannot be read. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update`, but an entry is too large to fit into memory.</exception>
  /// <returns>The opened zip archive.</returns>
  public static ZipArchive Open(string archiveFileName, ZipArchiveMode mode);

  /// <summary>Opens a zip archive at the specified path, in the specified mode, and by using the specified character encoding for entry names and comments.</summary>
  /// <param name="archiveFileName">The path to the archive to open, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="mode">One of the enumeration values that specifies the actions that are allowed on the entries in the opened archive.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <exception cref="T:System.ArgumentException">`archiveFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- `entryNameEncoding` is set to a Unicode encoding other than UTF-8.</exception>
  /// <exception cref="T:System.ArgumentNullException">`archiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `archiveFileName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`archiveFileName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`archiveFileName` could not be opened. -or- `mode` is set to `System.IO.Compression.ZipArchiveMode.Create`, but the file specified in `archiveFileName` already exists. -or- An unspecified I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`archiveFileName` specifies a directory. -or- The caller does not have the required permission to access the file specified in `archiveFileName`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` specifies an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`mode` is set to `System.IO.Compression.ZipArchiveMode.Read`, but the file specified in `archiveFileName` is not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`archiveFileName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">`archiveFileName` could not be interpreted as a zip archive. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update`, but an entry is missing or corrupt and cannot be read. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update`, but an entry is too large to fit into memory.</exception>
  /// <returns>The opened zip archive.</returns>
  public static ZipArchive Open(string archiveFileName, ZipArchiveMode mode, Encoding entryNameEncoding);

  /// <summary>Asynchronously opens a `ZipArchive` on the specified `archiveFileName` in the specified `ZipArchiveMode` mode.</summary>
  /// <param name="archiveFileName">The path on the filesystem to open the archive on.</param>
  /// <param name="mode">One of the enumeration values that specifies the actions that are allowed on the entries in the opened archive.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this ZipArchive.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`archiveFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars.</exception>
  /// <exception cref="T:System.ArgumentNullException">`archiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`archiveFileName` exceeds the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`archiveFileName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An unspecified I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`archiveFileName` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` specified an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `archiveFileName` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`archiveFileName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The specified file could not be interpreted as a zip file. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is missing from the archive or is corrupt and cannot be read. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is too large to fit into memory.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task<ZipArchive> OpenAsync(string archiveFileName, ZipArchiveMode mode, Encoding entryNameEncoding, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously opens a `ZipArchive` on the specified `archiveFileName` in the specified `ZipArchiveMode` mode.</summary>
  /// <param name="archiveFileName">The path on the filesystem to open the archive on.</param>
  /// <param name="mode">One of the enumeration values that specifies the actions that are allowed on the entries in the opened archive.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`archiveFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars.</exception>
  /// <exception cref="T:System.ArgumentNullException">`archiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`archiveFileName` exceeds the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified `archiveFileName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An unspecified I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`archiveFileName` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` specified an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `archiveFileName` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`archiveFileName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The specified file could not be interpreted as a zip file. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is missing from the archive or is corrupt and cannot be read. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is too large to fit into memory.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task<ZipArchive> OpenAsync(string archiveFileName, ZipArchiveMode mode, CancellationToken cancellationToken = default);

  /// <summary>Opens a zip archive for reading at the specified path.</summary>
  /// <param name="archiveFileName">The path to the archive to open, specified as a relative or absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <exception cref="T:System.ArgumentException">`archiveFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`archiveFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `archiveFileName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`archiveFileName` is invalid or does not exist (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`archiveFileName` could not be opened. -or- An unspecified I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`archiveFileName` specifies a directory. -or- The caller does not have the required permission to access the file specified in `archiveFileName`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `archiveFileName` is not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`archiveFileName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">`archiveFileName` could not be interpreted as a zip archive.</exception>
  /// <returns>The opened zip archive.</returns>
  public static ZipArchive OpenRead(string archiveFileName);

  /// <summary>Asynchronously opens a `ZipArchive` on the specified path for reading. The specified file is opened with `FileMode.Open`.</summary>
  /// <param name="archiveFileName">A string specifying the path on the filesystem to open the archive on. The path is permitted to specify relative or absolute path information. Relative path information is interpreted as relative to the current working directory.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`archiveFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars.</exception>
  /// <exception cref="T:System.ArgumentNullException">archiveFileName is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified archiveFileName exceeds the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified archiveFileName is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An unspecified I/O error occurred while opening the file.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`archiveFileName` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in archiveFileName was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">archiveFileName is in an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The specified file could not be interpreted as a zip file.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task<ZipArchive> OpenReadAsync(string archiveFileName, CancellationToken cancellationToken = default);
}
