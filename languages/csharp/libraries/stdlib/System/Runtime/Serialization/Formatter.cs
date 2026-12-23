using System.Runtime.Serialization;

/// <summary>Provides base functionality for the common language runtime serialization formatters.</summary>
public class Formatter {

  /// <summary>When overridden in a derived class, gets or sets the `System.Runtime.Serialization.SerializationBinder` used with the current formatter.</summary>
  /// <returns>The `System.Runtime.Serialization.SerializationBinder` used with the current formatter.</returns>
  public SerializationBinder Binder { get; set; }

  /// <summary>When overridden in a derived class, gets or sets the `System.Runtime.Serialization.StreamingContext` used for the current serialization.</summary>
  /// <returns>The `System.Runtime.Serialization.StreamingContext` used for the current serialization.</returns>
  public StreamingContext Context { get; set; }

  /// <summary>When overridden in a derived class, gets or sets the `System.Runtime.Serialization.ISurrogateSelector` used with the current formatter.</summary>
  /// <returns>The `System.Runtime.Serialization.ISurrogateSelector` used with the current formatter.</returns>
  public ISurrogateSelector SurrogateSelector { get; set; }

  /// <summary>When overridden in a derived class, deserializes the stream attached to the formatter when it was created, creating a graph of objects identical to the graph originally serialized into that stream.</summary>
  /// <param name="serializationStream">The stream to deserialize.</param>
  /// <returns>The top object of the deserialized graph of objects.</returns>
  public object Deserialize(Stream serializationStream);

  /// <summary>When overridden in a derived class, serializes the graph of objects with the specified root to the stream already attached to the formatter.</summary>
  /// <param name="serializationStream">The stream to which the objects are serialized.</param>
  /// <param name="graph">The object at the root of the graph to serialize.</param>
  public void Serialize(Stream serializationStream, object graph);
}
