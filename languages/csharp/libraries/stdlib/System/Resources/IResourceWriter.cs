using System.Resources;

/// <summary>Provides the base functionality for writing resources to an output file or stream.</summary>
public interface IResourceWriter {

  /// <summary>Adds an 8-bit unsigned integer array as a named resource to the list of resources to be written.</summary>
  /// <param name="name">Name of a resource.</param>
  /// <param name="value">Value of a resource as an 8-bit unsigned integer array.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  public void AddResource(string name, byte[] value);

  /// <summary>Adds a named resource of type `System.Object` to the list of resources to be written.</summary>
  /// <param name="name">The name of the resource.</param>
  /// <param name="value">The value of the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  public void AddResource(string name, object value);

  /// <summary>Adds a named resource of type `System.String` to the list of resources to be written.</summary>
  /// <param name="name">The name of the resource.</param>
  /// <param name="value">The value of the resource.</param>
  /// <exception cref="T:System.ArgumentException">The `name` parameter is `null`.</exception>
  public void AddResource(string name, string value);

  /// <summary>Closes the underlying resource file or stream, ensuring all the data has been written to the file.</summary>
  public void Close();

  /// <summary>Writes all the resources added by the `System.Resources.IResourceWriter.AddResource(System.String,System.String)` method to the output file or stream.</summary>
  public void Generate();
}
