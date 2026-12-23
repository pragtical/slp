using System.Runtime.Serialization.Formatters.Binary;

/// <summary>Serializes and deserializes an object, or an entire graph of connected objects, in binary format.</summary>
public class BinaryFormatter {

  /// <summary>Gets or sets the behavior of the deserializer with regards to finding and loading assemblies.</summary>
  /// <returns>One of the `System.Runtime.Serialization.Formatters.FormatterAssemblyStyle` values that specifies the deserializer behavior.</returns>
  public FormatterAssemblyStyle AssemblyFormat { get; set; }

  /// <summary>(Insecure) Gets or sets an object of type `System.Runtime.Serialization.SerializationBinder` that controls the binding of a serialized object to a type.</summary>
  /// <returns>The serialization binder to use with this formatter.</returns>
  public SerializationBinder Binder { get; set; }

  /// <summary>Gets or sets the `System.Runtime.Serialization.StreamingContext` for this formatter.</summary>
  /// <returns>The streaming context to use with this formatter.</returns>
  public StreamingContext Context { get; set; }

  /// <summary>Gets or sets the `System.Runtime.Serialization.Formatters.TypeFilterLevel` of automatic deserialization the `System.Runtime.Serialization.Formatters.Binary.BinaryFormatter` performs.</summary>
  /// <returns>The `System.Runtime.Serialization.Formatters.TypeFilterLevel` that represents the current automatic deserialization level.</returns>
  public TypeFilterLevel FilterLevel { get; set; }

  /// <summary>Gets or sets a `System.Runtime.Serialization.ISurrogateSelector` that controls type substitution during serialization and deserialization.</summary>
  /// <returns>The surrogate selector to use with this formatter.</returns>
  public ISurrogateSelector SurrogateSelector { get; set; }

  /// <summary>Gets or sets the format in which type descriptions are laid out in the serialized stream.</summary>
  /// <returns>The style of type layouts to use.</returns>
  public FormatterTypeStyle TypeFormat { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.Formatters.Binary.BinaryFormatter` class with default values.</summary>
  public BinaryFormatter();

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.Formatters.Binary.BinaryFormatter` class with a given surrogate selector and streaming context.</summary>
  /// <param name="selector">The `System.Runtime.Serialization.ISurrogateSelector` to use. Can be `null`.</param>
  /// <param name="context">The source and destination for the serialized data.</param>
  public BinaryFormatter(ISurrogateSelector selector, StreamingContext context);

  /// <summary>Deserializes the specified stream into an object graph.</summary>
  /// <param name="serializationStream">The stream from which to deserialize the object graph.</param>
  /// <exception cref="T:System.ArgumentNullException">The `serializationStream` is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `serializationStream` supports seeking, but its length is 0. -or- The input stream does not represent a well-formed `System.Runtime.Serialization.Formatters.Binary.BinaryFormatter` serialized payload. -or- An error occurred while deserializing an object from the input stream. The `InnerException` property may contain more information about the root cause.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">ASP.NET Core 5-8: Always thrown unless `System.Runtime.Serialization.Formatters.Binary.BinaryFormatter` functionality is re-enabled in the project file. For more information, see Resolving BinaryFormatter obsoletion and disablement errors.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 9 and later versions: In all cases. For more information, see BinaryFormatter migration guide.</exception>
  /// <returns>The top (root) of the object graph.</returns>
  public object Deserialize(Stream serializationStream);

  /// <summary>Serializes the object, or graph of objects with the specified top (root), to the given stream.</summary>
  /// <param name="serializationStream">The stream to which the graph is to be serialized.</param>
  /// <param name="graph">The object at the root of the graph to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `serializationStream` is `null`. -or- The `graph` is null.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An error has occurred during serialization, such as if an object in the `graph` parameter is not marked as serializable.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.NotSupportedException">ASP.NET Core 5-8: Always thrown unless `System.Runtime.Serialization.Formatters.Binary.BinaryFormatter` functionality is re-enabled in the project file. For more information, see Resolving BinaryFormatter obsoletion and disablement errors.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 9 and later versions: In all cases. For more information, see BinaryFormatter migration guide.</exception>
  public void Serialize(Stream serializationStream, object graph);
}
