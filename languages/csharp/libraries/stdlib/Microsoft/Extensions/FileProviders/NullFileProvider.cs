using Microsoft.Extensions.FileProviders;

/// <summary>An empty file provider with no contents.</summary>
public class NullFileProvider {

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.FileProviders.NullFileProvider` class.</summary>
  public NullFileProvider();

  /// <summary>Enumerates a nonexistent directory.</summary>
  /// <param name="subpath">A path under the root directory. This parameter is ignored.</param>
  /// <returns>A `Microsoft.Extensions.FileProviders.IDirectoryContents` that does not exist and does not contain any contents.</returns>
  public IDirectoryContents GetDirectoryContents(string subpath);

  /// <summary>Locates a nonexistent file.</summary>
  /// <param name="subpath">A path under the root directory.</param>
  /// <returns>A `Microsoft.Extensions.FileProviders.IFileInfo` representing a nonexistent file at the given path.</returns>
  public IFileInfo GetFileInfo(string subpath);

  /// <summary>Returns a `Microsoft.Extensions.Primitives.IChangeToken` that monitors nothing.</summary>
  /// <param name="filter">Filter string used to determine what files or folders to monitor. This parameter is ignored.</param>
  /// <returns>A `Microsoft.Extensions.Primitives.IChangeToken` that does not register callbacks.</returns>
  public IChangeToken Watch(string filter);
}
