using System.IO.Compression;

/// <summary>Represents a package of compressed files in the zip archive format.</summary>
public class ZipArchive {

  /// <summary>Gets or sets the optional archive comment.</summary>
  public string Comment { get; set; }

  /// <summary>Gets the collection of entries that are currently in the zip archive.</summary>
  /// <exception cref="T:System.NotSupportedException">The zip archive does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive has been disposed.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The zip archive is corrupt, and its entries cannot be retrieved.</exception>
  /// <returns>The collection of entries that are currently in the zip archive.</returns>
  public ReadOnlyCollection<ZipArchiveEntry> Entries { get; }

  /// <summary>Gets a value that describes the type of action the zip archive can perform on entries.</summary>
  /// <returns>One of the enumeration values that describes the type of action (read, create, or update) the zip archive can perform on entries.</returns>
  public ZipArchiveMode Mode { get; }

  /// <summary>Initializes a new instance of the `System.IO.Compression.ZipArchive` class from the specified stream.</summary>
  /// <param name="stream">The stream that contains the archive to be read.</param>
  /// <exception cref="T:System.ArgumentException">The stream is already closed or does not support reading.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The contents of the stream are not in the zip archive format.</exception>
  public ZipArchive(Stream stream);

  /// <summary>Initializes a new instance of the `System.IO.Compression.ZipArchive` class from the specified stream and with the specified mode.</summary>
  /// <param name="stream">The input or output stream.</param>
  /// <param name="mode">One of the enumeration values that indicates whether the zip archive is used to read, create, or update entries.</param>
  /// <exception cref="T:System.ArgumentException">The stream is already closed, or the capabilities of the stream do not match the mode.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` is an invalid value.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The contents of the stream could not be interpreted as a zip archive. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is missing from the archive or is corrupt and cannot be read. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is too large to fit into memory.</exception>
  public ZipArchive(Stream stream, ZipArchiveMode mode);

  /// <summary>Initializes a new instance of the `System.IO.Compression.ZipArchive` class on the specified stream for the specified mode, and optionally leaves the stream open.</summary>
  /// <param name="stream">The input or output stream.</param>
  /// <param name="mode">One of the enumeration values that indicates whether the zip archive is used to read, create, or update entries.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after the `System.IO.Compression.ZipArchive` object is disposed; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">The stream is already closed, or the capabilities of the stream do not match the mode.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` is an invalid value.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The contents of the stream could not be interpreted as a zip archive. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is missing from the archive or is corrupt and cannot be read. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is too large to fit into memory.</exception>
  public ZipArchive(Stream stream, ZipArchiveMode mode, bool leaveOpen);

  /// <summary>Initializes a new instance of the `System.IO.Compression.ZipArchive` class on the specified stream for the specified mode, uses the specified encoding for entry names, and optionally leaves the stream open.</summary>
  /// <param name="stream">The input or output stream.</param>
  /// <param name="mode">One of the enumeration values that indicates whether the zip archive is used to read, create, or update entries.</param>
  /// <param name="leaveOpen">`true` to leave the stream open after the `System.IO.Compression.ZipArchive` object is disposed; otherwise, `false`.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this archive. Specify a value for this parameter only when an encoding is required for interoperability with zip archive tools and libraries that do not support UTF-8 encoding for entry names or comments.</param>
  /// <exception cref="T:System.ArgumentException">The stream is already closed, or the capabilities of the stream do not match the mode. -or- An encoding other than UTF-8 is specified for the `entryNameEncoding`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` is an invalid value.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The contents of the stream could not be interpreted as a zip archive. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is missing from the archive or is corrupt and cannot be read. -or- `mode` is `System.IO.Compression.ZipArchiveMode.Update` and an entry is too large to fit into memory.</exception>
  public ZipArchive(Stream stream, ZipArchiveMode mode, bool leaveOpen, Encoding entryNameEncoding);

  /// <summary>Asynchronously initializes and returns a new instance of `System.IO.Compression.ZipArchive` on the given stream in the specified mode, specifying whether to leave the stream open, with an optional encoding and an optional cancellation token.</summary>
  /// <param name="stream">The input or output stream.</param>
  /// <param name="mode">One of the enumeration values that specifies whether the stream supports reading, writing, and seeking.</param>
  /// <param name="leaveOpen">`true` to leave the stream open upon disposing the ZipArchive, otherwise `false`.</param>
  /// <param name="entryNameEncoding">The encoding to use when reading or writing entry names and comments in this ZipArchive.</param>
  /// <param name="cancellationToken">The optional cancellation token to monitor.</param>
  /// <exception cref="T:System.ArgumentException">The stream is already closed. -or- `mode` is incompatible with the capabilities of the stream.</exception>
  /// <exception cref="T:System.ArgumentNullException">The stream is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` specified an invalid value.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The contents of the stream could not be interpreted as a ZIP file. -or- `mode` is Update and an entry is missing from the archive or is corrupt and cannot be read. -or- `mode` is Update and an entry is too large to fit into memory.</exception>
  /// <exception cref="T:System.ArgumentException">A Unicode encoding other than UTF-8 was specified for `entryNameEncoding`.</exception>
  public static Task<ZipArchive> CreateAsync(Stream stream, ZipArchiveMode mode, bool leaveOpen, Encoding entryNameEncoding, CancellationToken cancellationToken = default);

  /// <summary>Creates an empty entry that has the specified path and entry name in the zip archive.</summary>
  /// <param name="entryName">A path, relative to the root of the archive, that specifies the name of the entry to be created.</param>
  /// <exception cref="T:System.ArgumentException">`entryName` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`entryName` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The zip archive does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive has been disposed.</exception>
  /// <returns>An empty entry in the zip archive.</returns>
  public ZipArchiveEntry CreateEntry(string entryName);

  /// <summary>Creates an empty entry that has the specified entry name and compression level in the zip archive.</summary>
  /// <param name="entryName">A path, relative to the root of the archive, that specifies the name of the entry to be created.</param>
  /// <param name="compressionLevel">One of the enumeration values that indicates whether to emphasize speed or compression effectiveness when creating the entry.</param>
  /// <exception cref="T:System.ArgumentException">`entryName` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`entryName` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The zip archive does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive has been disposed.</exception>
  /// <returns>An empty entry in the zip archive.</returns>
  public ZipArchiveEntry CreateEntry(string entryName, CompressionLevel compressionLevel);

  /// <summary>Call `CreateEntry(entryName, compressionLevel, password, encryptionMethod)` to obtain a `ZipArchiveEntry` value.</summary>
  public ZipArchiveEntry CreateEntry(string entryName, CompressionLevel compressionLevel, ReadOnlySpan<char> password, ZipEncryptionMethod encryptionMethod);

  /// <summary>Call `CreateEntry(entryName, password, encryptionMethod)` to obtain a `ZipArchiveEntry` value.</summary>
  public ZipArchiveEntry CreateEntry(string entryName, ReadOnlySpan<char> password, ZipEncryptionMethod encryptionMethod);

  /// <summary>Releases the resources used by the current instance of the `System.IO.Compression.ZipArchive` class.</summary>
  public void Dispose();

  /// <summary>Call `DisposeAsync()` to obtain a `ValueTask` value.</summary>
  public ValueTask DisposeAsync();

  /// <summary>Retrieves a wrapper for the specified entry in the zip archive.</summary>
  /// <param name="entryName">A path, relative to the root of the archive, that identifies the entry to retrieve.</param>
  /// <exception cref="T:System.ArgumentException">`entryName` is `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`entryName` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The zip archive does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive has been disposed.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The zip archive is corrupt, and its entries cannot be retrieved.</exception>
  /// <returns>A wrapper for the specified entry in the archive; `null` if the entry does not exist in the archive.</returns>
  public ZipArchiveEntry GetEntry(string entryName);
}
