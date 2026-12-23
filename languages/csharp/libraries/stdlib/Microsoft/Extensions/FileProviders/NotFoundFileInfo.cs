using Microsoft.Extensions.FileProviders;

/// <summary>Represents a nonexistent file.</summary>
public class NotFoundFileInfo {

  /// <summary>Gets a value that's always `false`.</summary>
  public bool Exists { get; }

  /// <summary>Gets a value that's always `false`.</summary>
  public bool IsDirectory { get; }

  /// <summary>Gets `System.DateTimeOffset.MinValue`.</summary>
  public DateTimeOffset LastModified { get; }

  /// <summary>Gets a value that's always -1.</summary>
  public long Length { get; }

  /// <summary>Access the `string` property `NotFoundFileInfo.Name`.</summary>
  public string Name { get; }

  /// <summary>Gets a value that's always `null`.</summary>
  public string PhysicalPath { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.FileProviders.NotFoundFileInfo` class.</summary>
  /// <param name="name">The name of the file that could not be found.</param>
  public NotFoundFileInfo(string name);

  /// <summary>Always throws. A stream cannot be created for a nonexistent file.</summary>
  /// <exception cref="T:System.IO.FileNotFoundException">In all cases.</exception>
  /// <returns>Does not return.</returns>
  public Stream CreateReadStream();
}
