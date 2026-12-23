using System.Formats.Tar;

/// <summary>Reads a tar archive from a stream.</summary>
public class TarReader {

  /// <summary>Initializes a `System.Formats.Tar.TarReader` instance that can read tar entries from the specified stream, and can optionally leave the stream open upon disposal of this instance.</summary>
  /// <param name="archiveStream">The stream to read from.</param>
  /// <param name="leaveOpen">`false` to dispose the `archiveStream` when this instance is disposed; `true` to leave the stream open.</param>
  /// <exception cref="T:System.ArgumentException">`archiveStream` does not support reading.</exception>
  /// <exception cref="T:System.ArgumentNullException">`archiveStream` is `null`.</exception>
  public TarReader(Stream archiveStream, bool leaveOpen = false);

  /// <summary>Disposes the current `System.Formats.Tar.TarReader` instance, and disposes the streams of all the entries that were read from the archive if the `leaveOpen` argument was set to `false` in the constructor.</summary>
  public void Dispose();

  /// <summary>Asynchronously disposes the current `System.Formats.Tar.TarReader` instance, and closes the streams of all the entries that were read from the archive if the `leaveOpen` argument was set to `false` in the constructor.</summary>
  /// <returns>A value task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Retrieves the next entry from the archive stream.</summary>
  /// <param name="copyData">`true` to copy the data of the entry into a new `System.IO.MemoryStream`. This is helpful when the underlying archive stream is unseekable, and the data needs to be accessed later. `false` if the data should not be copied into a new stream. If the underlying stream is unseekable, the user has the responsibility of reading and processing the `System.Formats.Tar.TarEntry.DataStream` immediately after calling this method. The default value is `false`.</param>
  /// <exception cref="T:System.IO.InvalidDataException">The entry's data is malformed. -or- The archive contains entries in different formats. -or- More than one global extended attributes entry was found in the current `System.Formats.Tar.TarEntryFormat.Pax` archive. -or- Two or more extended attributes entries were found consecutively in the current `System.Formats.Tar.TarEntryFormat.Pax` archive.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O problem occurred.</exception>
  /// <returns>A `System.Formats.Tar.TarEntry` instance if a valid entry was found, or `null` if the end of the archive has been reached.</returns>
  public TarEntry GetNextEntry(bool copyData = false);

  /// <summary>Asynchronously retrieves the next entry from the archive stream.</summary>
  /// <param name="copyData">`true` to copy the data of the entry into a new `System.IO.MemoryStream`. This is helpful when the underlying archive stream does not support seeking, and the data needs to be accessed later. `false` if the data should not be copied into a new stream. If the underlying stream does not support seeking, the user has the responsibility of reading and processing the `System.Formats.Tar.TarEntry.DataStream` immediately after calling this method. The default value is `false`.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.IO.InvalidDataException">The archive is malformed. -or- The archive contains entries in different formats. -or- More than one Global Extended Attributes Entry was found in the current `System.Formats.Tar.TarEntryFormat.Pax` archive. -or- Two or more Extended Attributes entries were found consecutively in the current `System.Formats.Tar.TarEntryFormat.Pax` archive.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O problem occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A value task containing a `System.Formats.Tar.TarEntry` instance if a valid entry was found, or `null` if the end of the archive has been reached.</returns>
  public ValueTask<TarEntry> GetNextEntryAsync(bool copyData = false, CancellationToken cancellationToken = default);
}
