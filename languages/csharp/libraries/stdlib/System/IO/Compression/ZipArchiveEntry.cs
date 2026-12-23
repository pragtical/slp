using System.IO.Compression;

/// <summary>Represents a compressed file within a zip archive.</summary>
public class ZipArchiveEntry {

  /// <summary>Gets the zip archive that the entry belongs to.</summary>
  /// <returns>The zip archive that the entry belongs to, or `null` if the entry has been deleted.</returns>
  public ZipArchive Archive { get; }

  /// <summary>Gets or sets the optional entry comment.</summary>
  public string Comment { get; set; }

  /// <summary>Gets the compressed size, expressed in bytes, of the entry in the zip archive.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the property is not available because the entry has been modified.</exception>
  /// <returns>The compressed size of the entry in the zip archive.</returns>
  public long CompressedLength { get; }

  /// <summary>Access the `ZipCompressionMethod` property `ZipArchiveEntry.CompressionMethod`.</summary>
  public ZipCompressionMethod CompressionMethod { get; }

  /// <summary>The 32-bit Cyclic Redundant Check.</summary>
  /// <returns>An unsigned integer (4 bytes) representing the CRC-32 field.</returns>
  public uint Crc32 { get; }

  /// <summary>OS and application specific file attributes.</summary>
  /// <returns>The external attributes written by the application when this entry was written. It is both host OS and application dependent.</returns>
  public int ExternalAttributes { get; set; }

  /// <summary>Gets the relative path of the entry in the zip archive.</summary>
  /// <returns>The relative path of the entry in the zip archive.</returns>
  public string FullName { get; }

  /// <summary>Gets a value that indicates whether the entry is encrypted.</summary>
  public bool IsEncrypted { get; }

  /// <summary>Access the `ZipEncryptionMethod` property `ZipArchiveEntry.EncryptionMethod`.</summary>
  public ZipEncryptionMethod EncryptionMethod { get; }

  /// <summary>Gets or sets the last time the entry in the zip archive was changed.</summary>
  /// <exception cref="T:System.NotSupportedException">The attempt to set this property failed, because the zip archive for the entry is in `System.IO.Compression.ZipArchiveMode.Read` mode.</exception>
  /// <exception cref="T:System.IO.IOException">The archive mode is set to `System.IO.Compression.ZipArchiveMode.Create`. -or- The archive mode is set to `System.IO.Compression.ZipArchiveMode.Update` and the entry has been opened.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">An attempt was made to set this property to a value that is either earlier than 1980 January 1 0:00:00 (midnight) or later than 2107 December 31 23:59:58 (two seconds before midnight).</exception>
  /// <returns>The last time the entry in the zip archive was changed.</returns>
  public DateTimeOffset LastWriteTime { get; set; }

  /// <summary>Gets the uncompressed size, expressed in bytes, of the entry in the zip archive.</summary>
  /// <exception cref="T:System.InvalidOperationException">The value of the property is not available because the entry has been modified.</exception>
  /// <returns>The uncompressed size of the entry in the zip archive.</returns>
  public long Length { get; }

  /// <summary>Gets the file name of the entry in the zip archive.</summary>
  /// <returns>The file name of the entry in the zip archive.</returns>
  public string Name { get; }

  /// <summary>Access the `ushort` property `ZipArchiveEntry.VersionMadeBy`.</summary>
  public ushort VersionMadeBy { get; }

  /// <summary>Deletes the entry from the zip archive.</summary>
  /// <exception cref="T:System.IO.IOException">The entry is already open for reading or writing.</exception>
  /// <exception cref="T:System.NotSupportedException">The zip archive for this entry was opened in a mode other than `System.IO.Compression.ZipArchiveMode.Update`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive for this entry has been disposed.</exception>
  public void Delete();

  /// <summary>Opens the entry from the zip archive.</summary>
  /// <exception cref="T:System.IO.IOException">The entry is already currently open for writing. -or- The entry has been deleted from the archive. -or- The archive for this entry was opened with the `System.IO.Compression.ZipArchiveMode.Create` mode, and this entry has already been written to.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The entry is either missing from the archive or is corrupt and cannot be read. -or- The entry has been compressed by using a compression method that is not supported.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The zip archive for this entry has been disposed.</exception>
  /// <returns>The stream that represents the contents of the entry.</returns>
  public Stream Open();

  /// <summary>Call `Open(access)` to obtain a `Stream` value.</summary>
  public Stream Open(FileAccess access);

  /// <summary>Call `Open(access, password)` to obtain a `Stream` value.</summary>
  public Stream Open(FileAccess access, ReadOnlySpan<char> password);

  /// <summary>Call `Open(password)` to obtain a `Stream` value.</summary>
  public Stream Open(ReadOnlySpan<char> password);

  /// <summary>Call `OpenAsync(access, password, cancellationToken)` to obtain a `Task&lt;Stream&gt;` value.</summary>
  public Task<Stream> OpenAsync(FileAccess access, ReadOnlySpan<char> password, CancellationToken cancellationToken = default);

  /// <summary>Call `OpenAsync(access, cancellationToken)` to obtain a `Task&lt;Stream&gt;` value.</summary>
  public Task<Stream> OpenAsync(FileAccess access, CancellationToken cancellationToken = default);

  /// <summary>Call `OpenAsync(password, cancellationToken)` to obtain a `Task&lt;Stream&gt;` value.</summary>
  public Task<Stream> OpenAsync(ReadOnlySpan<char> password, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously opens the entry.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.IO.IOException">The entry is already currently open for writing. -or- The entry has been deleted from the archive. -or- The archive that this entry belongs to was opened in `ZipArchiveMode.Create` mode, and this entry has already been written to once.</exception>
  /// <exception cref="T:System.IO.InvalidDataException">The entry is missing from the archive or is corrupt and cannot be read. -or- The entry has been compressed using a compression method that isn't supported.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The ZipArchive that this entry belongs to has been disposed.</exception>
  /// <returns>A Stream that represents the contents of the entry.</returns>
  public Task<Stream> OpenAsync(CancellationToken cancellationToken = default);

  /// <summary>Retrieves the relative path of the entry in the zip archive.</summary>
  /// <returns>The relative path of the entry, which is the value stored in the `System.IO.Compression.ZipArchiveEntry.FullName` property.</returns>
  public string ToString();
}
