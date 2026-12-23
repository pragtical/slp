using System.Formats.Tar;

/// <summary>Writes a tar archive into a stream.</summary>
public class TarWriter {

  /// <summary>Gets the format of the entries when writing them to the archive using the `System.Formats.Tar.TarWriter.WriteEntry(System.String,System.String)` method.</summary>
  public TarEntryFormat Format { get; }

  /// <summary>Initializes a `System.Formats.Tar.TarWriter` instance that can write tar entries to the specified stream and closes the `archiveStream` upon disposal of this instance.</summary>
  /// <param name="archiveStream">The stream to write to.</param>
  /// <exception cref="T:System.ArgumentNullException">`archiveStream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`archiveStream` does not support writing.</exception>
  public TarWriter(Stream archiveStream);

  /// <summary>Initializes a `System.Formats.Tar.TarWriter` instance that can write tar entries to the specified stream and optionally leaves the stream open upon disposal of this instance. When using this constructor, the format of the resulting archive is `System.Formats.Tar.TarEntryFormat.Pax`.</summary>
  /// <param name="archiveStream">The stream to write to.</param>
  /// <param name="leaveOpen">`false` to dispose the `archiveStream` when this instance is disposed; `true` to leave the stream open.</param>
  /// <exception cref="T:System.ArgumentNullException">`archiveStream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`archiveStream` does not support writing.</exception>
  public TarWriter(Stream archiveStream, bool leaveOpen = false);

  /// <summary>Initializes a `System.Formats.Tar.TarWriter` instance that can write tar entries to the specified stream, optionally leaving the stream open upon disposal of this instance, and optionally specifying the format when writing entries using the `System.Formats.Tar.TarWriter.WriteEntry(System.String,System.String)` method.</summary>
  /// <param name="archiveStream">The stream to write to.</param>
  /// <param name="format">The format to use when calling `System.Formats.Tar.TarWriter.WriteEntry(System.String,System.String)`. The default value is `System.Formats.Tar.TarEntryFormat.Pax`.</param>
  /// <param name="leaveOpen">`false` to dispose the `archiveStream` when this instance is disposed; `true` to leave the stream open.</param>
  /// <exception cref="T:System.ArgumentNullException">`archiveStream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`archiveStream` does not support writing.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`format` is either `System.Formats.Tar.TarEntryFormat.Unknown` or not one of the other enum values.</exception>
  public TarWriter(Stream archiveStream, TarEntryFormat format = 3, bool leaveOpen = false);

  /// <summary>Call `new TarWriter(archiveStream, options, leaveOpen)`.</summary>
  public TarWriter(Stream archiveStream, TarWriterOptions options, bool leaveOpen = false);

  /// <summary>Disposes the current `System.Formats.Tar.TarWriter` instance, and closes the archive stream if the `leaveOpen` argument was set to `false` in the constructor.</summary>
  public void Dispose();

  /// <summary>Asynchronously disposes the current `System.Formats.Tar.TarWriter` instance, and closes the archive stream if the `leaveOpen` argument was set to `false` in the constructor.</summary>
  /// <returns>A value task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Writes the specified entry into the archive stream.</summary>
  /// <param name="entry">The tar entry to write.</param>
  /// <exception cref="T:System.ArgumentException">The entry type is `System.Formats.Tar.TarEntryType.HardLink` or `System.Formats.Tar.TarEntryType.SymbolicLink` and the `System.Formats.Tar.TarEntry.LinkName` is `null` or empty.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The archive stream is disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`entry` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O problem occurred.</exception>
  public void WriteEntry(TarEntry entry);

  /// <summary>Writes the specified file into the archive stream as a tar entry.</summary>
  /// <param name="fileName">The path to the file to write to the archive.</param>
  /// <param name="entryName">The name of the file as it should be represented in the archive. It should include the optional relative path and the filename.</param>
  /// <exception cref="T:System.ObjectDisposedException">The archive stream is disposed.</exception>
  /// <exception cref="T:System.ArgumentException">`fileName` or `entryName` is `null` or empty.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O problem occurred.</exception>
  public void WriteEntry(string fileName, string entryName);

  /// <summary>Asynchronously writes the specified entry into the archive stream.</summary>
  /// <param name="entry">The tar entry to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentException">The entry type is `System.Formats.Tar.TarEntryType.HardLink` or `System.Formats.Tar.TarEntryType.SymbolicLink` and the `System.Formats.Tar.TarEntry.LinkName` is `null` or empty.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The archive stream is disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`entry` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O problem occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteEntryAsync(TarEntry entry, CancellationToken cancellationToken = default);

  /// <summary>Asynchronously writes the specified file into the archive stream as a tar entry.</summary>
  /// <param name="fileName">The path to the file to write to the archive.</param>
  /// <param name="entryName">The name of the file as it should be represented in the archive. It should include the optional relative path and the filename.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The archive stream is disposed.</exception>
  /// <exception cref="T:System.ArgumentException">`fileName` or `entryName` is `null` or empty.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O problem occurred.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteEntryAsync(string fileName, string entryName, CancellationToken cancellationToken = default);
}
