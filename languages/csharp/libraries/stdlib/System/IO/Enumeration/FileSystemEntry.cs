using System.IO.Enumeration;

/// <summary>Provides a lower level view of `System.IO.FileSystemInfo` to help process and filter find results.</summary>
public struct FileSystemEntry {

  /// <summary>Gets the attributes for this entry.</summary>
  /// <returns>The attributes for this entry.</returns>
  public FileAttributes Attributes { get; }

  /// <summary>Gets the creation time for the entry or the oldest available time stamp if the operating system does not support creation time stamps.</summary>
  /// <returns>The creation time for the entry.</returns>
  public DateTimeOffset CreationTimeUtc { get; }

  /// <summary>Gets the full path of the directory this entry resides in.</summary>
  /// <returns>The full path of this entry's directory.</returns>
  public ReadOnlySpan<char> Directory { get; }

  /// <summary>Gets the file name for this entry.</summary>
  /// <returns>This entry's file name.</returns>
  public ReadOnlySpan<char> FileName { get; }

  /// <summary>Gets a value that indicates whether this entry is a directory.</summary>
  /// <returns>`true` if the entry is a directory; otherwise, `false`.</returns>
  public bool IsDirectory { get; }

  /// <summary>Gets a value that indicates whether the file has the hidden attribute.</summary>
  /// <returns>`true` if the file has the hidden attribute; otherwise, `false`.</returns>
  public bool IsHidden { get; }

  /// <summary>Gets a datetime offset that represents the last access time in UTC.</summary>
  /// <returns>The last access time in UTC.</returns>
  public DateTimeOffset LastAccessTimeUtc { get; }

  /// <summary>Gets a datetime offset that represents the last write time in UTC.</summary>
  /// <returns>The last write time in UTC.</returns>
  public DateTimeOffset LastWriteTimeUtc { get; }

  /// <summary>Gets the length of the file, in bytes.</summary>
  /// <returns>The file length in bytes.</returns>
  public long Length { get; }

  /// <summary>Gets the root directory for the enumeration as specified in the constructor.</summary>
  /// <returns>The original root directory.</returns>
  public ReadOnlySpan<char> OriginalRootDirectory { get; }

  /// <summary>Gets the full path of the root directory used for the enumeration.</summary>
  /// <returns>The root directory.</returns>
  public ReadOnlySpan<char> RootDirectory { get; }

  /// <summary>Converts the value of this instance to a `System.IO.FileSystemInfo`.</summary>
  /// <returns>The value of this instance as a `System.IO.FileSystemInfo`.</returns>
  public FileSystemInfo ToFileSystemInfo();

  /// <summary>Returns the full path of the find result.</summary>
  /// <returns>A string representing the full path.</returns>
  public string ToFullPath();

  /// <summary>Returns the full path for the find results, based on the initially provided path.</summary>
  /// <returns>A string representing the full path.</returns>
  public string ToSpecifiedFullPath();
}
