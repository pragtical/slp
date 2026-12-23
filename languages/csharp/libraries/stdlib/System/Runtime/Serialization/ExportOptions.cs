using System.Runtime.Serialization;

/// <summary>Represents the options that can be set for an `System.Runtime.Serialization.XsdDataContractExporter`.</summary>
public class ExportOptions {

  /// <summary>Gets or sets a serialization surrogate.</summary>
  /// <returns>An implementation of the `System.Runtime.Serialization.IDataContractSurrogate` interface that can be used to customize how an XML schema representation is exported for a specific type.</returns>
  public ISerializationSurrogateProvider DataContractSurrogate { get; set; }

  /// <summary>Gets the collection of types that may be encountered during serialization or deserialization.</summary>
  /// <returns>A `KnownTypes` collection that contains types that may be encountered during serialization or deserialization. XML schema representations are exported for all the types specified in this collection by the `System.Runtime.Serialization.XsdDataContractExporter`.</returns>
  public Collection<Type> KnownTypes { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.ExportOptions` class.</summary>
  public ExportOptions();
}
