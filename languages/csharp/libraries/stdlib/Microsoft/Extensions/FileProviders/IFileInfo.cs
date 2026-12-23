using Microsoft.Extensions.FileProviders;

/// <summary>Represents a file in the given file provider.</summary>
public interface IFileInfo {

  /// <summary>Gets a value that indicates if the resource exists in the underlying storage system.</summary>
  public bool Exists { get; }

  /// <summary>Gets a value that indicates whether `TryGetDirectoryContents` has enumerated a subdirectory.</summary>
  public bool IsDirectory { get; }

  /// <summary>Gets the time when the file was last modified.</summary>
  public DateTimeOffset LastModified { get; }

  /// <summary>Gets the length of the file in bytes, or -1 for a directory or nonexistent file.</summary>
  public long Length { get; }

  /// <summary>Gets the name of the file or directory, not including any path.</summary>
  public string Name { get; }

  /// <summary>Gets the path to the file, including the file name. Returns `null` if the file is not directly accessible.</summary>
  public string PhysicalPath { get; }

  /// <summary>Returns file contents as a read-only stream.</summary>
  /// <returns>The file stream.</returns>
  public Stream CreateReadStream();
}
