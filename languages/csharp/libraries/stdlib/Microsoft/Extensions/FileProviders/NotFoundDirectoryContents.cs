using Microsoft.Extensions.FileProviders;

/// <summary>Represents a nonexistent directory.</summary>
public class NotFoundDirectoryContents {

  /// <summary>Gets a value that's always `false`.</summary>
  public bool Exists { get; }

  /// <summary>Gets a shared instance of `Microsoft.Extensions.FileProviders.NotFoundDirectoryContents`.</summary>
  public static NotFoundDirectoryContents Singleton { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.FileProviders.NotFoundDirectoryContents` class.</summary>
  public NotFoundDirectoryContents();

  /// <summary>Returns an enumerator that iterates through the collection.</summary>
  /// <returns>An enumerator to an empty collection.</returns>
  public IEnumerator<IFileInfo> GetEnumerator();
}
