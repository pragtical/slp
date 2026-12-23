using System.Resources;

/// <summary>Stores all the resources localized for one particular culture, ignoring all other cultures, including any fallback rules.</summary>
public class ResourceSet {

  /// <summary>Creates a new instance of the `System.Resources.ResourceSet` class using the system default `System.Resources.ResourceReader` that reads resources from the given stream.</summary>
  /// <param name="stream">The `System.IO.Stream` of resources to be read. The stream should refer to an existing resources file.</param>
  /// <exception cref="T:System.ArgumentException">The `stream` is not readable.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `stream` parameter is `null`.</exception>
  public ResourceSet(Stream stream);

  /// <summary>Creates a new instance of the `System.Resources.ResourceSet` class using the specified resource reader.</summary>
  /// <param name="reader">The reader that will be used.</param>
  /// <exception cref="T:System.ArgumentNullException">The `reader` parameter is `null`.</exception>
  public ResourceSet(IResourceReader reader);

  /// <summary>Creates a new instance of the `System.Resources.ResourceSet` class using the system default `System.Resources.ResourceReader` that opens and reads resources from the given file.</summary>
  /// <param name="fileName">Resource file to read.</param>
  /// <exception cref="T:System.ArgumentNullException">The `fileName` parameter is `null`.</exception>
  public ResourceSet(string fileName);

  /// <summary>Closes and releases any resources used by this `System.Resources.ResourceSet`.</summary>
  public void Close();

  /// <summary>Disposes of the resources (other than memory) used by the current instance of `System.Resources.ResourceSet`.</summary>
  public void Dispose();

  /// <summary>Returns the preferred resource reader class for this kind of `System.Resources.ResourceSet`.</summary>
  /// <returns>The `System.Type` for the preferred resource reader for this kind of `System.Resources.ResourceSet`.</returns>
  public Type GetDefaultReader();

  /// <summary>Returns the preferred resource writer class for this kind of `System.Resources.ResourceSet`.</summary>
  /// <returns>The `System.Type` for the preferred resource writer for this kind of `System.Resources.ResourceSet`.</returns>
  public Type GetDefaultWriter();

  /// <summary>Returns an `System.Collections.IDictionaryEnumerator` that can iterate through the `System.Resources.ResourceSet`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The resource set has been closed or disposed.</exception>
  /// <returns>An `System.Collections.IDictionaryEnumerator` for this `System.Resources.ResourceSet`.</returns>
  public IDictionaryEnumerator GetEnumerator();

  /// <summary>Searches for a resource object with the specified name.</summary>
  /// <param name="name">Case-sensitive name of the resource to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has been closed or disposed.</exception>
  /// <returns>The requested resource.</returns>
  public object GetObject(string name);

  /// <summary>Searches for a resource object with the specified name in a case-insensitive manner, if requested.</summary>
  /// <param name="name">Name of the resource to search for.</param>
  /// <param name="ignoreCase">Indicates whether the case of the specified name should be ignored.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has been closed or disposed.</exception>
  /// <returns>The requested resource.</returns>
  public object GetObject(string name, bool ignoreCase);

  /// <summary>Searches for a `System.String` resource with the specified name.</summary>
  /// <param name="name">Name of the resource to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The resource specified by `name` is not a `System.String`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has been closed or disposed.</exception>
  /// <returns>The value of a resource, if the value is a `System.String`.</returns>
  public string GetString(string name);

  /// <summary>Searches for a `System.String` resource with the specified name in a case-insensitive manner, if requested.</summary>
  /// <param name="name">Name of the resource to search for.</param>
  /// <param name="ignoreCase">Indicates whether the case of the case of the specified name should be ignored.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The resource specified by `name` is not a `System.String`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The object has been closed or disposed.</exception>
  /// <returns>The value of a resource, if the value is a `System.String`.</returns>
  public string GetString(string name, bool ignoreCase);
}
