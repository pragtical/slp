using System.Resources;

/// <summary>Writes resources in the system-default format to an output file or an output stream. This class cannot be inherited.</summary>
public class ResourceWriter {

  /// <summary>Gets or sets a delegate that enables resource assemblies to be written that target versions of .NET Framework prior to .NET Framework 4 by using qualified assembly names.</summary>
  /// <returns>The type that is encapsulated by the delegate.</returns>
  public Func<Type,string> TypeNameConverter { get; set; }

  /// <summary>Initializes a new instance of the `System.Resources.ResourceWriter` class that writes the resources to the provided stream.</summary>
  /// <param name="stream">The output stream.</param>
  /// <exception cref="T:System.ArgumentException">The `stream` parameter is not writable.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `stream` parameter is `null`.</exception>
  public ResourceWriter(Stream stream);

  /// <summary>Initializes a new instance of the `System.Resources.ResourceWriter` class that writes the resources to the specified file.</summary>
  /// <param name="fileName">The output file name.</param>
  /// <exception cref="T:System.ArgumentNullException">The `fileName` parameter is `null`.</exception>
  public ResourceWriter(string fileName);

  /// <summary>Adds a named resource specified as a byte array to the list of resources to be written.</summary>
  /// <param name="name">The name of the resource.</param>
  /// <param name="value">Value of the resource as an 8-bit unsigned integer array.</param>
  /// <exception cref="T:System.ArgumentException">`name` (or a name that varies only by capitalization) has already been added to this `System.Resources.ResourceWriter`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Resources.ResourceWriter` has been closed and its hash table is unavailable.</exception>
  public void AddResource(string name, byte[] value);

  /// <summary>Adds a named resource specified as a stream to the list of resources to be written.</summary>
  /// <param name="name">The name of the resource to add.</param>
  /// <param name="value">The value of the resource to add. The resource must support the `System.IO.Stream.Length` property.</param>
  /// <exception cref="T:System.ArgumentException">`name` (or a name that varies only by capitalization) has already been added to this `System.Resources.ResourceWriter`. -or- The stream does not support the `System.IO.Stream.Length` property.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` or `value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Resources.ResourceWriter` has been closed.</exception>
  public void AddResource(string name, Stream value);

  /// <summary>Adds a named resource specified as a stream to the list of resources to be written, and specifies whether the stream should be closed after the `System.Resources.ResourceWriter.Generate` method is called.</summary>
  /// <param name="name">The name of the resource to add.</param>
  /// <param name="value">The value of the resource to add. The resource must support the `System.IO.Stream.Length` property.</param>
  /// <param name="closeAfterWrite">`true` to close the stream after the `System.Resources.ResourceWriter.Generate` method is called; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`name` (or a name that varies only by capitalization) has already been added to this `System.Resources.ResourceWriter`. -or- The stream does not support the `System.IO.Stream.Length` property.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` or `value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Resources.ResourceWriter` has been closed.</exception>
  public void AddResource(string name, Stream value, bool closeAfterWrite = false);

  /// <summary>Adds a named resource specified as an object to the list of resources to be written.</summary>
  /// <param name="name">The name of the resource.</param>
  /// <param name="value">The value of the resource.</param>
  /// <exception cref="T:System.ArgumentException">`name` (or a name that varies only by capitalization) has already been added to this `System.Resources.ResourceWriter`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Resources.ResourceWriter` has been closed and its hash table is unavailable.</exception>
  public void AddResource(string name, object value);

  /// <summary>Adds a string resource to the list of resources to be written.</summary>
  /// <param name="name">The name of the resource.</param>
  /// <param name="value">The value of the resource.</param>
  /// <exception cref="T:System.ArgumentException">`name` (or a name that varies only by capitalization) has already been added to this ResourceWriter.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Resources.ResourceWriter` has been closed and its hash table is unavailable.</exception>
  public void AddResource(string name, string value);

  /// <summary>Adds a unit of data as a resource to the list of resources to be written.</summary>
  /// <param name="name">A name that identifies the resource that contains the added data.</param>
  /// <param name="typeName">The type name of the added data.</param>
  /// <param name="serializedData">A byte array that contains the binary representation of the added data.</param>
  /// <exception cref="T:System.ArgumentNullException">`name`, `typeName`, or `serializedData` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` (or a name that varies only by capitalization) has already been added to this `System.Resources.ResourceWriter` object.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Resources.ResourceWriter` object is not initialized. The probable cause is that the `System.Resources.ResourceWriter` object is closed.</exception>
  public void AddResourceData(string name, string typeName, byte[] serializedData);

  /// <summary>Saves the resources to the output stream and then closes it.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An error has occurred during serialization of the object.</exception>
  public void Close();

  /// <summary>Allows users to close the resource file or stream, explicitly releasing resources.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An error has occurred during serialization of the object.</exception>
  public void Dispose();

  /// <summary>Saves all resources to the output stream in the system default format.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An error occurred during serialization of the object.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Resources.ResourceWriter` has been closed and its hash table is unavailable.</exception>
  public void Generate();
}
