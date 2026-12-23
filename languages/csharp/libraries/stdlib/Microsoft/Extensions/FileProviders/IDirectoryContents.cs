using Microsoft.Extensions.FileProviders;

/// <summary>Represents a directory's content in the file provider.</summary>
public interface IDirectoryContents {

  /// <summary>True if a directory was located at the given path.</summary>
  public bool Exists { get; }
}
