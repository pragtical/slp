using System.Formats.Tar;

/// <summary>Defines the core behavior of a tar entry from an archive.</summary>
public class TarEntry {

  /// <summary>The checksum of all the fields in this entry. The value is non-zero either when the entry is read from an existing archive, or after the entry is written to a new archive.</summary>
  public int Checksum { get; }

  /// <summary>Gets or sets the data section of this entry. If the `System.Formats.Tar.TarEntry.EntryType` does not support containing data, then returns `null`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Setting a data section is not supported because the `System.Formats.Tar.TarEntry.EntryType` is not `System.Formats.Tar.TarEntryType.RegularFile` (or `System.Formats.Tar.TarEntryType.V7RegularFile` for an archive of `System.Formats.Tar.TarEntryFormat.V7` format).</exception>
  /// <exception cref="T:System.ArgumentException">The stream does not support reading.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O problem occurred.</exception>
  /// <returns>Gets a stream that represents the data section of this entry. Sets a new stream that represents the data section, if it makes sense for the `System.Formats.Tar.TarEntry.EntryType` to contain data. If a stream already exists, the old stream is disposed before substituting it with the new stream. Setting a `null` stream is allowed.</returns>
  public Stream DataStream { get; set; }

  /// <summary>Gets the type of filesystem object represented by this entry.</summary>
  public TarEntryType EntryType { get; }

  /// <summary>The format of the entry.</summary>
  public TarEntryFormat Format { get; }

  /// <summary>Gets or sets the ID of the group that owns the file represented by this entry.</summary>
  public int Gid { get; set; }

  /// <summary>When the `System.Formats.Tar.TarEntry.EntryType` indicates an entry that can contain data, gets the length in bytes of such data.</summary>
  public long Length { get; }

  /// <summary>When the `System.Formats.Tar.TarEntry.EntryType` indicates a `System.Formats.Tar.TarEntryType.SymbolicLink` or a `System.Formats.Tar.TarEntryType.HardLink`, gets or sets the link target path of the link.</summary>
  /// <exception cref="T:System.InvalidOperationException">The entry type is not `System.Formats.Tar.TarEntryType.HardLink` or `System.Formats.Tar.TarEntryType.SymbolicLink`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The specified value is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The specified value is empty.</exception>
  public string LinkName { get; set; }

  /// <summary>Gets or sets the Unix file permissions of the file represented by this entry.</summary>
  public UnixFileMode Mode { get; set; }

  /// <summary>Gets or sets the last time the contents of the file represented by this entry were modified.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified value is larger than `System.DateTimeOffset.UnixEpoch`.</exception>
  public DateTimeOffset ModificationTime { get; set; }

  /// <summary>Gets or sets the name of the entry, which includes the relative path and the filename.</summary>
  public string Name { get; set; }

  /// <summary>Gets the starting position of the data stream respective to the archive stream.</summary>
  /// <returns>A number that represents a position in a stream.</returns>
  public long DataOffset { get; }

  /// <summary>Gets or sets the ID of the user that owns the file represented by this entry.</summary>
  public int Uid { get; set; }

  /// <summary>Extracts the current file or directory to the filesystem. Symbolic links and hard links are not extracted.</summary>
  /// <param name="destinationFileName">The path to the destination file.</param>
  /// <param name="overwrite">`true` if this method should overwrite any existing filesystem object located in the `destinationFileName` path; `false` to prevent overwriting.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` is empty.</exception>
  /// <exception cref="T:System.IO.IOException">The parent directory of `destinationFileName` does not exist. -or- `overwrite` is `false` and a file already exists in `destinationFileName`. -or- A directory exists with the same name as `destinationFileName`. -or- An I/O problem occurred.</exception>
  /// <exception cref="T:System.InvalidOperationException">Attempted to extract a symbolic link, a hard link, or an unsupported entry type.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Operation not permitted due to insufficient permissions.</exception>
  public void ExtractToFile(string destinationFileName, bool overwrite);

  /// <summary>Asynchronously extracts the current entry to the filesystem.</summary>
  /// <param name="destinationFileName">The path to the destination file.</param>
  /// <param name="overwrite">`true` if this method should overwrite any existing filesystem object located in the `destinationFileName` path; `false` to prevent overwriting.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`destinationFileName` is empty.</exception>
  /// <exception cref="T:System.IO.IOException">The parent directory of `destinationFileName` does not exist. -or- `overwrite` is `false` and a file already exists in `destinationFileName`. -or- A directory exists with the same name as `destinationFileName`. -or- An I/O problem occurred.</exception>
  /// <exception cref="T:System.InvalidOperationException">The entry type is unsupported.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Permissions are insufficient.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous extraction operation.</returns>
  public Task ExtractToFileAsync(string destinationFileName, bool overwrite, CancellationToken cancellationToken = default);

  /// <summary>Returns a string that represents the current entry.</summary>
  /// <returns>The `System.Formats.Tar.TarEntry.Name` of the current entry.</returns>
  public string ToString();
}
