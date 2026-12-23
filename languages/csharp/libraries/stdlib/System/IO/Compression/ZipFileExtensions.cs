using System.IO.Compression;

/// <summary>Provides extension methods for the `System.IO.Compression.ZipArchive` and `System.IO.Compression.ZipArchiveEntry` classes.</summary>
public class ZipFileExtensions {

  /// <summary>Archives a file by compressing it and adding it to the zip archive.</summary>
  /// <param name="destination">The zip archive to add the file to.</param>
  /// <param name="sourceFileName">The path to the file to be archived. You can specify either a relative or an absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="entryName">The name of the entry to create in the zip archive.</param>
  /// <exception cref="T:System.ArgumentException">`sourceFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- `entryName` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `entryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceFileName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceFileName` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The file specified by `sourceFileName` cannot be opened, or is too large to be updated (current limit is `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`sourceFileName` specifies a directory. -or- The caller does not have the required permission to access the file specified by `sourceFileName`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified by `sourceFileName` is not found.</exception>
  /// <exception cref="T:System.NotSupportedException">The `sourceFileName` parameter is in an invalid format. -or- The zip archive does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive has been disposed.</exception>
  /// <returns>A wrapper for the new entry in the zip archive.</returns>
  public static ZipArchiveEntry CreateEntryFromFile(ZipArchive destination, string sourceFileName, string entryName);

  /// <summary>Archives a file by compressing it using the specified compression level and adding it to the zip archive.</summary>
  /// <param name="destination">The zip archive to add the file to.</param>
  /// <param name="sourceFileName">The path to the file to be archived. You can specify either a relative or an absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="entryName">The name of the entry to create in the zip archive.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression effectiveness when creating the entry.</param>
  /// <exception cref="T:System.ArgumentException">`sourceFileName` is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- `entryName` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `entryName` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceFileName` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceFileName`, the specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.IOException">The file specified by `sourceFileName` cannot be opened, or is too large to be updated (current limit is `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`sourceFileName` specifies a directory. -or- The caller does not have the required permission to access the file specified by `sourceFileName`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified by `sourceFileName` is not found.</exception>
  /// <exception cref="T:System.NotSupportedException">The `sourceFileName` parameter is in an invalid format. -or- The zip archive does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive has been disposed.</exception>
  /// <returns>A wrapper for the new entry in the zip archive.</returns>
  public static ZipArchiveEntry CreateEntryFromFile(ZipArchive destination, string sourceFileName, string entryName, CompressionLevel compressionLevel);

  /// <summary>Call `ZipFileExtensions.CreateEntryFromFile(destination, sourceFileName, entryName, compressionLevel, password, encryption)` to obtain a `ZipArchiveEntry` value.</summary>
  public static ZipArchiveEntry CreateEntryFromFile(ZipArchive destination, string sourceFileName, string entryName, CompressionLevel compressionLevel, ReadOnlySpan<char> password, ZipEncryptionMethod encryption);

  /// <summary>Call `ZipFileExtensions.CreateEntryFromFile(destination, sourceFileName, entryName, password, encryption)` to obtain a `ZipArchiveEntry` value.</summary>
  public static ZipArchiveEntry CreateEntryFromFile(ZipArchive destination, string sourceFileName, string entryName, ReadOnlySpan<char> password, ZipEncryptionMethod encryption);

  /// <summary>Call `ZipFileExtensions.CreateEntryFromFileAsync(destination, sourceFileName, entryName, compressionLevel, password, encryption, cancellationToken)` to obtain a `Task&lt;ZipArchiveEntry&gt;` value.</summary>
  public static Task<ZipArchiveEntry> CreateEntryFromFileAsync(ZipArchive destination, string sourceFileName, string entryName, CompressionLevel compressionLevel, ReadOnlyMemory<char> password, ZipEncryptionMethod encryption, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously adds a file from the file system to the archive under the specified entry name.</summary>
  /// <param name="destination">The zip archive to add the file to.</param>
  /// <param name="sourceFileName">The path to the file on the file system to be copied from. The path is permitted to specify relative or absolute path information. Relative path information is interpreted as relative to the current working directory.</param>
  /// <param name="entryName">The name of the entry to be created.</param>
  /// <param name="compressionLevel">The level of the compression (speed/memory vs. compressed size trade-off).</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- `entryName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `entryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceFileName`, the specified path, file name, or both exceed the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified `sourceFileName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file specified by `sourceFileName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`sourceFileName` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `sourceFileName` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceFileName` is in an invalid format or the ZipArchive does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The ZipArchive has already been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  /// <returns>A wrapper for the newly created entry.</returns>
  public static Task<ZipArchiveEntry> CreateEntryFromFileAsync(ZipArchive destination, string sourceFileName, string entryName, CompressionLevel compressionLevel, CancellationToken cancellationToken = default);

  /// <summary>Call `ZipFileExtensions.CreateEntryFromFileAsync(destination, sourceFileName, entryName, password, encryption, cancellationToken)` to obtain a `Task&lt;ZipArchiveEntry&gt;` value.</summary>
  public static Task<ZipArchiveEntry> CreateEntryFromFileAsync(ZipArchive destination, string sourceFileName, string entryName, ReadOnlyMemory<char> password, ZipEncryptionMethod encryption, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously adds a file from the file system to the archive under the specified entry name.</summary>
  /// <param name="destination">The zip archive to add the file to.</param>
  /// <param name="sourceFileName">The path to the file on the file system to be copied from. The path is permitted to specify relative or absolute path information. Relative path information is interpreted as relative to the current working directory.</param>
  /// <param name="entryName">The name of the entry to be created.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`sourceFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- `entryName` is a zero-length string.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `entryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">In `sourceFileName`, the specified path, file name, or both exceed the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified `sourceFileName` is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred while opening the file specified by `sourceFileName`.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`sourceFileName` specified a directory. -or- The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified in `sourceFileName` was not found.</exception>
  /// <exception cref="T:System.NotSupportedException">`sourceFileName` is in an invalid format or the ZipArchive does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The ZipArchive has already been closed.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  /// <returns>A wrapper for the newly created entry.</returns>
  public static Task<ZipArchiveEntry> CreateEntryFromFileAsync(ZipArchive destination, string sourceFileName, string entryName, CancellationToken cancellationToken = default);

  /// <summary>Extracts all the files in the zip archive to a directory on the file system.</summary>
  /// <param name="source">The zip archive to extract files from.</param>
  /// <param name="destinationDirectoryName">The path to the directory to place the extracted files in. You can specify either a relative or an absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is `System.String.Empty`, contains only white space, or contains at least one invalid character.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of an entry in the archive is `System.String.Empty`, contains only white space, or contains at least one invalid character. -or- Extracting an entry from the archive would create a file that is outside the directory specified by `destinationDirectoryName`. (For example, this might happen if the entry name contains parent directory accessors.) -or- Two or more entries in the archive have the same name.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to write to the destination directory.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` contains an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">An archive entry cannot be found or is corrupt. -or- An archive entry was compressed by using a compression method that is not supported.</exception>
  public static void ExtractToDirectory(ZipArchive source, string destinationDirectoryName);

  /// <summary>Extracts all of the files in the archive to a directory on the file system.</summary>
  /// <param name="source">The `System.IO.Compression.ZipArchive` to extract.</param>
  /// <param name="destinationDirectoryName">The path to the destination directory on the file system. The path can be relative or absolute. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="overwriteFiles">`true` to overwrite existing files; `false` otherwise.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by `System.IO.Path.InvalidPathChars`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">The name of a `System.IO.Compression.ZipArchiveEntry` is zero-length, contains only whitespace, or contains one or more invalid characters as defined by `System.IO.Path.InvalidPathChars`. -or- Extracting a `System.IO.Compression.ZipArchiveEntry` would have resulted in a destination file that is outside `destinationDirectoryName` (for example, if the entry name contains parent directory accessors). -or- A `System.IO.Compression.ZipArchiveEntry` has the same name as an already extracted entry from the same archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">A `System.IO.Compression.ZipArchiveEntry` was not found or was corrupt. -or- A `System.IO.Compression.ZipArchiveEntry` has been compressed using a compression method that is not supported.</exception>
  public static void ExtractToDirectory(ZipArchive source, string destinationDirectoryName, bool overwriteFiles);

  /// <summary>Call `ZipFileExtensions.ExtractToDirectory(source, destinationDirectoryName, options)`.</summary>
  public static void ExtractToDirectory(ZipArchive source, string destinationDirectoryName, ZipExtractionOptions options);

  /// <summary>Extracts all of the files in the archive to a directory on the file system. The specified directory may already exist.</summary>
  /// <param name="source">The zip archive to extract files from.</param>
  /// <param name="destinationDirectoryName">The path to the directory on the file system.</param>
  /// <param name="overwriteFiles">`true` to overwrite files; `false` otherwise.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. This method will create all subdirectories and the specified directory if necessary. If there is an error while extracting the archive, the archive will remain partially extracted. Each entry is extracted such that the extracted file has the same relative path to `destinationDirectoryName` as the entry has to the root of the archive. If a file to be archived has an invalid last modified time, the first datetime representable in the Zip timestamp format (midnight on January 1, 1980) will be used.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An archive entry's name is zero-length, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- Extracting an archive entry would have resulted in a destination file that is outside `destinationDirectoryName` (for example, if the entry name contains parent directory accessors). -or- An archive entry has the same name as an already extracted entry from the same archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">An archive entry was not found or was corrupt. -or- An archive entry has been compressed using a compression method that is not supported.</exception>
  public static Task ExtractToDirectoryAsync(ZipArchive source, string destinationDirectoryName, bool overwriteFiles, CancellationToken cancellationToken = default);

  /// <summary>Call `ZipFileExtensions.ExtractToDirectoryAsync(source, destinationDirectoryName, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ExtractToDirectoryAsync(ZipArchive source, string destinationDirectoryName, ZipExtractionOptions options, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously extracts all of the files in the archive to a directory on the file system. The specified directory can already exist.</summary>
  /// <param name="source">The zip archive to extract files from.</param>
  /// <param name="destinationDirectoryName">The path to the directory on the file system.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentException">`destinationDirectoryName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An archive entry's name is zero-length, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- Extracting an archive entry would have resulted in a destination file that is outside `destinationDirectoryName` (for example, if the entry name contains parent directory accessors). -or- An archive entry has the same name as an already extracted entry from the same archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationDirectoryName` is in an invalid format.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">An archive entry was not found or is corrupt. -or- An archive entry has been compressed using a compression method that is not supported.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToDirectoryAsync(ZipArchive source, string destinationDirectoryName, CancellationToken cancellationToken = default);

  /// <summary>Extracts an entry in the zip archive to a file.</summary>
  /// <param name="source">The zip archive entry to extract a file from.</param>
  /// <param name="destinationFileName">The path of the file to create from the contents of the entry. You can specify either a relative or an absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` is a zero-length string, contains only white space, or contains one or more invalid characters as defined by `System.IO.Path.InvalidPathChars`. -or- `destinationFileName` specifies a directory.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`destinationFileName` already exists. -or- An I/O error occurred. -or- The entry is currently open for writing. -or- The entry has been deleted from the archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to create the new file.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The entry is missing from the archive, or is corrupt and cannot be read. -or- The entry has been compressed by using a compression method that is not supported.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive that this entry belongs to has been disposed.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationFileName` is in an invalid format. -or- The zip archive for this entry was opened in `System.IO.Compression.ZipArchiveMode.Create` mode, which does not permit the retrieval of entries.</exception>
  public static void ExtractToFile(ZipArchiveEntry source, string destinationFileName);

  /// <summary>Extracts an entry in the zip archive to a file, and optionally overwrites an existing file that has the same name.</summary>
  /// <param name="source">The zip archive entry to extract a file from.</param>
  /// <param name="destinationFileName">The path of the file to create from the contents of the entry. You can specify either a relative or an absolute path. A relative path is interpreted as relative to the current working directory.</param>
  /// <param name="overwrite">`true` to overwrite an existing file that has the same name as the destination file; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` is a zero-length string, contains only white space, or contains one or more invalid characters as defined by `System.IO.Path.InvalidPathChars`. -or- `destinationFileName` specifies a directory.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">`destinationFileName` already exists and `overwrite` is `false`. -or- An I/O error occurred. -or- The entry is currently open for writing. -or- The entry has been deleted from the archive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission to create the new file.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The entry is missing from the archive or is corrupt and cannot be read. -or- The entry has been compressed by using a compression method that is not supported.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive that this entry belongs to has been disposed.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationFileName` is in an invalid format. -or- The zip archive for this entry was opened in `System.IO.Compression.ZipArchiveMode.Create` mode, which does not permit the retrieval of entries.</exception>
  public static void ExtractToFile(ZipArchiveEntry source, string destinationFileName, bool overwrite);

  /// <summary>Call `ZipFileExtensions.ExtractToFile(source, destinationFileName, options)`.</summary>
  public static void ExtractToFile(ZipArchiveEntry source, string destinationFileName, ZipExtractionOptions options);

  /// <summary>Asynchronously creates a file on the file system with the entry's contents and the specified name.</summary>
  /// <param name="source">The zip archive entry to extract a file from.</param>
  /// <param name="destinationFileName">The name of the file that will hold the contents of the entry.</param>
  /// <param name="overwrite">`true` to overwrite files; `false` otherwise.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- `destinationFileName` specifies a directory.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified in `destinationFileName` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred. -or- The entry is currently open for writing. -or- The entry has been deleted from the archive.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationFileName` is in an invalid format. -or- The ZipArchive that this entry belongs to was opened in a write-only mode.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The entry is missing from the archive or is corrupt and cannot be read. -or- The entry has been compressed using a compression method that is not supported.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The ZipArchive that this entry belongs to has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">An asynchronous operation is cancelled.</exception>
  public static Task ExtractToFileAsync(ZipArchiveEntry source, string destinationFileName, bool overwrite, CancellationToken cancellationToken = default);

  /// <summary>Call `ZipFileExtensions.ExtractToFileAsync(source, destinationFileName, options, cancellationToken)` to obtain a `Task` value.</summary>
  public static Task ExtractToFileAsync(ZipArchiveEntry source, string destinationFileName, ZipExtractionOptions options, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously creates a file on the file system with the entry's contents and the specified name.</summary>
  /// <param name="source">The zip archive entry to extract a file from.</param>
  /// <param name="destinationFileName">The name of the file that will hold the contents of the entry.</param>
  /// <param name="cancellationToken">The cancellation token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` is a zero-length string, contains only whitespace, or contains one or more invalid characters as defined by InvalidPathChars. -or- `destinationFileName` specifies a directory.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length. For example, on Windows-based platforms, paths must be less than 248 characters, and file names must be less than 260 characters.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path specified in `destinationFileName` is invalid (for example, it is on an unmapped drive).</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred. -or- The entry is currently open for writing. -or- The entry has been deleted from the archive.</exception>
  /// <exception cref="T:System.NotSupportedException">`destinationFileName` is in an invalid format. -or- The ZipArchive that this entry belongs to was opened in a write-only mode.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The entry is missing from the archive or is corrupt and cannot be read. -or- The entry has been compressed using a compression method that is not supported.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The ZipArchive that this entry belongs to has been disposed.</exception>
  public static Task ExtractToFileAsync(ZipArchiveEntry source, string destinationFileName, CancellationToken cancellationToken = default);
}
