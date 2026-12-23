using System.IO.Enumeration;

/// <summary>Enumerates the file system elements of the provided type that are being searched and filtered by a `System.IO.Enumeration.FileSystemEnumerable`.</summary>
public class FileSystemEnumerator<TResult> : CriticalFinalizerObject {

  /// <summary>Gets the currently visited element.</summary>
  /// <returns>The currently visited element.</returns>
  public TResult Current { get; }

  /// <summary>Encapsulates a find operation.</summary>
  /// <param name="directory">The directory to search in.</param>
  /// <param name="options">Enumeration options to use.</param>
  public FileSystemEnumerator(string directory, EnumerationOptions options = default);

  /// <summary>Releases the resources used by the current instance of the `System.IO.Enumeration.FileSystemEnumerator` class.</summary>
  public void Dispose();

  /// <summary>Advances the enumerator to the next item of the `System.IO.Enumeration.FileSystemEnumerator`.</summary>
  /// <returns>`true` if the enumerator successfully advanced to the next item; `false` if the end of the enumerator has been passed.</returns>
  public bool MoveNext();

  /// <summary>Always throws `System.NotSupportedException`.</summary>
  public void Reset();
}
