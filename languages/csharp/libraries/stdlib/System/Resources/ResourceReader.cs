using System.Resources;

/// <summary>Enumerates the resources in a binary resources (.resources) file by reading sequential resource name/value pairs.</summary>
public class ResourceReader {

  /// <summary>Initializes a new instance of the `System.Resources.ResourceReader` class for the specified stream.</summary>
  /// <param name="stream">The input stream for reading resources.</param>
  /// <exception cref="T:System.ArgumentException">The `stream` parameter is not readable.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `stream` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred while accessing `stream`.</exception>
  public ResourceReader(Stream stream);

  /// <summary>Initializes a new instance of the `System.Resources.ResourceReader` class for the specified named resource file.</summary>
  /// <param name="fileName">The path and name of the resource file to read. `filename` is not case-sensitive.</param>
  /// <exception cref="T:System.ArgumentNullException">The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred.</exception>
  /// <exception cref="T:System.BadImageFormatException">The resource file has an invalid format. For example, the length of the file may be zero.</exception>
  public ResourceReader(string fileName);

  /// <summary>Releases all operating system resources associated with this `System.Resources.ResourceReader` object.</summary>
  public void Close();

  /// <summary>Releases all resources used by the current instance of the `System.Resources.ResourceReader` class.</summary>
  public void Dispose();

  /// <summary>Returns an enumerator for this `System.Resources.ResourceReader` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The reader has been closed or disposed, and cannot be accessed.</exception>
  /// <returns>An enumerator for this `System.Resources.ResourceReader` object.</returns>
  public IDictionaryEnumerator GetEnumerator();

  /// <summary>Retrieves the type name and data of a named resource from an open resource file or stream.</summary>
  /// <param name="resourceName">The name of a resource.</param>
  /// <param name="resourceType">When this method returns, contains a string that represents the type name of the retrieved resource. This parameter is passed uninitialized.</param>
  /// <param name="resourceData">When this method returns, contains a byte array that is the binary representation of the retrieved type. This parameter is passed uninitialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`resourceName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`resourceName` does not exist.</exception>
  /// <exception cref="T:System.BadImageFormatException">`resourceName` has an invalid type.</exception>
  /// <exception cref="T:System.FormatException">The retrieved resource data is corrupt.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Resources.ResourceReader` object is not initialized, probably because it is closed.</exception>
  public void GetResourceData(string resourceName, out string resourceType, out byte[] resourceData);
}
