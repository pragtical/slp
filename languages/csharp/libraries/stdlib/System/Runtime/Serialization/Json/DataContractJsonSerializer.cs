using System.Runtime.Serialization.Json;

/// <summary>Serializes objects to the JavaScript Object Notation (JSON) and deserializes JSON data to objects. This class cannot be inherited.</summary>
public class DataContractJsonSerializer : XmlObjectSerializer {

  /// <summary>Gets the format of the date and time type items in object graph.</summary>
  /// <returns>The format of the date and time type items in object graph.</returns>
  public DateTimeFormat DateTimeFormat { get; }

  /// <summary>Gets or sets the data contract JSON serializer settings to emit type information.</summary>
  /// <returns>The data contract JSON serializer settings to emit type information.</returns>
  public EmitTypeInformation EmitTypeInformation { get; }

  /// <summary>Gets a value that specifies whether unknown data is ignored on deserialization and whether the `System.Runtime.Serialization.IExtensibleDataObject` interface is ignored on serialization.</summary>
  /// <returns>`true` to ignore unknown data and `System.Runtime.Serialization.IExtensibleDataObject`; otherwise, `false`.</returns>
  public bool IgnoreExtensionDataObject { get; }

  /// <summary>Gets a collection of types that may be present in the object graph serialized using this instance of the `System.Runtime.Serialization.Json.DataContractJsonSerializer`.</summary>
  /// <returns>A `System.Collections.ObjectModel.ReadOnlyCollection` that contains the expected types passed in as known types to the `System.Runtime.Serialization.Json.DataContractJsonSerializer` constructor.</returns>
  public ReadOnlyCollection<Type> KnownTypes { get; }

  /// <summary>Gets the maximum number of items in an object graph that the serializer serializes or deserializes in one read or write call.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of items exceeds the maximum value.</exception>
  /// <returns>The maximum number of items to serialize or deserialize.</returns>
  public int MaxItemsInObjectGraph { get; }

  /// <summary>Gets or sets a value that specifies whether to serialize read only types.</summary>
  /// <returns>`true` to serialize read only types; otherwise `false`.</returns>
  public bool SerializeReadOnlyTypes { get; }

  /// <summary>Gets a value that specifies whether to use a simple dictionary format.</summary>
  /// <returns>`true` to use a simple dictionary format; otherwise, `false`.</returns>
  public bool UseSimpleDictionaryFormat { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.Json.DataContractJsonSerializer` class to serialize or deserialize an object of the specified type.</summary>
  /// <param name="type">The type of the instances that is serialized or deserialized.</param>
  public DataContractJsonSerializer(Type type);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.Json.DataContractJsonSerializer` class to serialize or deserialize an object of the specified type, with a collection of known types that may be present in the object graph.</summary>
  /// <param name="type">The type of the instances that are serialized or deserialized.</param>
  /// <param name="knownTypes">An `System.Collections.Generic.IEnumerable` of `System.Type` that contains the types that may be present in the object graph.</param>
  public DataContractJsonSerializer(Type type, IEnumerable<Type> knownTypes);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.Json.DataContractJsonSerializer` class to serialize or deserialize an object of the specified type and serializer settings.</summary>
  /// <param name="type">The type of the instances that is serialized or deserialized.</param>
  /// <param name="settings">The serializer settings for the JSON serializer.</param>
  public DataContractJsonSerializer(Type type, DataContractJsonSerializerSettings settings);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.Json.DataContractJsonSerializer` class to serialize or deserialize an object of a specified type using the XML root element specified by a parameter.</summary>
  /// <param name="type">The type of the instances that is serialized or deserialized.</param>
  /// <param name="rootName">The name of the XML element that encloses the content to serialize or deserialize.</param>
  public DataContractJsonSerializer(Type type, string rootName);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.Json.DataContractJsonSerializer` class to serialize or deserialize an object of a specified type using the XML root element specified by a parameter, with a collection of known types that may be present in the object graph.</summary>
  /// <param name="type">The type of the instances that is serialized or deserialized.</param>
  /// <param name="rootName">The name of the XML element that encloses the content to serialize or deserialize. The default is "root".</param>
  /// <param name="knownTypes">An `System.Collections.Generic.IEnumerable` of `System.Type` that contains the types that may be present in the object graph.</param>
  public DataContractJsonSerializer(Type type, string rootName, IEnumerable<Type> knownTypes);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.Json.DataContractJsonSerializer` class to serialize or deserialize an object of a specified type using the XML root element specified by a parameter of type `System.Xml.XmlDictionaryString`.</summary>
  /// <param name="type">The type of the instances that is serialized or deserialized.</param>
  /// <param name="rootName">An `System.Xml.XmlDictionaryString` that contains the root element name of the content.</param>
  public DataContractJsonSerializer(Type type, XmlDictionaryString rootName);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.Json.DataContractJsonSerializer` class to serialize or deserialize an object of a specified type using the XML root element specified by a parameter of type `System.Xml.XmlDictionaryString`, with a collection of known types that may be present in the object graph.</summary>
  /// <param name="type">The type of the instances that is serialized or deserialized.</param>
  /// <param name="rootName">An `System.Xml.XmlDictionaryString` that contains the root element name of the content.</param>
  /// <param name="knownTypes">An `System.Collections.Generic.IEnumerable` of `System.Type` that contains the types that may be present in the object graph.</param>
  public DataContractJsonSerializer(Type type, XmlDictionaryString rootName, IEnumerable<Type> knownTypes);

  /// <summary>Gets the current serialization surrogate provider.</summary>
  /// <returns>The current `System.Runtime.Serialization.ISerializationSurrogateProvider` instance, or `null` if no provider is set.</returns>
  public ISerializationSurrogateProvider GetSerializationSurrogateProvider();

  /// <summary>Sets the serialization surrogate provider.</summary>
  /// <param name="provider">The `System.Runtime.Serialization.ISerializationSurrogateProvider` to use for serialization, or `null` to remove the current provider.</param>
  public void SetSerializationSurrogateProvider(ISerializationSurrogateProvider provider);

  /// <summary>Gets a value that specifies whether the `System.Xml.XmlDictionaryReader` is positioned over an XML element that represents an object the serializer can deserialize from.</summary>
  /// <param name="reader">The `System.Xml.XmlDictionaryReader` used to read the XML stream mapped from JSON.</param>
  /// <returns>`true` if the reader is positioned correctly; otherwise, `false`.</returns>
  public bool IsStartObject(XmlDictionaryReader reader);

  /// <summary>Determines whether the `System.Xml.XmlReader` is positioned on an object that can be deserialized.</summary>
  /// <param name="reader">The `System.Xml.XmlReader` used to read the XML stream.</param>
  /// <returns>`true` if the reader is positioned correctly; otherwise, `false`.</returns>
  public bool IsStartObject(XmlReader reader);

  /// <summary>Reads a document stream in the JSON (JavaScript Object Notation) format and returns the deserialized object.</summary>
  /// <param name="stream">The `System.IO.Stream` to be read.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(Stream stream);

  /// <summary>Reads the XML document mapped from JSON (JavaScript Object Notation) with an `System.Xml.XmlDictionaryReader` and returns the deserialized object.</summary>
  /// <param name="reader">An `System.Xml.XmlDictionaryReader` used to read the XML document mapped from JSON.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlDictionaryReader reader);

  /// <summary>Reads the XML document mapped from JSON with an `System.Xml.XmlDictionaryReader` and returns the deserialized object; it also enables you to specify whether the serializer should verify that it is positioned on an appropriate element before attempting to deserialize.</summary>
  /// <param name="reader">An `System.Xml.XmlDictionaryReader` used to read the XML document mapped from JSON.</param>
  /// <param name="verifyObjectName">`true` to check whether the enclosing XML element name and namespace correspond to the expected name and namespace; otherwise, `false` to skip the verification. The default is `true`.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlDictionaryReader reader, bool verifyObjectName);

  /// <summary>Reads the XML document mapped from JSON (JavaScript Object Notation) with an `System.Xml.XmlReader` and returns the deserialized object.</summary>
  /// <param name="reader">An `System.Xml.XmlReader` used to read the XML document mapped from JSON.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlReader reader);

  /// <summary>Reads an XML document mapped from JSON with an `System.Xml.XmlReader` and returns the deserialized object; it also enables you to specify whether the serializer should verify that it is positioned on an appropriate element before attempting to deserialize.</summary>
  /// <param name="reader">An `System.Xml.XmlReader` used to read the XML document mapped from JSON.</param>
  /// <param name="verifyObjectName">`true` to check whether the enclosing XML element name and namespace correspond to the expected name and namespace; otherwise, `false`, which skips the verification. The default is `true`.</param>
  /// <returns>The deserialized object.</returns>
  public object ReadObject(XmlReader reader, bool verifyObjectName);

  /// <summary>Writes the closing XML element to an XML document, using an `System.Xml.XmlDictionaryWriter`, which can be mapped to JavaScript Object Notation (JSON).</summary>
  /// <param name="writer">An `System.Xml.XmlDictionaryWriter` used to write the XML document to map to JSON.</param>
  public void WriteEndObject(XmlDictionaryWriter writer);

  /// <summary>Writes the closing XML element to an XML document, using an `System.Xml.XmlWriter`, which can be mapped to JavaScript Object Notation (JSON).</summary>
  /// <param name="writer">An `System.Xml.XmlWriter` used to write the XML document mapped to JSON.</param>
  public void WriteEndObject(XmlWriter writer);

  /// <summary>Serializes a specified object to JavaScript Object Notation (JSON) data and writes the resulting JSON to a stream.</summary>
  /// <param name="stream">The `System.IO.Stream` that is written to.</param>
  /// <param name="graph">The object that contains the data to write to the stream.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">The maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObject(Stream stream, object graph);

  /// <summary>Serializes an object to XML that may be mapped to JavaScript Object Notation (JSON). Writes all the object data, including the starting XML element, content, and closing element, with an `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlDictionaryWriter` used to write the XML document or stream to map to JSON.</param>
  /// <param name="graph">The object that contains the data to write.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">The maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObject(XmlDictionaryWriter writer, object graph);

  /// <summary>Serializes an object to XML that may be mapped to JavaScript Object Notation (JSON). Writes all the object data, including the starting XML element, content, and closing element, with an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write the XML document to map to JSON.</param>
  /// <param name="graph">The object that contains the data to write.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">The maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObject(XmlWriter writer, object graph);

  /// <summary>Writes the XML content that can be mapped to JavaScript Object Notation (JSON) using an `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlDictionaryWriter` to write to.</param>
  /// <param name="graph">The object to write.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">The maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObjectContent(XmlDictionaryWriter writer, object graph);

  /// <summary>Writes the XML content that can be mapped to JavaScript Object Notation (JSON) using an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write to.</param>
  /// <param name="graph">The object to write.</param>
  /// <exception cref="T:System.Runtime.Serialization.InvalidDataContractException">The type being serialized does not conform to data contract rules. For example, the `System.Runtime.Serialization.DataContractAttribute` attribute has not been applied to the type.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">There is a problem with the instance being written.</exception>
  /// <exception cref="T:System.ServiceModel.QuotaExceededException">The maximum number of objects to serialize has been exceeded. Check the `System.Runtime.Serialization.DataContractSerializer.MaxItemsInObjectGraph` property.</exception>
  public void WriteObjectContent(XmlWriter writer, object graph);

  /// <summary>Writes the opening XML element for serializing an object to XML that can be mapped to JavaScript Object Notation (JSON) using an `System.Xml.XmlDictionaryWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlDictionaryWriter` used to write the XML start element.</param>
  /// <param name="graph">The object to write.</param>
  public void WriteStartObject(XmlDictionaryWriter writer, object graph);

  /// <summary>Writes the opening XML element for serializing an object to XML that can be mapped to JavaScript Object Notation (JSON) using an `System.Xml.XmlWriter`.</summary>
  /// <param name="writer">The `System.Xml.XmlWriter` used to write the XML start element.</param>
  /// <param name="graph">The object to write.</param>
  public void WriteStartObject(XmlWriter writer, object graph);
}
